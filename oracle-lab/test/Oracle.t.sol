// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "forge-std/Test.sol";
import "forge-std/console2.sol";
import "../src/Token.sol";
import "../src/SimpleAMM.sol";
import "../src/LendingVault.sol";
import "../src/LendingVaultTWAP.sol";
import "../src/TWAPOracle.sol";
import "../src/FlashLender.sol";
import "../src/Attack.sol";

contract OracleTest is Test {
    Token tkn; Token usdc;
    SimpleAMM amm;
    LendingVault vault;
    LendingVaultTWAP vaultTWAP;
    TWAPOracle oracle;
    FlashLender lender;
    Attack attacker;
    Attack attackerTWAP;

    function setUp() public {
        tkn = new Token("Token", "TKN");
        usdc = new Token("USD Coin", "USDC");
        amm = new SimpleAMM(address(tkn), address(usdc));
        vault = new LendingVault(address(tkn), address(usdc), address(amm));
        lender = new FlashLender(address(usdc));
        attacker = new Attack(address(amm), address(vault), address(lender), address(tkn), address(usdc));

        tkn.mint(address(this), 1000e18);
        usdc.mint(address(this), 300_100e18);

        tkn.approve(address(amm), 1000e18);
        usdc.approve(address(amm), 100_000e18);
        amm.provide(1000e18, 100_000e18);      // честная цена 100

        usdc.approve(address(vault), 50_000e18);
        vault.fund(50_000e18);

        usdc.approve(address(lender), 100_100e18);
        lender.fund(100_100e18);

        // TWAP-версия: тот же AMM, оракул с окном 30 минут
        oracle = new TWAPOracle(address(amm), 30 minutes);
        vaultTWAP = new LendingVaultTWAP(address(tkn), address(usdc), address(oracle));
        usdc.approve(address(vaultTWAP), 50_000e18);
        vaultTWAP.fund(50_000e18);
        // каст работает: селекторы deposit/borrow/maxBorrow совпадают (как в ep1)
        attackerTWAP = new Attack(address(amm), address(vaultTWAP), address(lender), address(tkn), address(usdc));
    }

    function testOracleAttack() public {
        console2.log("Spot before (USDC/TKN):", amm.spotPrice() / 1e18);
        uint before = usdc.balanceOf(address(attacker));
        attacker.attack();
        uint profit = usdc.balanceOf(address(attacker)) - before;
        console2.log("Spot after  (USDC/TKN):", amm.spotPrice() / 1e18);
        console2.log("Profit      (USDC):", profit / 1e18);
        console2.log("Bad debt    (USDC):", vault.debt(address(attacker)) / 1e18);
        assertEq(before, 0);
        assertGt(profit, 18_000e18);
    }

    function testTWAP() public {
        vm.warp(block.timestamp + 31 minutes); // окно наполнилось честной ценой 100
        console2.log("TWAP price (USDC/TKN):", oracle.price() / 1e18);
        vm.expectRevert(); // займ ограничен 7500 -> нечем вернуть флеш-займ
        attackerTWAP.attack();
    }
}
