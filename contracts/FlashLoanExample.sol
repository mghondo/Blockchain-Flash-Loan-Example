// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

// Import Aave V3 interfaces for flash loans
import "@aave/core-v3/contracts/interfaces/IPoolAddressesProvider.sol";
import "@aave/core-v3/contracts/interfaces/IPool.sol";
import "@aave/core-v3/contracts/flashloan/base/FlashLoanSimpleReceiverBase.sol";
// Import OpenZeppelin's ERC20 interface for token interactions
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

/**
 * @title FlashLoanExample
 * @dev A contract that demonstrates Aave V3 flash loan functionality
 * Inherits from FlashLoanSimpleReceiverBase which provides the flash loan infrastructure
 */
contract FlashLoanExample is FlashLoanSimpleReceiverBase {
    // Store the contract owner's address (payable for potential ETH transfers)
    address payable owner;

    /**
     * @dev Constructor that initializes the flash loan receiver
     * @param _addressProvider Address of Aave's PoolAddressesProvider contract
     */
    constructor(address _addressProvider) FlashLoanSimpleReceiverBase(IPoolAddressesProvider(_addressProvider)) {
        // Set the deployer as the contract owner
        owner = payable(msg.sender);
    }

    /**
     * @dev This function is called by Aave after receiving the flash-loaned amount
     * This is where you implement your custom logic (arbitrage, liquidation, etc.)
     * @param asset The address of the flash-loaned asset
     * @param amount The amount of the flash-loaned asset
     * @param premium The fee that must be paid on the flash-loaned amount
     * @param initiator The address that initiated the flash loan
     * @param params Additional data passed from requestFlashLoan function
     * @return bool indicating if the operation was successful
     */
    function executeOperation(
        address asset,
        uint256 amount,
        uint256 premium,
        address initiator,
        bytes calldata params
    ) external override returns (bool) {
        // Calculate total amount owed (principal + fee)
        uint256 amountOwed = amount + premium;
        
        // YOUR CUSTOM LOGIC GOES HERE
        // Examples: arbitrage trading, liquidations, collateral swapping, etc.
        
        // Approve the Aave pool to pull the owed amount from this contract
        IERC20(asset).approve(address(POOL), amountOwed);
        
        // Return true to indicate successful execution
        return true;
    }

    /**
     * @dev Initiates a flash loan from Aave
     * @param _token Address of the token to borrow
     * @param _amount Amount to borrow (in token's smallest unit)
     */
    function requestFlashLoan(address _token, uint256 _amount) public {
        // Set this contract as the receiver of the flash loan
        address receiverAddress = address(this);
        // Token to flash loan
        address asset = _token;
        // Amount to flash loan
        uint256 amount = _amount;
        // Additional parameters (empty in this example)
        bytes memory params = "";
        // Referral code for Aave (0 = no referral)
        uint16 referralCode = 0;

        // Call Aave's flash loan function
        POOL.flashLoanSimple(
            receiverAddress,    // Contract that will receive the loan
            asset,              // Token address to borrow
            amount,             // Amount to borrow
            params,             // Additional data to pass to executeOperation
            referralCode        // Referral code
        );
    }

    /**
     * @dev Get the balance of a specific token held by this contract
     * @param _tokenAddress Address of the token to check
     * @return uint256 Token balance of this contract
     */
    function getBalance(address _tokenAddress) external view returns (uint256) {
        // Return the token balance of this contract
        return IERC20(_tokenAddress).balanceOf(address(this));
    }

    /**
     * @dev Withdraw all tokens of a specific type to the owner
     * Only the contract owner can call this function
     * @param _tokenAddress Address of the token to withdraw
     */
    function withdraw(address _tokenAddress) external onlyOwner {
        // Create token interface
        IERC20 token = IERC20(_tokenAddress);
        // Transfer all tokens to the caller (owner)
        token.transfer(msg.sender, token.balanceOf(address(this)));
    }

    /**
     * @dev Modifier to restrict function access to the contract owner only
     */
    modifier onlyOwner() {
        // Ensure only the owner can call functions with this modifier
        require(
            msg.sender == owner,
            "Only the contract owner can call this function"
        );
        // Continue with function execution
        _;
    }

    /**
     * @dev Fallback function to receive ETH
     * Allows the contract to receive native ETH transfers
     */
    receive() external payable {}
}

/*
 * FILE DESCRIPTION:
 * 
 * This is the main flash loan contract that demonstrates how to implement Aave V3 flash loans.
 * The contract inherits from Aave's FlashLoanSimpleReceiverBase, which provides the core flash loan
 * infrastructure and handles the interaction with Aave's lending pool.
 * 
 * The contract includes all the essential components for flash loan operations: a constructor that
 * sets up the Aave pool connection, the executeOperation function where custom logic is implemented,
 * a requestFlashLoan function to initiate loans, and utility functions for balance checking and
 * token withdrawal. This serves as a foundation that developers can extend with their own arbitrage,
 * liquidation, or other DeFi strategies.
 */