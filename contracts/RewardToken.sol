// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract RewardToken is ERC20 {
    // Fixed initial supply: 100,000 SGP
    uint256 public constant INITIAL_SUPPLY = 100_000 * 10 ** 18;

    constructor() ERC20("Sagapps Reward", "SGP") {
        _mint(msg.sender, INITIAL_SUPPLY);
    }
}
