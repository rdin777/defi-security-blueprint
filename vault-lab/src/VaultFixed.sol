// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "./Vault.sol";
contract VaultFixed is Vault {
    uint constant OFF=1e3; // virtual shares/assets offset (like OZ _decimalsOffset)
    constructor(address a) Vault(a){}
    function deposit(uint assets) external override returns(uint shares){
        uint supply=totalSupply; uint bal=totalAssets();
        shares = assets*(supply+OFF)/(bal+1);
        require(asset.transferFrom(msg.sender,address(this),assets),"in");
        totalSupply=supply+shares; balanceOf[msg.sender]+=shares;
    }
    function redeem(uint shares) external override returns(uint assets){
        require(balanceOf[msg.sender]>=shares,"shares");
        assets = shares*(totalAssets()+1)/(totalSupply+OFF);
        balanceOf[msg.sender]-=shares; totalSupply-=shares;
        require(asset.transfer(msg.sender,assets),"out");
    }
}
