// SPDX-License-Identifier:LICENSED
pragma solidity ^0.8.19;


contract personalVault{


   error deposit_More(); 

address public owner;

mapping(address funders => uint256 amntDeposit) public fundersList;

constructor() {
owner = msg.sender;
}

function deposit() public payable{

 if(msg.value == 0){
    revert deposit_More();
 }

fundersList[msg.sender] += msg.value;

}


function withdraw(uint256 amnt) public{






}



}