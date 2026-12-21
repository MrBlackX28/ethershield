// SPDX-License-Identifier: MIT
pragma solidity ^0.8.39;

/**
 * @title TxOriginVault
 * @notice Contrat volontairement vulnérable à tx.origin authentication.
 * @dev Utilisé uniquement dans le laboratoire local EtherShield.
 */
contract TxOriginVault {
    address public owner;
    uint256 public vaultBalance;

    constructor() payable {
        owner = msg.sender;
        vaultBalance = msg.value;
    }

    /**
     * @notice Retire les fonds du coffre.
     * @dev VULNERABILITE : utilise tx.origin pour authentifier l'utilisateur.
     */
    function withdrawAll(address payable recipient) external {
        require(tx.origin == owner, "Not authorized");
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
