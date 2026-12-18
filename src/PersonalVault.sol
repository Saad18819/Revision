// SPDX-License-Identifier:LICENSED
pragma solidity ^0.8.19;


contract personalVault{


   error deposit_More(); 
   error withdraw_lessFundExist();
   error not_Owner();
   error Owner_MoreMoney();

address payable public owner;
address[] public fundersAddList;

mapping(address funders => uint256 amntDeposit) public fundersList;

constructor() {
owner = payable(msg.sender);
}

function deposit() public payable{

 if(msg.value == 0){
    revert deposit_More();
 }
fundersAddList.push(msg.sender);
fundersList[msg.sender] += msg.value;

}


function withdraw(uint256 amnt) public payable{

if(msg.value > amnt){
    revert withdraw_lessFundExist();
}

fundersList[msg.sender] -= msg.value;

(bool success,) = msg.sender.call{value:msg.value}("");

}

function onlyOwner(uint256 amnt) public payable{

    if(msg.sender != owner ){
revert not_Owner();
    }
    if(msg.value > address(this).balance){
        revert Owner_MoreMoney();
    }

(bool success,) = msg.sender.call{value:address(this).balance}("");

}


}