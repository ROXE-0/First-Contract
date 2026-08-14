// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract SimpleStorage {
    uint256 private number;

    // Event emitted whenever the number changes
    event NumberUpdated(uint256 newValue);

    // Function to store a new number
    function setNumber(uint256 _newNumber) public {
        number = _newNumber;
        emit NumberUpdated(_newNumber);
    }

    // Function to retrieve the stored number
    function getNumber() public view returns (uint256) {
        return number;
    }
}