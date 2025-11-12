// SPDX-License-Identifier: MIT
pragma solidity 0.8.26;
import {SimpleStorage} from "./SimpleStorage.sol";

// 'AddFiveStorage' inherits 'SimpleStorage'
contract AddFiveStorage is SimpleStorage {

    function sayHello() public pure returns(string memory){
        return "Hello";
    }

    // 'Override' - Overriden function from the parent contract
    function store(uint256 _newNumber) public override {
        myFavoriteNumber = _newNumber+5;
    }
}