// SPDX-License-Identifier: MIT
pragma solidity ^0.8.39;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title SecureAccessControl
 * @notice Contrat sécurisé avec contrôle d'accès Ownable.
 */
contract SecureAccessControl is Ownable {
    constructor() Ownable(msg.sender) {}

    /**
     * @notice Transfère la propriété du contrat.
     * @dev Seul le propriétaire peut appeler cette fonction.
     */
    function changeOwner(address newOwner) external onlyOwner {
        transferOwnership(newOwner);
    }

    function privilegedAction() external view onlyOwner returns (bool) {
        return true;
    }
}
