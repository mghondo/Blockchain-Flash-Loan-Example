// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/**
 * @title MockAddressesProvider
 * @dev A mock implementation of Aave's PoolAddressesProvider for local testing
 * This contract provides addresses of key Aave protocol contracts
 */
contract MockAddressesProvider {
    // Store the address of the mock pool contract
    address public pool;

    /**
     * @dev Constructor that sets the pool address
     * @param _pool Address of the MockPool contract to be used for flash loans
     */
    constructor(address _pool) {
        // Store the pool address that was passed during deployment
        pool = _pool;
    }

    /**
     * @dev Returns the address of the Aave lending pool
     * This function is called by flash loan contracts to find the pool
     * In the real Aave protocol, this would return the actual lending pool address
     * @return address The address of the lending pool contract
     */
    function getPool() external view returns (address) {
        // Return the stored pool address
        return pool;
    }
}

/*
 * FILE DESCRIPTION:
 * 
 * This contract acts as a mock version of Aave's PoolAddressesProvider, which serves as a central
 * registry that provides addresses of all key contracts in the Aave protocol ecosystem. In the real
 * Aave system, this provider helps maintain upgradability by allowing the protocol to update contract
 * addresses without requiring changes to dependent contracts.
 * 
 * For local testing purposes, this mock simply stores and returns the address of our MockPool contract,
 * enabling the flash loan contracts to locate and interact with the mock pool just as they would with
 * the real Aave infrastructure. This maintains the same interface and interaction patterns as the
 * production system while providing a simplified testing environment.
 */