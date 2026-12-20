// SPDX-License-Identifier:MIT
pragma solidity ^0.8.19;

import {Test,console} from "forge-std/Test.sol";
import {DeployScript} from "../script/DeployScript.s.sol";
import {personalVault} from "../src/PersonalVault.sol";

contract testpv is Test{

DeployScript ds;
personalVault pv;
address user = makeAddr("SAAD");

function setUp() external{
    ds = new DeployScript();
    pv = ds.run();
    vm.deal(user , 10 ether);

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
    pv.withdraw(3 ether);
    assertEq(pv.fundersList(user),2 ether);
}


}