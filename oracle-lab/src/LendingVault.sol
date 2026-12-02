// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "./Token.sol"; import "./SimpleAMM.sol";
contract LendingVault {
    Token public immutable tkn; Token public immutable usdc;
    SimpleAMM public immutable amm;
    mapping(address=>uint) public collateral;
    mapping(address=>uint) public debt;
    constructor(address t,address u,address a){tkn=Token(t);usdc=Token(u);amm=SimpleAMM(a);}
    function fund(uint a) external {usdc.transferFrom(msg.sender,address(this),a);}
    function deposit(uint a) external {collateral[msg.sender]+=a; tkn.transferFrom(msg.sender,address(this),a);}
    function maxBorrow(address w) public view returns(uint){
        uint cap=collateral[w]*amm.spotPrice()/1e18*75/100; // LTV 75%
        return cap>debt[w]?cap-debt[w]:0;
    }
    function borrow(uint a) external {
        require(a<=maxBorrow(msg.sender),"LTV");
        debt[msg.sender]+=a; usdc.transfer(msg.sender,a);
    }
}
