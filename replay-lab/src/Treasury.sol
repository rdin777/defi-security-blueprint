// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @notice Treasury that pays out on an off-chain signed voucher.
contract Treasury {
    address public signer;
    mapping(bytes32 => bool) public used;

    constructor(address s) { signer = s; }
    receive() external payable {}

    // VULNERABLE: domain omits verifyingContract and chainId, so a voucher
    // signed for one deployment is valid on every deployment / chain.
    function domainBad() public pure returns (bytes32) {
        return keccak256(abi.encode(
            keccak256("EIP712Domain(string name,string version)"),
            keccak256("Voucher"), keccak256("1")));
    }

    // FIXED: domain binds the signature to this contract and this chain.
    function domainGood() public view returns (bytes32) {
        return keccak256(abi.encode(
            keccak256("EIP712Domain(string name,string version,uint256 chainId,address verifyingContract)"),
            keccak256("Voucher"), keccak256("1"), block.chainid, address(this)));
    }

    function digest(bytes32 domain, uint amount, uint nonce, uint deadline)
        public pure returns (bytes32)
    {
        bytes32 structHash = keccak256(abi.encode(
            keccak256("Voucher(uint256 amount,uint256 nonce,uint256 deadline)"),
            amount, nonce, deadline));
        return keccak256(abi.encodePacked("\x19\x01", domain, structHash));
    }

    function cashBad(uint amount, uint nonce, uint deadline, uint8 v, bytes32 r, bytes32 s) external {
        _cash(domainBad(), amount, nonce, deadline, v, r, s);
    }

    function cashGood(uint amount, uint nonce, uint deadline, uint8 v, bytes32 r, bytes32 s) external {
        _cash(domainGood(), amount, nonce, deadline, v, r, s);
    }

    function _cash(bytes32 domain, uint amount, uint nonce, uint deadline, uint8 v, bytes32 r, bytes32 s) internal {
        require(block.timestamp <= deadline, "expired");
        bytes32 h = digest(domain, amount, nonce, deadline);
        require(!used[h], "used");
        used[h] = true;
        require(ecrecover(h, v, r, s) == signer, "sig");
        (bool ok,) = msg.sender.call{value: amount}(""); require(ok, "pay");
    }
}
