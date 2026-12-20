// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "./Pool.sol";
contract Lender {
    Pool public pool;
    constructor(address p){pool=Pool(p);}
    receive() external payable {}
    function borrow(uint collateralShares) external {
        uint value = collateralShares*pool.virtualPrice()/1e18;  // reads pool mid-callback
        (bool ok,)=msg.sender.call{value:value}(""); require(ok,"lend");
    }
}
