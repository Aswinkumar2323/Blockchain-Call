// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract LANCommunicationSystem {
    struct CallLog {
        address sender;
        address receiver;
        string metadataHash; // IPFS hash
        uint256 timestamp;
        bool isSuccessful;
    }

    mapping(address => CallLog[]) private userCallLogs;
    mapping(address => bool) public registeredUsers;

    event CallInitiated(
        address indexed sender, 
        address indexed receiver, 
        string metadataHash
    );

    event UserRegistered(address user);

    // Register a user in the system
    function registerUser() public {
        require(!registeredUsers[msg.sender], "User already registered");
        registeredUsers[msg.sender] = true;
        emit UserRegistered(msg.sender);
    }

    // Initiate a call and log metadata
    function initiateCall(
        address _receiver, 
        string memory _metadataHash
    ) public {
        require(registeredUsers[msg.sender], "Sender not registered");
        require(registeredUsers[_receiver], "Receiver not registered");

        CallLog memory newCall = CallLog({
            sender: msg.sender,
            receiver: _receiver,
            metadataHash: _metadataHash,
            timestamp: block.timestamp,
            isSuccessful: true
        });

        userCallLogs[msg.sender].push(newCall);
        userCallLogs[_receiver].push(newCall);

        emit CallInitiated(msg.sender, _receiver, _metadataHash);
    }

    // Retrieve call logs for a user
    function getUserCallLogs() public view returns (CallLog[] memory) {
        return userCallLogs[msg.sender];
    }
}