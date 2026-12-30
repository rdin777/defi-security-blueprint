// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "forge-std/Test.sol";
import "forge-std/console2.sol";
import "../src/Tokens.sol";
import "../src/Swap.sol";

contract DecimalsTest is Test {
    WETH weth; USDC usdc; Swap bad; Swap good;
    address user = address(0xBEEF);

    function setUp() public {
        weth = new WETH(); usdc = new USDC();
        bad = new Swap(address(weth), address(usdc));
        good = new Swap(address(weth), address(usdc));
        vm.deal(address(this), 200e18);
        weth.deposit{value: 200e18}();
        weth.transfer(address(bad), 100e18);
        weth.transfer(address(good), 100e18);
        usdc.mint(user, 2000 * 1e6);
        vm.prank(user); usdc.approve(address(bad), type(uint).max);
        vm.prank(user); usdc.approve(address(good), type(uint).max);
    }

    function testQuoteMismatch() public {
        uint usdcIn = 2000 * 1e6; // 2000 USDC
        console2.log("Bad quote (WETH human):", bad.quoteBad(usdcIn) / 1e18);
        console2.log("Good quote (WETH human):", good.quoteGood(usdcIn) / 1e18);
        assertEq(bad.quoteBad(usdcIn), 1e24); // 1,000,000 WETH (!)
        assertEq(good.quoteGood(usdcIn), 1e18); // 1 WETH
    }

    function testDrain() public {
        uint usdcIn = 1e5; // 0.1 USDC
        vm.prank(user);
        uint wethOut = bad.buyBad(usdcIn);
        console2.log("Drain: paid 0.1 USDC, got WETH:", wethOut / 1e18);
        assertEq(wethOut, 50e18); // 50 WETH for 0.1 USDC (fair: 0.00005)
    }

    function testGood() public {
        uint usdcIn = 2000 * 1e6;
        vm.prank(user);
        uint wethOut = good.buyGood(usdcIn);
        assertEq(wethOut, 1e18); // exactly 1 WETH
    }
}
