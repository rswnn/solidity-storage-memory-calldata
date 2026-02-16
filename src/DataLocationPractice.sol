// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract DataLocationPractice {
  // state variables is automatically stored in storage, 
  // because they are persistent and permanent in blockchain
  address[] public users;

  // mapping is always in storage, cannot be in memory or calldata
  // it is not possible store big data in memory
  // mapping (address => uint) public users;

  function addUser(address _user) public {
    // expensive gas cost, because SSTORE
    users.push(_user);
  }

  // calldata: only for external functions, cannot be modified, cheaper than memory
  // read only, cannot be modified, more efficient than memory
  function addManyUsers(address[] calldata _users) external {
    uint userLength = _users.length;
    for (uint i = 0; i < userLength; i++) {
      users.push(_users[i]);
    }
  }

  // memory: the way to gas efficiently is using memory and not burden the storage
  // storage cannot be return as value, solidity will be automatically 
  // copy the storage to memory and return it
  function getUsers() public view returns (address[] memory) {
    return users;
  }

  function sum(address[] calldata _users) external pure returns (uint) {
    uint total = 0;

    for (uint i = 0; i < _users.length; i++) {
      total += uint(uint160(_users[i]));
    }

    return total;
  }
}