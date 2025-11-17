// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Experiment{
    uint256 result = 0;

    function add(uint256 a) public {
        result +=a;
    }

    function subtract(uint256 a) public {
        result -= a;
    }

    function multiply (uint256 a) public {
        result *=a;
    }

    function divide (uint256 a) public {
        result /=a;
    }

    function get() public view returns (uint256) {
        return result;
    }
}