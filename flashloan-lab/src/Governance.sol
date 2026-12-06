// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "./GovToken.sol";
contract Governance {
    GovToken public immutable gov;
    struct Proposal{address target;bytes data;uint votes;bool executed;}
    mapping(uint=>Proposal) public proposals;
    uint public count;
    constructor(address g){gov=GovToken(g);}
    function propose(address target,bytes calldata data) external returns(uint id){
        id=count++;proposals[id]=Proposal(target,data,0,false);
    }
    function vote(uint id) external {proposals[id].votes+=gov.balanceOf(msg.sender);} // current balance!
    function execute(uint id) external {
        Proposal storage p=proposals[id];
        require(!p.executed,"done");
        require(p.votes*3>=gov.totalSupply()*2,"supermajority"); // 2/3 -> instantly
        p.executed=true;
        (bool ok,)=p.target.call(p.data);require(ok,"call failed");
    }
}
