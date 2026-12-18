// SPDX-License-Identifier:MIT
pragma solidity ^0.8.19;

import {Script} from "forge-std/Script.sol";
import {personalVault} from "../src/PersonalVault.sol";

contract DeployScript is Script {

function run() public returns(personalVault){
    vm.startBroadcast();
    personalVault pv = new personalVault();
    vm.stopBroadcast();

    return pv;
}

}
