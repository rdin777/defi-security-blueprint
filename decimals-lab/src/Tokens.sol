// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @notice WETH-like token: 18 decimals (standard).
contract WETH {
    string public name = "Wrapped Ether";
    uint8 public constant decimals = 18;
    mapping(address => uint) public balanceOf;
    function deposit() external payable { balanceOf[msg.sender] += msg.value; }
    function transfer(address to, uint amount) external {
        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;
    }
}

/// @notice USDC-like token: 6 decimals, with approve/transferFrom.
contract USDC {
    string public name = "USD Coin";
    uint8 public constant decimals = 6;
    mapping(address => uint) public balanceOf;
    mapping(address => mapping(address => uint)) public allowance;
    function mint(address to, uint amount) external { balanceOf[to] += amount; }
    function approve(address s, uint a) external { allowance[msg.sender][s] = a; }
    function transfer(address to, uint amount) external {
        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;
    }
    function transferFrom(address f, address t, uint a) external {
        allowance[f][msg.sender] -= a;
        balanceOf[f] -= a;
        balanceOf[t] += a;
    }
}
