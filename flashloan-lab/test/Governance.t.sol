// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "forge-std/Test.sol";
import "forge-std/console2.sol";
import "../src/Token.sol";
import "../src/Silo.sol";
import "../src/Governance.sol";
import "../src/GovernanceTimelock.sol";
import "../src/Treasury.sol";
import "../src/FlashLender.sol";
import "../src/Attack.sol";

contract GovernanceTest is Test {
    Token usdc; Silo silo;
    Governance gov; Treasury treasury;
    GovernanceTimelock govTL; Treasury treasuryTL;
    FlashLender lender;
    Attack attacker; Attack attackerTL;

    function setUp() public {
        usdc = new Token("USD Coin","USDC");
        silo = new Silo(address(usdc));
        gov = new Governance(address(silo.gov()));
        treasury = new Treasury(address(usdc), address(gov));
        govTL = new GovernanceTimelock(address(silo.gov()));
        treasuryTL = new Treasury(address(usdc), address(govTL));
        lender = new FlashLender(address(usdc));
        attacker = new Attack(address(silo), address(gov), address(treasury), address(lender), address(usdc));
        // каст работает: селекторы propose/vote/execute совпадают
        attackerTL = new Attack(address(silo), address(govTL), address(treasuryTL), address(lender), address(usdc));

        usdc.mint(address(this), 301_100e18);
        usdc.approve(address(treasury), 100_000e18);   treasury.fund(100_000e18);
        usdc.approve(address(treasuryTL), 100_000e18); treasuryTL.fund(100_000e18);
        usdc.approve(address(lender), 100_100e18);     lender.fund(100_100e18);
        usdc.approve(address(silo), 1000e18);          silo.deposit(1000e18); // honest 1000 GOV
    }

    function testGovernanceAttack() public {
        console2.log("Treasury before (USDC):", usdc.balanceOf(address(treasury))/1e18);
        uint before = usdc.balanceOf(address(attacker));
        attacker.attack();
        uint profit = usdc.balanceOf(address(attacker)) - before;
        console2.log("Profit         (USDC):", profit/1e18);
        console2.log("Treasury after  (USDC):", usdc.balanceOf(address(treasury))/1e18);
        assertEq(before, 0);
        assertGt(profit, 99_000e18);
    }

    function testTimelock() public {
        vm.expectRevert(); // execute blocked: 2 days haven't passed yet, the loan cannot be repaid
        attackerTL.attack();
    }
}
