// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract EtherStore {
    mapping(address => uint256) public balances;

    function deposit() external payable {
        balances[msg.sender] += msg.value;
    }

    function withdraw() external {
        uint256 bal = balances[msg.sender];
        require(bal > 0, "no balance");
        (bool ok, ) = msg.sender.call{value: bal}(""); // Interaction ДО Effect
        require(ok, "transfer failed");
        balances[msg.sender] = 0; // too late
    }
}
