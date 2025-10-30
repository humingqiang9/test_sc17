// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BalanceStorage {
    // Mapping para almacenar el balance de cada dirección
    mapping(address => uint256) private balances;

    // Función para establecer el balance de una dirección
    function setBalance(address _account, uint256 _amount) public {
        balances[_account] = _amount;
    }

    // Función para obtener el balance de una dirección
    function getBalance(address _account) public view returns (uint256) {
        return balances[_account];
    }

    // Función para incrementar el balance de una dirección
    function addBalance(address _account, uint256 _amount) public {
        balances[_account] += _amount;
    }

    // Función para reducir el balance de una dirección
    function subtractBalance(address _account, uint256 _amount) public {
        require(balances[_account] >= _amount, "Insufficient balance");
        balances[_account] -= _amount;
    }
}