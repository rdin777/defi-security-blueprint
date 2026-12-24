// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
contract SequencerFeed {
    bool public up = true;
    function setUp(bool u) external { up = u; }
    function isUp() external view returns (bool) { return up; }
}
contract PriceFeed {
    int public price = 2000e8; uint public updatedAt;
    constructor() { updatedAt = block.timestamp; }
    function setPrice(int p) external { price = p; updatedAt = block.timestamp; }
    function latestAnswer() external view returns (int) { return price; }
    function latestTimestamp() external view returns (uint) { return updatedAt; }
}
