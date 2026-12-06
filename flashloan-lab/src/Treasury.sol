// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "./Token.sol";
contract Treasury {
    Token public immutable usdc;
    address public immutable gov;
    constructor(address u,address g){usdc=Token(u);gov=g;}
    function fund(uint a) external {usdc.transferFrom(msg.sender,address(this),a);}
    function drain(address to,uint a) external {require(msg.sender==gov,"only gov");usdc.transfer(to,a);}
}
