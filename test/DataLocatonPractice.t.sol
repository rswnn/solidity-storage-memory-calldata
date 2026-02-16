// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test} from "forge-std/Test.sol";
import {DataLocationPractice} from "../src/DataLocationPractice.sol";

contract DataLocationPracticeTest is Test {
  DataLocationPractice practice;

  function setUp() public {
    practice = new DataLocationPractice();
  }

  function test_Add_User() public {
    practice.addUser(address(1));

    assertEq(practice.users(0), address(1));
  }

  function test_Add_Many_Users() public {
    address[] memory arr = new address[](3);
    arr[0] = address(1);
    arr[1] = address(2);
    arr[2] = address(3);

    practice.addManyUsers(arr);

    assertEq(practice.users(0), address(1));
    assertEq(practice.users(1), address(2));
    assertEq(practice.users(2), address(3));
  }
}