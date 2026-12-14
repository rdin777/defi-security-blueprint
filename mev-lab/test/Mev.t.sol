// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "forge-std/Test.sol";
import "forge-std/console2.sol";
import "../src/Token.sol";
import "../src/AMM.sol";
import "../src/Sandwich.sol";

contract MevTest is Test {
    Token a; Token b; AMM amm; Sandwich att;
    address victim=address(0x1);
    uint constant RA=1000e18; uint constant RB=1000e18;
    uint constant V=100e18;  uint constant F=500e18;
    function setUp() public {
        a=new Token(); b=new Token();
        amm=new AMM(address(a),address(b),RA,RB);
        a.mint(address(amm),RA); b.mint(address(amm),RB);
        att=new Sandwich(address(amm));
        a.mint(address(att),F);
        a.mint(victim,V);
    }
    function testSandwich() public {
        uint base = RB*V/(RA+V);
        att.front(F);                                   // front-run: push price
        vm.startPrank(victim);
        a.approve(address(amm),V);
        uint out = amm.swapAforB(V,0);                  // victim swaps at rigged price
        vm.stopPrank();
        att.back();                                     // back-run: sell into victim's push
        uint prof = a.balanceOf(address(att)) - F;
        console2.log("Victim baseline out:",base/1e18);
        console2.log("Victim sandwich out:",out/1e18);
        console2.log("Attacker profit:",prof/1e18);
        assertLt(out,base);
        assertGt(prof,0);
    }
    function testSlippageProtects() public {
        uint base = RB*V/(RA+V);
        uint minOut = base*99/100;                      // 1% slippage tolerance
        att.front(F);
        vm.startPrank(victim);
        a.approve(address(amm),V);
        vm.expectRevert();
        amm.swapAforB(V,minOut);                        // sandwich reverts on slippage
        vm.stopPrank();
    }
}
