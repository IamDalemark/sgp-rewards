const { buildModule } = require("@nomicfoundation/hardhat-ignition/modules");

module.exports = buildModule("SGPRewards", (m) => {
  // Deploy the SGP reward token
  const rewardToken = m.contract("RewardToken");

  // Deploy the payout manager with the reward token address
  const payoutManager = m.contract("PayoutManager", [
    rewardToken,
  ]);

  // Return deployed contract instances
  return { rewardToken, payoutManager };
});