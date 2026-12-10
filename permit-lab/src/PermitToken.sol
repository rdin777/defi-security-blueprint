// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
contract PermitToken {
    string public name="USD Coin"; string public symbol="USDC";
    uint public totalSupply;
    mapping(address=>uint) public balanceOf;
    mapping(address=>mapping(address=>uint)) public allowance;
    mapping(address=>uint) public nonces;
    bytes32 public DOMAIN_SEPARATOR;
    bytes32 public constant PERMIT_TYPEHASH =
        keccak256("Permit(address owner,address spender,uint256 value,uint256 nonce,uint256 deadline)");
    constructor(){
        DOMAIN_SEPARATOR = keccak256(abi.encode(
            keccak256("EIP712Domain(string name,string version,uint256 chainId,address verifyingContract)"),
            keccak256(bytes(name)), keccak256(bytes("1")), block.chainid, address(this)));
    }
    function mint(address to,uint a) external {balanceOf[to]+=a;totalSupply+=a;}
    function approve(address s,uint a) external returns(bool){allowance[msg.sender][s]=a;return true;}
    function transfer(address to,uint a) external returns(bool){return _t(msg.sender,to,a);}
    function transferFrom(address f,address to,uint a) external returns(bool){
        uint al=allowance[f][msg.sender];require(al>=a,"allowance");
        if(al!=type(uint).max)allowance[f][msg.sender]=al-a;return _t(f,to,a);
    }
    function permit(address owner,address spender,uint value,uint deadline,uint8 v,bytes32 r,bytes32 s) external {
        require(block.timestamp<=deadline,"expired");
        bytes32 digest = keccak256(abi.encodePacked("\x19\x01",DOMAIN_SEPARATOR,
            keccak256(abi.encode(PERMIT_TYPEHASH,owner,spender,value,nonces[owner]++,deadline))));
        address rec = ecrecover(digest,v,r,s);
        require(rec!=address(0)&&rec==owner,"invalid sig");
        allowance[owner][spender]=value;
    }
    function _t(address f,address to,uint a) internal returns(bool){
        require(balanceOf[f]>=a,"balance");balanceOf[f]-=a;balanceOf[to]+=a;return true;
    }
}
