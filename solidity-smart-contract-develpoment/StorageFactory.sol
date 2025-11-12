// SPDX-License-Identifier: MIT
pragma solidity 0.8.26;
// Imports only 'SimpleStorage' contract from 'SimpleStorage.sol' file
import {SimpleStorage} from "./SimpleStorage.sol";

contract StorageFactory{
    SimpleStorage[] public listOfSimpleStorage;

    function createSimpleStorageContract() public {
        // This deploys SimpleStorage contract
        SimpleStorage simpleStorageObject = new SimpleStorage();
        listOfSimpleStorage.push(simpleStorageObject);
    }

    function sfStore(uint256 _simpleStorageIndex, uint256 _newSimpleStorageNumber) public {
        // Address
        // ABI - Application Binary Interface
        SimpleStorage simpleStorage = SimpleStorage(listOfSimpleStorage[_simpleStorageIndex]);
        simpleStorage.store(_newSimpleStorageNumber);
    }

    function sfGet(uint256 _simpleStorageIndex) public view returns(uint256){
        return listOfSimpleStorage[_simpleStorageIndex].retrieve();
    }
}