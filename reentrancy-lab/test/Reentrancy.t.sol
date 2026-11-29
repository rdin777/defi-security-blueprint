// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "forge-std/Test.sol";
import "forge-std/console2.sol";
import "../src/EtherStore.sol";
import "../src/EtherStoreCEI.sol";
import "../src/EtherStoreGuard.sol";
import "../src/Attack.sol";

contract ReentrancyTest is Test {
    function _seed(address store) internal {
        vm.deal(address(0xBEEF), 10 ether);
        vm.prank(address(0xBEEF));
        EtherStore(store).deposit{value: 10 ether}();
    }

    function testExploit() public {
        EtherStore store = new EtherStore();
        _seed(address(store));
        Attack attacker = new Attack(address(store));
        vm.deal(address(this), 1 ether);

        console2.log("Store before (ETH):", address(store).balance / 1e18);
        attacker.attack{value: 1 ether}();
        console2.log("Store after  (ETH):", address(store).balance / 1e18);

        assertEq(address(store).balance, 0);
        assertEq(address(attacker).balance, 11 ether);
    }

    function testCEI() public {
        EtherStoreCEI store = new EtherStoreCEI();
        _seed(address(store));
        Attack attacker = new Attack(address(store));
        vm.deal(address(this), 1 ether);

        vm.expectRevert(); // атака должна откатиться
        attacker.attack{value: 1 ether}();
        assertEq(address(store).balance, 10 ether); // деньги на месте
    }

    function testGuard() public {
        EtherStoreGuard store = new EtherStoreGuard();
        _seed(address(store));
        Attack attacker = new Attack(address(store));
        vm.deal(address(this), 1 ether);

        vm.expectRevert();
        attacker.attack{value: 1 ether}();
        assertEq(address(store).balance, 10 ether);
    }
}
