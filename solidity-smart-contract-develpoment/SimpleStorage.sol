// SPDX-License-Identifier: MIT
pragma solidity 0.8.26;

contract SimpleStorage{
    uint256 public myFavoriteNumber;

    struct Person{
        uint256 favoriteNumber;
        string name;
    }

    Person[] public myFriends;
    mapping(string => uint256) mp;

    function addFriend(string memory _name, uint256 _favoriteNumber) public{
        // This is also correct
        // Person memory newFriend = Person(_favoriteNumber, _name);
        myFriends.push(Person(_favoriteNumber, _name));
        mp[_name] = _favoriteNumber;
    }

    // 'Virtual' - Now you can override this function in the child contract
    function store(uint256 _favoriteNumber) public virtual {
        myFavoriteNumber = _favoriteNumber;
    }

    function retrieve() public view returns(uint256){
        return myFavoriteNumber;
    }

    function getFavoriteNumber(string memory _name) public view returns(uint256){
        return mp[_name];
    }

}