// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
contract GovToken {
    string public name="Governance"; string public symbol="GOV";
    uint public totalSupply;
    mapping(address=>uint) public balanceOf;
    address public immutable minter;
    constructor(address m){minter=m;}
    function mint(address to,uint a) external {require(msg.sender==minter);balanceOf[to]+=a;totalSupply+=a;}
    function burn(address from,uint a) external {require(msg.sender==minter);balanceOf[from]-=a;totalSupply-=a;}
}
