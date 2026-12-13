// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "./Bridge.sol";
contract BridgeFixed is Bridge {
    constructor(address t) Bridge(t){}
    function faultyInit() external pure override { revert("use setRoot"); }
    function setRoot(bytes32 r) external { require(r!=bytes32(0),"zero root"); acceptableRoot[r]=true; }
    function process(bytes memory m, bytes32[] memory p) external override {
        bytes32 root=_root(m,p);
        require(root!=bytes32(0),"zero root");   // the one-line fix
        require(acceptableRoot[root],"bad root");
        bytes32 id=keccak256(m);
        require(!processed[id],"dup");
        processed[id]=true;
        (address to,uint amt)=abi.decode(m,(address,uint));
        require(token.transfer(to,amt),"transfer");
    }
}
