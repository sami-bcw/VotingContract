// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract MainContract {
    uint256 public yesVotes;
    uint256 public noVotes;
    mapping(address => bool) private hasVoted;

    event Voted(address voter, bool choice);

    constructor() {
        yesVotes = 0;
        noVotes = 0;
    }

    /// @notice Allows a user to cast a vote.
    /// @param _choice true for 'yes', false for 'no'.
    function vote(bool _choice) public {
        require(!hasVoted[msg.sender], "You have already voted.");

        if (_choice) {
            yesVotes++;
        } else {
            noVotes++;
        }
        hasVoted[msg.sender] = true;

        emit Voted(msg.sender, _choice);
    }

    /// @notice Returns the current count of 'yes' votes.
    function getYesVotes() public view returns (uint256) {
        return yesVotes;
    }

    /// @notice Returns the current count of 'no' votes.
    function getNoVotes() public view returns (uint256) {
        return noVotes;
    }
}
