// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "forge-std/Test.sol";
import "forge-std/console2.sol";
import "../src/Feeds.sol";
import "../src/Lender.sol";

contract SeqTest is Test {
    receive() external payable {}
    function _setup(bool fixed_) internal returns (PriceFeed f, SequencerFeed s, Lender l) {
        f = new PriceFeed(); s = new SequencerFeed();
        address la = fixed_ ? address(new LenderFixed(address(f), address(s))) : address(new Lender(address(f), address(s)));
        l = Lender(payable(la));
        vm.deal(address(l), 10000e18);
    }
    function testStale() public {
        (PriceFeed f, SequencerFeed s, Lender l) = _setup(false);
        s.setUp(false);                       // sequencer down; feed frozen at 2000
        vm.deal(address(this), 1e18);
        uint lent = l.borrow{value: 1e18}();  // lends against stale 2000
        console2.log("Lent vs stale price:", lent / 1e18);
        assertEq(lent, 1600e18);              // fair (real 1000) would be 800
        f.setPrice(1000e8); s.setUp(true);    // resume: real price 1000
        // collateral now worth 1000 < debt 1600 -> undercollateralized
    }
    function testFixed() public {
        (PriceFeed f, SequencerFeed s, Lender l) = _setup(true);
        s.setUp(false);
        vm.deal(address(this), 1e18);
        vm.expectRevert("sequencer down");
        l.borrow{value: 1e18}();
    }
}
