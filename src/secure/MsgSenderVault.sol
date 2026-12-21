// SPDX-License-Identifier: MIT
pragma solidity ^0.8.39;

/**
 * @title MsgSenderVault
 * @notice Version sécurisée contre tx.origin authentication.
 */
contract MsgSenderVault {
    address public owner;
    uint256 public vaultBalance;

    constructor() payable {
        owner = msg.sender;
        vaultBalance = msg.value;
    }

    /**
     * @notice Retire les fonds du coffre.
     * @dev Seul l'appelant immédiat propriétaire est autorisé.
     */
    function withdrawAll(address payable recipient) external {
        require(msg.sender == owner, "Not authorized");
        require(recipient != address(0), "Invalid recipient");

        uint256 amount = vaultBalance;
        vaultBalance = 0;

        (bool success,) = recipient.call{value: amount}("");
        require(success, "Transfer failed");
    }

    function getVaultBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
