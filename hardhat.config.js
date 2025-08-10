// Import Hardhat toolbox which includes essential plugins for development
require("@nomicfoundation/hardhat-toolbox");
// Load environment variables from .env file for configuration
require("dotenv").config();

/** @type import('hardhat/config').HardhatUserConfig */
module.exports = {
  // Specify Solidity compiler version
  // Using 0.8.24 for latest features and optimizations
  solidity: "0.8.24",
  
  // Network configurations for different deployment targets
  networks: {
    // Default Hardhat network configuration
    hardhat: {
      // Mainnet forking disabled for faster local testing
      // Uncomment and set MAINNET_URL in .env to enable forking
      // forking: {
      //   url: process.env.MAINNET_URL || "",
      // }
    },
    // Local node configuration (for npx hardhat node)
    localhost: {
      url: "http://127.0.0.1:8545"  // Standard Hardhat node endpoint
    }
    // Add more networks here as needed:
    // sepolia: {
    //   url: process.env.SEPOLIA_URL,
    //   accounts: [process.env.PRIVATE_KEY]
    // },
    // mainnet: {
    //   url: process.env.MAINNET_URL,
    //   accounts: [process.env.PRIVATE_KEY]
    // }
  },
  
  // Custom paths for project organization
  paths: {
    sources: "./contracts",    // Solidity contract source files
    tests: "./test",          // Test files location
    cache: "./cache",         // Compilation cache
    artifacts: "./artifacts"  // Compiled contract artifacts
  }
};

/*
 * FILE DESCRIPTION:
 * 
 * This Hardhat configuration file defines the build environment, network settings, and project
 * structure for the flash loan project. It includes the essential toolbox plugin that provides
 * testing utilities, deployment tools, and blockchain interaction capabilities needed for DeFi
 * development with Aave integration.
 * 
 * The configuration supports both local development with Hardhat's built-in network and connection
 * to external networks like mainnet or testnets. The setup is optimized for flash loan development
 * with options for mainnet forking to test against real Aave contracts, while maintaining fast
 * local testing capabilities with mock contracts for rapid iteration.
 */