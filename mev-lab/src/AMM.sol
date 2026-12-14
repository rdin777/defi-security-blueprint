// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "./Token.sol";
contract AMM {
    Token public a; Token public b;
    uint public ra; uint public rb;
    constructor(address _a,address _b,uint _ra,uint _rb){a=Token(_a);b=Token(_b);ra=_ra;rb=_rb;}
    function swapAforB(uint amtIn,uint minOut) external returns(uint amtOut){
        amtOut = rb*amtIn/(ra+amtIn);
        require(amtOut>=minOut,"slippage");
        require(a.transferFrom(msg.sender,address(this),amtIn),"in");
        ra+=amtIn; rb-=amtOut;
        require(b.transfer(msg.sender,amtOut),"out");
    }
    function swapBforA(uint amtIn,uint minOut) external returns(uint amtOut){
        amtOut = ra*amtIn/(rb+amtIn);
        require(amtOut>=minOut,"slippage");
        require(b.transferFrom(msg.sender,address(this),amtIn),"in");
        rb+=amtIn; ra-=amtOut;
        require(a.transfer(msg.sender,amtOut),"out");
    }
}
