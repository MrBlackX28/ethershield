
 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.39;

/**
 * @title VulnerableSignature
 * @notice Contrat volontairement vulnérable au Signature Replay.
 * @dev Utilisé uniquement dans le laboratoire local EtherShield.
 */
contract VulnerableSignature {
    address public signer;
    mapping(address => uint256) public balances;

    constructor() {
        signer = msg.sender;
    }

    function deposit() external payable {
        require(msg.value > 0, "Invalid deposit");
        balances[msg.sender] += msg.value;
    }

    /**
     * @notice Autorise un paiement par signature.
     * @dev VULNERABILITE : aucune protection contre la réutilisation.
     */
    function claim(
        address recipient,
        uint256 amount,
        uint8 v,
        bytes32 r,
        bytes32 s
    ) external {
        bytes32 messageHash = keccak256(
            abi.encodePacked(recipient, amount)
        );

        bytes32 ethSignedMessageHash = keccak256(
            abi.encodePacked(
                "\x19Ethereum Signed Message:\n32",
                messageHash
            )
        );

        address recoveredSigner = ecrecover(
            ethSignedMessageHash,
            v,
            r,
            s
        );

        require(recoveredSigner == signer, "Invalid signature");
        require(balances[signer] >= amount, "Insufficient balance");

        // VULNERABILITE : la signature peut être réutilisée.
        balances[signer] -= amount;
        balances[recipient] += amount;
    }
}
