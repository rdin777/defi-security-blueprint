// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "./Tokens.sol";

/// @notice Swap USDC (6 dec) -> WETH (18 dec) at 1 WETH = 2000 USDC.
contract Swap {
    WETH public weth;
    USDC public usdc;
    constructor(address w, address u) { weth = WETH(w); usdc = USDC(u); }

    // VULNERABLE: treats 6-decimal USDC as 18-decimal -> 1e12x overpay.
    function quoteBad(uint usdcIn) public pure returns (uint) {
        return (usdcIn * 1e18) / 2000;
    }
    // FIXED: scale 6 -> 18 (multiply by 1e12) before pricing.
    function quoteGood(uint usdcIn) public pure returns (uint) {
        return (usdcIn * 1e12) / 2000;
    }

    function buyBad(uint usdcIn) external returns (uint wethOut) {
        usdc.transferFrom(msg.sender, address(this), usdcIn);
        wethOut = quoteBad(usdcIn);
        weth.transfer(msg.sender, wethOut);
    }
    function buyGood(uint usdcIn) external returns (uint wethOut) {
        usdc.transferFrom(msg.sender, address(this), usdcIn);
        wethOut = quoteGood(usdcIn);
        weth.transfer(msg.sender, wethOut);
    }
}
