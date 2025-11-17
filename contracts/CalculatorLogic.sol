// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract CalculatorLogic{
    function add(uint256 a, uint256 b) internal pure returns(uint256){
         return a+b;
    }

    function subtract(uint256 a, uint256 b) internal pure returns(uint256){
        return a-b;
    }

    function multiply(uint256 a, uint256 b) internal pure returns (uint256){
        return a*b;
    }

    function division(uint256 a, uint256 b) internal pure returns (uint256){
        return a/b;
    }
}