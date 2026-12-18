// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "./Token.sol";
contract Vault {
    Token public asset;
    uint public totalSupply;
    mapping(address=>uint) public balanceOf;
    constructor(address a){asset=Token(a);}
    function totalAssets() public view returns(uint){ return asset.balanceOf(address(this)); }
    function deposit(uint assets) external virtual returns(uint shares){
        uint supply=totalSupply; uint bal=totalAssets();
        shares = supply==0 ? assets : assets*supply/bal;
        require(asset.transferFrom(msg.sender,address(this),assets),"in");
        totalSupply=supply+shares; balanceOf[msg.sender]+=shares;
    }
    function redeem(uint shares) external virtual returns(uint assets){
        require(balanceOf[msg.sender]>=shares,"shares");
        assets = shares*totalAssets()/totalSupply;
        balanceOf[msg.sender]-=shares; totalSupply-=shares;
        require(asset.transfer(msg.sender,assets),"out");
    }
}
