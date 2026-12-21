
 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.39;

import {ECDSA} from "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";
import {MessageHashUtils} from "@openzeppelin/contracts/utils/cryptography/MessageHashUtils.sol";

/**
 * @title SecureSignature
 * @notice Version sécurisée contre les attaques Signature Replay.
 */
contract SecureSignature {
    using ECDSA for bytes32;

    address public immutable signer;

    mapping(address => uint256) public balances;

    // Compteur de signatures utilisées.
    mapping(address => uint256) public nonces;

    constructor() {
        signer = msg.sender;
    }

    function deposit() external payable {
        require(msg.value > 0, "Invalid deposit");
        balances[msg.sender] += msg.value;
    }

    function claim(
        address recipient,
        uint256 amount,
        uint256 nonce,
        uint8 v,
        bytes32 r,
        bytes32 s
    ) external {
        require(recipient != address(0), "Invalid recipient");
        require(nonce == nonces[signer], "Invalid nonce");

        bytes32 messageHash = keccak256(
            abi.encode(
                address(this),
                block.chainid,
                recipient,
                amount,
                nonce
            )
        );

        bytes32 ethSignedMessageHash =
            MessageHashUtils.toEthSignedMessageHash(messageHash);

        address recoveredSigner = ECDSA.recover(
            ethSignedMessageHash,
            v,
            r,
            s
        );

        require(recoveredSigner == signer, "Invalid signature");
        require(balances[signer] >= amount, "Insufficient balance");

        // Invalider la signature avant de modifier les soldes.
        nonces[signer] = nonce + 1;

        balances[signer] -= amount;
        balances[recipient] += amount;
    }
}
