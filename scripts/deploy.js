// Import the Hardhat runtime environment for deployment utilities
const hre = require("hardhat");

/**
 * Main deployment function that handles both local and production deployments
 * Automatically detects the network and deploys appropriate contracts
 */
async function main() {
  // Get the first account from Hardhat's configured accounts as deployer
  const [deployer] = await hre.ethers.getSigners();

  // Log deployment information for verification
  console.log("Deploying contracts with the account:", deployer.address);
  console.log("Account balance:", (await deployer.provider.getBalance(deployer.address)).toString());

  // Check if we're on localhost/hardhat network to determine deployment strategy
  const networkName = hre.network.name;
  console.log("Network:", networkName);

  // Variable to store the addresses provider (mock or real)
  let addressesProvider;
  
  // Deploy mock contracts for local testing, real contracts for production
  if (networkName === "localhost" || networkName === "hardhat") {
    console.log("Deploying mock contracts for local testing...");
    
    // Deploy MockERC20 token for testing flash loans
    // Creates 1,000,000 tokens with 18 decimals (standard ERC20)
    const MockERC20 = await hre.ethers.getContractFactory("MockERC20");
    const mockToken = await MockERC20.deploy("Mock Token", "MOCK", hre.ethers.parseEther("1000000"));
    await mockToken.waitForDeployment();
    console.log("MockERC20 deployed to:", await mockToken.getAddress());
    
    // Deploy MockPool that simulates Aave's lending pool
    const MockPool = await hre.ethers.getContractFactory("MockPool");
    const mockPool = await MockPool.deploy();
    await mockPool.waitForDeployment();
    console.log("MockPool deployed to:", await mockPool.getAddress());

    // Deploy MockAddressesProvider that points to our MockPool
    // This simulates Aave's registry system for contract addresses
    const MockAddressesProvider = await hre.ethers.getContractFactory("MockAddressesProvider");
    const mockAddressesProvider = await MockAddressesProvider.deploy(await mockPool.getAddress());
    await mockAddressesProvider.waitForDeployment();
    console.log("MockAddressesProvider deployed to:", await mockAddressesProvider.getAddress());
    
    // Use our mock addresses provider for local deployment
    addressesProvider = await mockAddressesProvider.getAddress();
  } else {
    // Use real Aave V3 Pool Addresses Provider on mainnet/other networks
    // This is the official Aave V3 addresses provider on Ethereum mainnet
    addressesProvider = "0x2f39d218133AFaB8F2B819B1066c7E434Ad94E9e";
  }
  
  // Deploy the main FlashLoanExample contract with the appropriate addresses provider
  const FlashLoanExample = await hre.ethers.getContractFactory("FlashLoanExample");
  const flashLoanExample = await FlashLoanExample.deploy(addressesProvider);

  // Wait for the contract to be deployed and confirmed on the network
  await flashLoanExample.waitForDeployment();

  // Log the final deployment address for reference
  console.log("FlashLoanExample deployed to:", await flashLoanExample.getAddress());
}

// Execute the main function and handle success/failure
main()
  .then(() => process.exit(0))      // Exit successfully if deployment completes
  .catch((error) => {               // Handle any deployment errors
    console.error(error);
    process.exit(1);               // Exit with error code
  });

/*
 * FILE DESCRIPTION:
 * 
 * This deployment script intelligently handles contract deployment for both local development and
 * production environments. It automatically detects whether it's running on a local Hardhat network
 * or a live blockchain network and deploys the appropriate set of contracts accordingly.
 * 
 * For local development, it deploys a complete mock ecosystem including a test ERC20 token, mock
 * Aave pool, and mock addresses provider to simulate the real Aave infrastructure. For production
 * deployments on mainnet or testnets, it uses the actual Aave V3 protocol addresses, ensuring
 * seamless transition from development to production without code changes.
 */