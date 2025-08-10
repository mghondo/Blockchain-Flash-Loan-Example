// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

// Import OpenZeppelin's ERC20 implementation for standard token functionality
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

/**
 * @title MockERC20
 * @dev A simple ERC20 token contract for testing purposes
 * Inherits from OpenZeppelin's ERC20 implementation which provides standard token functions
 */
contract MockERC20 is ERC20 {
    /**
     * @dev Constructor that creates the token with specified parameters
     * @param name The human-readable name of the token (e.g., "Mock Token")
     * @param symbol The symbol/ticker of the token (e.g., "MOCK")
     * @param totalSupply The total number of tokens to create (in smallest unit)
     */
    constructor(string memory name, string memory symbol, uint256 totalSupply) ERC20(name, symbol) {
        // Mint the entire total supply to the contract deployer
        // This gives the deployer all tokens initially
        _mint(msg.sender, totalSupply);
    }

    /**
     * @dev Public function to mint new tokens to any address
     * Note: This is for testing only - production tokens typically have mint restrictions
     * @param to The address that will receive the newly minted tokens
     * @param amount The amount of tokens to mint (in smallest unit)
     */
    function mint(address to, uint256 amount) external {
        // Mint new tokens and add them to the specified address
        // This increases the total supply of the token
        _mint(to, amount);
    }
}

/*
 * FILE DESCRIPTION:
 * 
 * This is a simple mock ERC20 token contract used for testing flash loan functionality in a local
 * development environment. It extends OpenZeppelin's battle-tested ERC20 implementation to provide
 * all standard token features like transfer, approve, and balance tracking.
 * 
 * The contract includes an open mint function that allows anyone to create new tokens, which is
 * useful for testing but should never be used in production. This mock token serves as a substitute
 * for real tokens like USDC or DAI when testing flash loan operations on local networks where
 * real tokens aren't available.
 */