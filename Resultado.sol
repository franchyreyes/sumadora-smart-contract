// Licencia
// SPDX-License-Identifier: MIT

// Version
pragma solidity 0.8.24;

// contrato
contract Resultado{

    uint256 private resultado;

    function setResultado(uint256 value_) external{
        resultado = value_;
    }

    function getResultado() public view returns (uint256){
        return resultado;
    }
}