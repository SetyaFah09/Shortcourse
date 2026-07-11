// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title PersonalVault
 * @dev A personal savings vault where funds are locked until a predetermined time.
 */
contract PersonalVault {
    address public immutable owner;     // Who owns this vault
    uint256 public unlockTime;          // When funds become available
    
    // Events
    event Deposit(address indexed sender, uint256 amount);
    event Withdrawal(uint256 amount, uint256 timestamp);
    event LockExtended(uint256 newUnlockTime);
    
    // Custom errors for gas efficiency
    error FundsLocked();
    error NotOwner();
    error InvalidUnlockTime();
    error ZeroBalance();
    error TransferFailed();

    // Access control modifier
    modifier onlyOwner() {
        if (msg.sender != owner) revert NotOwner();
        _;
    }

    /**
     * @dev Sets the owner and initial unlock time. Option to deposit ETH on deployment.
     * @param _unlockTime The timestamp (in seconds) when funds can be withdrawn.
     */
    constructor(uint256 _unlockTime) payable {
        if (_unlockTime <= block.timestamp) revert InvalidUnlockTime();
        owner = msg.sender;
        unlockTime = _unlockTime;

        if (msg.value > 0) {
            emit Deposit(msg.sender, msg.value);
        }
    }

    /**
     * @dev Owner adds ETH to the vault.
     */
    function deposit() external payable onlyOwner {
        emit Deposit(msg.sender, msg.value);
    }

    /**
     * @dev Owner retrieves all funds after the lock period expires.
     */
    function withdraw() external onlyOwner {
        if (block.timestamp < unlockTime) revert FundsLocked();
        
        uint256 amount = address(this).balance;
        if (amount == 0) revert ZeroBalance();

        // Interaction: Use secure low-level call instead of transfer() or send()
        (bool success, ) = owner.call{value: amount}("");
        if (!success) revert TransferFailed();

        emit Withdrawal(amount, block.timestamp);
    }

    /**
     * @dev Owner extends the lock period. Cannot shorten.
     * @param newTime New unlock timestamp (must be greater than current unlockTime).
     */
    function extendLock(uint256 newTime) external onlyOwner {
        if (newTime <= unlockTime) revert InvalidUnlockTime();
        
        unlockTime = newTime;
        emit LockExtended(newTime);
    }

    /**
     * @dev Fallback function to accept ETH directly sent to the contract address.
     */
    receive() external payable {
        if (msg.sender != owner) revert NotOwner();
        emit Deposit(msg.sender, msg.value);
    }
}
