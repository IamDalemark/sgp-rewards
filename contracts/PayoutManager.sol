// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {SafeERC20} from "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";

contract PayoutManager {
    using SafeERC20 for IERC20;

    // Connected reward token
    IERC20 public immutable rewardToken;

    // Administrator who can distribute rewards
    address public immutable admin;

    // Custom errors
    error Unauthorized();
    error ZeroAddress();
    error ZeroAmount();
    error InvalidTokenContract();
    error InsufficientPoolBalance(uint256 available, uint256 requested);

    // Event emitted after a successful payout
    event PayoutSent(address indexed recipient, uint256 amount);

    constructor(address tokenAddress) {
        if (tokenAddress == address(0)) {
            revert ZeroAddress();
        }

        if (tokenAddress.code.length == 0) {
            revert InvalidTokenContract();
        }

        rewardToken = IERC20(tokenAddress);

        // Deployer becomes administrator
        admin = msg.sender;
    }

    // Restrict functions to the administrator
    modifier onlyAdmin() {
        if (msg.sender != admin) {
            revert Unauthorized();
        }
        _;
    }

    // Distribute tokens to a recipient
    function payout(address recipient, uint256 amount) external onlyAdmin {
        if (recipient == address(0)) {
            revert ZeroAddress();
        }

        if (amount == 0) {
            revert ZeroAmount();
        }

        uint256 available = poolBalance();

        if (amount > available) {
            revert InsufficientPoolBalance(available, amount);
        }

        // Transfer tokens from this contract to recipient
        rewardToken.safeTransfer(recipient, amount);

        emit PayoutSent(recipient, amount);
    }

    // Check available tokens in the payout pool
    function poolBalance() public view returns (uint256) {
        return rewardToken.balanceOf(address(this));
    }
}
