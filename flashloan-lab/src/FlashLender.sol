// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "./Token.sol";
interface IFlashBorrower {function onFlashLoan(uint amt,uint fee) external;}
contract FlashLender {
    Token public immutable usdc;
    constructor(address u){usdc=Token(u);}
    function fund(uint a) external {usdc.transferFrom(msg.sender,address(this),a);}
    function flashLoan(uint a) external {
        uint fee=a*10/10000;
        usdc.transfer(msg.sender,a);
        IFlashBorrower(msg.sender).onFlashLoan(a,fee);
        usdc.transferFrom(msg.sender,address(this),a+fee);
    }
}
