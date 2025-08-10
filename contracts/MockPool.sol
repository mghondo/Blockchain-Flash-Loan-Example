// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/**
 * @title MockPool
 * @dev A mock implementation of Aave's lending pool for local testing
 * This contract simulates the Aave pool's flash loan functionality without actual lending
 */
contract MockPool {
    /**
     * @dev Mock implementation of Aave's flashLoanSimple function
     * In a real Aave pool, this would:
     * 1. Transfer tokens to the receiver
     * 2. Call executeOperation on the receiver
     * 3. Collect the loan + premium back from the receiver
     * 
     * @param receiverAddress The contract that will receive and handle the flash loan
     * @param asset The address of the token to be flash loaned
     * @param amount The amount of tokens to flash loan
     * @param params Additional data to pass to the receiver's executeOperation function
     * @param referralCode Code for Aave's referral program (0 = no referral)
     */
    function flashLoanSimple(
        address receiverAddress,
        address asset,
        uint256 amount,
        bytes calldata params,
        uint16 referralCode
    ) external {
        // Mock implementation - doesn't actually perform flash loan operations
        // In a real implementation, this would:
        // 1. Check if the asset is supported
        // 2. Transfer the requested amount to receiverAddress
        // 3. Call executeOperation on the receiver contract
        // 4. Verify the receiver has repaid the loan + premium
        // 5. Transfer the repayment back to the pool
        
        // For testing purposes, we just accept the call without doing anything
        // This allows our flash loan contract to be deployed and tested locally
    }
}

/*
 * FILE DESCRIPTION:
 * 
 * This contract serves as a mock version of Aave's lending pool specifically for local development
 * and testing purposes. The real Aave pool is a complex contract that manages liquidity, interest
 * rates, and risk parameters across multiple assets, but this mock simply accepts flash loan requests
 * without performing any actual token transfers or validations.
 * 
 * This simplified implementation allows developers to test their flash loan contract logic and
 * deployment processes in a local environment before interacting with the real Aave protocol on
 * mainnet or testnets. It provides the same interface as the real pool but without the underlying
 * complexity, making it perfect for initial development and testing phases.
 */