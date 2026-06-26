// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
// Read this Report
// https://github.com/code-423n4/2023-02-kuma-findings/issues/3
contract BuggyToken {
    mapping(address => uint256) public balances;

    

    function mint(address user, uint256 amount) public {
        balances[user] += amount;
    }

    function transfer(address from, address to, uint256 amount) public {
        require(balances[from] >= amount, "Not enough balance");

        // Read balances first (temporary variables)
        uint256 fromBalance = balances[from];
        uint256 toBalance = balances[to];

        // Calculate new balances
        uint256 newFromBalance = fromBalance - amount;
        uint256 newToBalance = toBalance + amount;

        // Write back
        balances[from] = newFromBalance;
        balances[to] = newToBalance;
    }
}