// SPDX-License-Identifier: MIT
pragma solidity ^0.8.39;

/**
 * @title SecureDEX
 * @notice DEX pédagogique avec protection contre le slippage.
 */
contract SecureDEX {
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
     * @param minAmountOut Quantité minimale de tokens attendue.
     * @param deadline Date limite d'exécution.
     */
    function swapExactETHForTokens(uint256 minAmountOut, uint256 deadline)
        external
        payable
        returns (uint256 amountOut)
    {
        require(block.timestamp <= deadline, "Transaction expired");
        require(msg.value > 0, "Invalid ETH amount");

        uint256 amountInWithFee = msg.value * FEE_NUMERATOR;

        amountOut = (amountInWithFee * reserveToken) / (reserveETH * FEE_DENOMINATOR + amountInWithFee);

        require(amountOut > 0, "Insufficient output");

        // Protection contre un prix devenu trop défavorable.
        require(amountOut >= minAmountOut, "Slippage exceeded");

        reserveETH += msg.value;
        reserveToken -= amountOut;

        tokenBalances[msg.sender] += amountOut;
    }
}
