// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "./Token.sol";
// Nomad-inspired simplification: real bug = acceptableRoot[0] marked valid after an upgrade.
contract Bridge {
    Token public token;
    mapping(bytes32=>bool) public acceptableRoot;
    mapping(bytes32=>bool) public processed;
    constructor(address t){token=Token(t);}
    // faulty "upgrade": meant to set a trusted root, but marks the ZERO root acceptable
    function faultyInit() external virtual { acceptableRoot[bytes32(0)]=true; }
    function _root(bytes memory m, bytes32[] memory p) internal pure returns(bytes32){
        if(p.length==0) return bytes32(0); // simplified merkle: empty proof -> zero root
        bytes32 r=keccak256(m);
        for(uint i=0;i<p.length;i++){ r=keccak256(abi.encodePacked(r,p[i])); }
        return r;
    }
    function process(bytes memory m, bytes32[] memory p) external virtual {
        bytes32 root=_root(m,p);
        require(acceptableRoot[root],"bad root");
        bytes32 id=keccak256(m);
        require(!processed[id],"dup");
        processed[id]=true;
        (address to,uint amt)=abi.decode(m,(address,uint));
        require(token.transfer(to,amt),"transfer");
    }
}
