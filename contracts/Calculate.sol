// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;
import "./CalculatorLogic.sol";

contract Calculate is CalculatorLogic{
    function callOperation(uint256 a, uint256 b, uint256 op) public pure returns(uint256) {
        if(op==1){
            return add(a,b);
        }else if(op==2){
            return subtract(a, b);
        }else if(op==3){
            return multiply(a,b);
        }else if(op==4){
            return division(a,b);
        }else{
            revert("Invalid input");
        }
    }
}