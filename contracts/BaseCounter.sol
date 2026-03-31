// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BaseCounter {
    uint256 public contributionCount;
    address public owner;
    
    event Contributed(address indexed contributor, uint256 newCount);

    constructor() {
        owner = msg.sender;
        contributionCount = 0;
    }

    function contribute() public {
        contributionCount += 1;
        emit Contributed(msg.sender, contributionCount);
    }

    function getContributionCount() public view returns (uint256) {
        return contributionCount;
    }
}
