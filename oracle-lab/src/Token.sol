// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
contract Token {
    string public name; string public symbol;
    mapping(address=>uint) public balanceOf;
    mapping(address=>mapping(address=>uint)) public allowance;
    constructor(string memory n,string memory s){name=n;symbol=s;}
    function mint(address to,uint a) external {balanceOf[to]+=a;}
    function approve(address s,uint a) external returns(bool){allowance[msg.sender][s]=a;return true;}
    function transfer(address to,uint a) external returns(bool){return _t(msg.sender,to,a);}
    function transferFrom(address f,address to,uint a) external returns(bool){
        uint al=allowance[f][msg.sender]; require(al>=a,"allowance");
        if(al!=type(uint).max) allowance[f][msg.sender]=al-a;
        return _t(f,to,a);
    }
    function _t(address f,address to,uint a) internal returns(bool){
        require(balanceOf[f]>=a,"balance"); balanceOf[f]-=a; balanceOf[to]+=a; return true;
    }
}
