// SPDX-License-Identifier:MIT
pragma solidity ^0.8.19;

import {Test,console} from "forge-std/Test.sol";
import {DeployScript} from "../script/DeployScript.s.sol";
import {personalVault} from "../src/PersonalVault.sol";

contract testpv is Test{

DeployScript ds;
personalVault pv;
address user = makeAddr("SAAD");
address user2 = makeAddr("ATIF");

function setUp() external{
    ds = new DeployScript();
    pv = ds.run();
    vm.deal(user , 10 ether);
     vm.deal(user2 , 10 ether);

}


function testDepositError() public{
   vm.prank(user);
   vm.expectRevert();
   pv.deposit{value:0 ether}();
}


function testDepositMappings() public{
    vm.prank(user);
    pv.deposit{value:1 ether}();
    assertEq(pv.fundersList(user),1 ether);
}


function testWithdrawCondn() public{
    vm.prank(user);
    pv.deposit{value:5 ether}();
    vm.expectRevert();
    pv.withdraw(10 ether);
}


function testWithdrawMapping() public{
    vm.prank(user);
    pv.deposit{value:5 ether}();
    assertEq(pv.fundersList(user), 5 ether);
    console.log(pv.fundersList(user));
    vm.prank(user);   /// crazy learning basically i forgot to add this line so the revert was happening with less fund so basically when u dont write this the txn is called by the contract address
    pv.withdraw(3 ether);
    assertEq(pv.fundersList(user),2 ether);
}


function testOnlyOwnerFirstCond() public{
    vm.prank(user);
    pv.deposit{value:5 ether}();
    vm.prank(user2);
    pv.deposit{value:5 ether}();
    assertEq(address(pv).balance,10 ether); // dont use address(this).balance coz its the foundry test contract which starts with some default abalnce
    vm.prank(user);
    vm.expectRevert();
    pv.onlyOwner(3 ether);
}

function testOnlyOwnerSecCond() public{
    vm.prank(user);
    pv.deposit{value:5 ether}();
    vm.prank(user2);
    pv.deposit{value:5 ether}();
   vm.prank(pv.owner());
   vm.expectRevert();
   pv.onlyOwner(11 ether);
}

function testOnlyOwner() public{
    vm.prank(user);
    pv.deposit{value:5 ether}();
    vm.prank(user2);
    pv.deposit{value:5 ether}();
    assertEq(address(pv).balance,10 ether); // dont use address(this).balance coz its the foundry test contract which starts with some default abalnce
  vm.prank(address(pv.owner()));
  pv.onlyOwner(5 ether);
}


}