// SPDX-License-Identifier: MIT
pragma solidity ^0.8.39;

import {ReentrancyGuard} from "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

/**
 * @title SafeVault
 * @notice Version sécurisée contre les attaques de reentrancy.
 */
contract SafeVault is ReentrancyGuard {
    mapping(address => uint256) public balances;

    function deposit() external payable {
        require(msg.value > 0, "Deposit must be greater than zero");
        balances[msg.sender] += msg.value;
    }

    function withdraw() external nonReentrant {
        uint256 amount = balances[msg.sender];

        require(amount > 0, "Insufficient balance");

        // Checks-Effects-Interactions :
        // Mise à jour du solde avant l'appel externe.
        balances[msg.sender] = 0;

        (bool success,) = msg.sender.call{value: amount}("");

        require(success, "Transfer failed");
    }

    function getVaultBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
