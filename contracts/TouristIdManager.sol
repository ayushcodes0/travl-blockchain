// SPDX-License-Identifier: MIT
pragma solidity ^0.8.9;

import "hardhat/console.sol";

contract TouristIdManager {
    // A custom data type to store tourist information
    struct Tourist {
        string universalId;
        string kycHash;
        string tripStartDate;
        string tripEndDate;
        string issuingAuthority;
        string status; // "Active", "Expired", "SOS-Active", "Missing"
    }

    // A mapping (like a dictionary or hash map) to store tourists.
    // We use the universalId string as the key to look them up.
    mapping(string => Tourist) public tourists;

    // Event to announce when a new ID is created
    event TouristIdCreated(string universalId, string kycHash);

    // Event to announce when a status is updated
    event TouristStatusUpdated(string universalId, string newStatus);

    // Function to create a new tourist ID
    function createTouristID(
        string memory _universalId,
        string memory _kycHash,
        string memory _tripStartDate,
        string memory _tripEndDate,
        string memory _issuingAuthority
    ) public {
        // Create a new Tourist struct in memory
        tourists[_universalId] = Tourist(
            _universalId,
            _kycHash,
            _tripStartDate,
            _tripEndDate,
            _issuingAuthority,
            "Active" // Set initial status to Active
        );
        emit TouristIdCreated(_universalId, _kycHash);
    }

    // Function to update the status of an existing tourist
    function updateTouristStatus(string memory _universalId, string memory _newStatus) public {
        // Find the tourist in our mapping and update their status
        tourists[_universalId].status = _newStatus;
        emit TouristStatusUpdated(_universalId, _newStatus);
    }

    // Function to get the details of a tourist (read-only)
    function getTouristID(string memory _universalId) public view returns (Tourist memory) {
        return tourists[_universalId];
    }
}