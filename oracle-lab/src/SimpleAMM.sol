// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "./Token.sol";
contract SimpleAMM {
    Token public immutable tkn; Token public immutable usdc;
    uint public rTkn; uint public rUsdc;
    uint public priceCumulative;   // sum(spotPrice * seconds)
    uint public lastTimestamp;

    constructor(address t,address u){tkn=Token(t);usdc=Token(u);lastTimestamp=block.timestamp;}
    function provide(uint lt,uint lu) external {
        tkn.transferFrom(msg.sender,address(this),lt);
        usdc.transferFrom(msg.sender,address(this),lu);
        rTkn+=lt; rUsdc+=lu;
    }
    function spotPrice() public view returns(uint){return rUsdc*1e18/rTkn;}
    function currentCumulative() public view returns(uint){
        return priceCumulative + spotPrice()*(block.timestamp-lastTimestamp);
    }
    function _accumulate() internal {
        uint elapsed=block.timestamp-lastTimestamp;
        if(elapsed>0){priceCumulative+=spotPrice()*elapsed;lastTimestamp=block.timestamp;}
    }
    function swapUsdcForToken(uint a) external returns(uint out){
        _accumulate();
        usdc.transferFrom(msg.sender,address(this),a);
        uint f=a*997/1000; out=rTkn*f/(rUsdc+f);
        rUsdc+=a; rTkn-=out; tkn.transfer(msg.sender,out);
    }
    function swapTokenForUsdc(uint a) external returns(uint out){
        _accumulate();
        tkn.transferFrom(msg.sender,address(this),a);
        uint f=a*997/1000; out=rUsdc*f/(rTkn+f);
        rTkn+=a; rUsdc-=out; usdc.transfer(msg.sender,out);
    }
}
