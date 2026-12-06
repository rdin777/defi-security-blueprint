// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "./Token.sol"; import "./GovToken.sol";
contract Silo {
    Token public immutable usdc;
    GovToken public immutable gov;
    constructor(address u){usdc=Token(u);gov=new GovToken(address(this));}
    function deposit(uint a) external {usdc.transferFrom(msg.sender,address(this),a);gov.mint(msg.sender,a);}
    function withdraw(uint a) external {gov.burn(msg.sender,a);usdc.transfer(msg.sender,a);}
}
