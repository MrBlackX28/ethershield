// SPDX-License-Identifier: MIT
pragma solidity ^0.8.39;

/**
 * @title ReentrancyVault
 * @notice Contrat volontairement vulnérable à la reentrancy.
 * @dev Utilisé uniquement dans le laboratoire local EtherShield.
 */
contract ReentrancyVault {
    mapping(address => uint256) public balances;

    // Déposer des ETH dans le coffre.
    function deposit() external payable {
        require(msg.value > 0, "Deposit must be greater than zero");
        balances[msg.sender] += msg.value;
    }

    // Retirer son solde (version vulnérable).
    function withdraw() external {
        uint256 amount = balances[msg.sender];

        require(amount > 0, "Insufficient balance");

        // VULNERABILITE : appel externe avant mise à jour du solde.
        (bool success,) = msg.sender.call{value: amount}("");

        require(success, "Transfer failed");

        // Mise à jour effectuée trop tard.
        balances[msg.sender] = 0;
    }

    // Consulter le solde total du coffre.
    function getVaultBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
