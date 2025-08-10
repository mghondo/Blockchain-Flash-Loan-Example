// Import the Hardhat runtime environment for contract interaction
const hre = require("hardhat");

/**
 * Main function that demonstrates interaction with deployed flash loan contracts
 * Shows how to check balances, token info, and execute flash loans
 */
async function main() {
  // Contract addresses from the most recent deployment
  // NOTE: Update these addresses after each deployment
  const FLASH_LOAN_ADDRESS = "0xa513E6E4b8f2a923D98304ec87F64353C4D5C853";
  const MOCK_TOKEN_ADDRESS = "0xDc64a140Aa3E981100a9becA4E685f962f0cF6C9";
  
  // Get the deployer account for contract interactions
  const [deployer] = await hre.ethers.getSigners();
  console.log("Interacting with contracts using account:", deployer.address);

  // Create contract instances by attaching to deployed addresses
  // This connects to existing deployed contracts rather than deploying new ones
  const FlashLoanExample = await hre.ethers.getContractFactory("FlashLoanExample");
  const flashLoanExample = FlashLoanExample.attach(FLASH_LOAN_ADDRESS);

  const MockERC20 = await hre.ethers.getContractFactory("MockERC20");
  const mockToken = MockERC20.attach(MOCK_TOKEN_ADDRESS);

  // Display the contract addresses for verification
  console.log("FlashLoanExample contract:", await flashLoanExample.getAddress());
  console.log("MockERC20 token:", await mockToken.getAddress());

  // Check the addresses provider that the flash loan contract is using
  // This should point to our MockAddressesProvider on localhost
  const addressesProvider = await flashLoanExample.ADDRESSES_PROVIDER();
  console.log("Addresses Provider:", addressesProvider);

  // Check the current token balance held by the flash loan contract
  // Should be 0 initially since no tokens have been sent to it
  const balance = await flashLoanExample.getBalance(MOCK_TOKEN_ADDRESS);
  console.log("Contract balance for token", MOCK_TOKEN_ADDRESS, ":", hre.ethers.formatEther(balance), "tokens");

  // Retrieve and display information about the mock token
  const tokenName = await mockToken.name();           // Human-readable name
  const tokenSymbol = await mockToken.symbol();       // Token symbol/ticker
  const totalSupply = await mockToken.totalSupply();  // Total tokens in circulation
  console.log(`Token: ${tokenName} (${tokenSymbol}), Total Supply: ${hre.ethers.formatEther(totalSupply)}`);

  // Demonstrate flash loan execution
  console.log("Attempting flash loan...");
  // Request 1 token (1 * 10^18 in wei for 18-decimal token)
  const amount = hre.ethers.parseEther("1");
  
  try {
    // Call the requestFlashLoan function on our contract
    // In a real scenario, this would borrow tokens, execute custom logic, and repay
    const tx = await flashLoanExample.requestFlashLoan(MOCK_TOKEN_ADDRESS, amount);
    // Wait for the transaction to be mined
    await tx.wait();
    console.log("Flash loan request completed! Transaction:", tx.hash);
  } catch (error) {
    // Handle any errors that occur during the flash loan process
    console.error("Flash loan failed:", error.message);
  }
}

// Execute the main function and handle completion
main()
  .then(() => process.exit(0))      // Exit successfully
  .catch((error) => {               // Handle any runtime errors
    console.error(error);
    process.exit(1);               // Exit with error
  });

/*
 * FILE DESCRIPTION:
 * 
 * This script demonstrates how to interact with deployed flash loan contracts in a practical way.
 * It shows the complete workflow from connecting to deployed contracts, checking their state,
 * retrieving token information, and executing flash loan operations. The script serves as both
 * a testing tool and an educational example of how to integrate flash loan functionality.
 * 
 * The interactions include balance checking, token metadata retrieval, and actual flash loan
 * execution, providing a comprehensive overview of the contract's capabilities. This script is
 * particularly useful for verifying that deployments worked correctly and for understanding
 * how to build applications that interact with flash loan contracts programmatically.
 */