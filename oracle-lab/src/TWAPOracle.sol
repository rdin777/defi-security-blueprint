// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "./SimpleAMM.sol";
contract TWAPOracle {
    SimpleAMM public immutable amm;
    uint public immutable window;
    uint public immutable baseCumulative;
    uint public immutable baseTimestamp;
    constructor(address a,uint w){
        amm=SimpleAMM(a);window=w;
        baseCumulative=amm.currentCumulative();
        baseTimestamp=block.timestamp;
    }
    function price() external view returns(uint){
        uint elapsed=block.timestamp-baseTimestamp;
        require(elapsed>=window,"window");
        return (amm.currentCumulative()-baseCumulative)/elapsed;
    }
}
