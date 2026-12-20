// SPDX-License-Identifier:MIT
pragma solidity ^0.8.19;

import {Test} from "forge-std/Test.sol";
import {DeployScript} from "../script/DeployScript.s.sol";
import {personalVault} from "../src/PersonalVault.sol";

contract testpv is Test{

DeployScript ds;
personalVault pv;

function setUp() external{
    ds = new DeployScript();
    pv = ds.run();
}




}