// SPDX-License-Identifier: MIT
pragma solidity ^0.8.39;

/**
 * @title VulnerableAccessControl
 * @notice Contrat volontairement vulnérable au défaut de contrôle d'accès.
 * @dev Utilisé uniquement dans le laboratoire local EtherShield.
 */
contract VulnerableAccessControl {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    /**
     * @notice Change le propriétaire du contrat.
     * @dev VULNERABILITE : aucune vérification de l'appelant.
     */
    function changeOwner(address newOwner) external {
        require(newOwner != address(0), "Invalid owner");

        // N'importe qui peut modifier le propriétaire.
        owner = newOwner;
    }

    function privilegedAction() external view returns (bool) {
        return msg.sender == owner;
    }
}
