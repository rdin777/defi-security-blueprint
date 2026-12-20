// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "forge-std/Test.sol";
import "forge-std/console2.sol";
import "../src/Pool.sol";
import "../src/Lender.sol";
import "../src/Attacker.sol";

contract RoTest is Test {
    function _setup(bool fixed_) internal returns(Pool p, Lender l, Attacker a){
        p = fixed_ ? Pool(address(new PoolFixed())) : Pool(address(new Pool()));
        address lp=address(0x1); vm.deal(lp,100e18);
        vm.prank(lp); p.deposit{value:100e18}();
        l=new Lender(address(p)); vm.deal(address(l),100e18);
        a=new Attacker(address(p),address(l));
        vm.deal(address(a),50e18);
        vm.prank(address(a)); p.deposit{value:50e18}();
    }
    function testReadOnly() public {
        (Pool p,Lender l,Attacker a)=_setup(false);
        uint before=address(l).balance;
        vm.prank(address(a)); a.run(50e18);
        uint lost=before-address(l).balance;
        console2.log("Lender lost (vulnerable):",lost/1e18);
        assertGt(lost,50e18);   // borrowed more than fair 50
    }
    function testFixed() public {
        (Pool p,Lender l,Attacker a)=_setup(true);
        uint before=address(l).balance;
        vm.prank(address(a)); a.run(50e18);
        uint lost=before-address(l).balance;
        console2.log("Lender lost (fixed):",lost/1e18);
        assertEq(lost,50e18);   // fair, no extra
    }
}
