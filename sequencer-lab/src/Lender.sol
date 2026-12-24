// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "./Feeds.sol";
contract Lender {
    PriceFeed public feed; SequencerFeed public seq;
    constructor(address f, address s) { feed = PriceFeed(f); seq = SequencerFeed(s); }
    receive() external payable {}
    function borrow() external payable virtual returns (uint lent) {
        // VULNERABLE: trusts price regardless of sequencer state / staleness
        uint value = msg.value * uint(feed.latestAnswer()) / 1e8;
        lent = value * 80 / 100;
        (bool ok,) = msg.sender.call{value: lent}(""); require(ok, "lend");
    }
}
contract LenderFixed is Lender {
    uint public constant GRACE = 1 hours;
    constructor(address f, address s) Lender(f, s) {}
    function borrow() external payable override returns (uint lent) {
        require(seq.isUp(), "sequencer down");
        require(block.timestamp - feed.latestTimestamp() < GRACE, "stale price");
        uint value = msg.value * uint(feed.latestAnswer()) / 1e8;
        lent = value * 80 / 100;
        (bool ok,) = msg.sender.call{value: lent}(""); require(ok, "lend");
    }
}
