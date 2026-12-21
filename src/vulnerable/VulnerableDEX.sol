// SPDX-License-Identifier: MIT
pragma solidity ^0.8.39;

/**
 * @title VulnerableDEX
 * @notice DEX pédagogique vulnérable au Front-running.
 * @dev Utilisé uniquement dans le laboratoire local EtherShield.
 */
contract VulnerableDEX {
    uint256 public reserveETH;
    uint256 public reserveToken;

    mapping(address => uint256) public tokenBalances;

    uint256 private constant FEE_NUMERATOR = 997;
    uint256 private constant FEE_DENOMINATOR = 1000;

    constructor(uint256 initialTokenReserve) payable {
        require(msg.value > 0, "Initial ETH reserve required");
        require(initialTokenReserve > 0, "Initial token reserve required");

        reserveETH = msg.value;
        reserveToken = initialTokenReserve;
    }

    /**
     * @notice Échange des ETH contre des tokens.
     * @dev VULNERABILITE : aucune protection minAmountOut.
     */
    function swapExactETHForTokens() external payable returns (uint256 amountOut) {
        require(msg.value > 0, "Invalid ETH amount");

        uint256 amountInWithFee = msg.value * FEE_NUMERATOR;

        amountOut = (amountInWithFee * reserveToken) / (reserveETH * FEE_DENOMINATOR + amountInWithFee);

        require(amountOut > 0, "Insufficient output");

        reserveETH += msg.value;
        reserveToken -= amountOut;

        tokenBalances[msg.sender] += amountOut;
    }
}
