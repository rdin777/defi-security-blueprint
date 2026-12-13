// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
contract Token {
    string public name="Bridged USD"; string public symbol="bUSD";
    uint public totalSupply;
    mapping(address=>uint) public balanceOf;
    function mint(address to,uint a) external {balanceOf[to]+=a;totalSupply+=a;}
    function transfer(address to,uint a) external returns(bool){
        require(balanceOf[msg.sender]>=a,"balance");
        balanceOf[msg.sender]-=a;balanceOf[to]+=a;return true;
    }
}
