// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Modifiers{
    address owner;
    bool public paused;
    mapping(address => uint) public balance;

    constructor(){
        owner = msg.sender;
        paused = false;
        balance[owner] = 1000;
    }

    modifier onlyOwner(){
        require(msg.sender == owner,"You are not the owner");
        _;
    }

    function changeOwner(address newOwner) public onlyOwner{
        owner = newOwner;
    }

    modifier isPaused(){
        require(paused == false, "The contract is paused");
        _;
    }

    function pause() public onlyOwner{
        paused = true;
    }

    function unpause() public onlyOwner{
        paused = false;
    }

    function transaction(uint256 amount,address to) public isPaused{
        require(balance[msg.sender] >= amount, "Insufficeint funds");
        balance[msg.sender] -=amount;
        balance[to] +=amount;
    }
}