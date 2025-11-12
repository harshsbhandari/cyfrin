// SPDX-License-Identifier: MIT
pragma solidity 0.8.26;

contract FallbackExample{
    uint256 result = 0;

    receive() external payable { 
        result = 1;
    }

    fallback() external payable {
        result = 2;
    }

}