// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
contract Pool {
    uint public totalSupply; uint public balance;
    mapping(address=>uint) public shares;
    function deposit() external payable {
        uint s = totalSupply==0 ? msg.value : msg.value*totalSupply/balance;
        shares[msg.sender]+=s; totalSupply+=s; balance+=msg.value;
    }
    function virtualPrice() public view returns(uint){ return balance*1e18/totalSupply; }
    function remove(uint s) external virtual {
        require(shares[msg.sender]>=s,"shares");
        uint amt = s*balance/totalSupply;
        shares[msg.sender]-=s; totalSupply-=s;      // supply reduced FIRST
        (bool ok,)=msg.sender.call{value:amt}("");  // external call BEFORE balance update
        require(ok,"send");
        balance-=amt;                               // balance AFTER -> inflated mid-callback
    }
}
contract PoolFixed is Pool {
    function remove(uint s) external override {
        require(shares[msg.sender]>=s,"shares");
        uint amt=s*balance/totalSupply;
        shares[msg.sender]-=s; totalSupply-=s; balance-=amt;  // all state BEFORE call
        (bool ok,)=msg.sender.call{value:amt}(""); require(ok,"send");
    }
}
