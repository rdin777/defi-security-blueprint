// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "./GovToken.sol";
contract GovernanceTimelock {
    GovToken public immutable gov;
    uint public constant DELAY = 2 days;
    struct Proposal{address target;bytes data;uint votes;bool executed;uint readyAt;}
    mapping(uint=>Proposal) public proposals;
    uint public count;
    constructor(address g){gov=GovToken(g);}
    function propose(address target,bytes calldata data) external returns(uint id){
        id=count++;proposals[id]=Proposal(target,data,0,false,block.timestamp+DELAY);
    }
    function vote(uint id) external {proposals[id].votes+=gov.balanceOf(msg.sender);}
    function execute(uint id) external {
        Proposal storage p=proposals[id];
        require(!p.executed,"done");
        require(block.timestamp>=p.readyAt,"timelock");   // <-- fix: wait 2 days
        require(p.votes*3>=gov.totalSupply()*2,"supermajority");
        p.executed=true;
        (bool ok,)=p.target.call(p.data);require(ok,"call failed");
    }
}
