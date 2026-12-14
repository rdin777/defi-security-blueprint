// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "./AMM.sol";
contract Sandwich {
    AMM public amm; Token public a; Token public b;
    constructor(address p){amm=AMM(p);a=amm.a();b=amm.b();}
    function front(uint amtIn) external { a.approve(address(amm),amtIn); amm.swapAforB(amtIn,0); }
    function back() external { uint bal=b.balanceOf(address(this)); b.approve(address(amm),bal); amm.swapBforA(bal,0); }
}
