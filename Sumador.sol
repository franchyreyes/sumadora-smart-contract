// Licencia
// SPDX-License-Identifier: MIT

// Version
pragma solidity 0.8.24;

// imports
import "./IResultado.sol";

// contrato
contract Sumador{

    address ContratoResultado;

    constructor(address contrato_){
        ContratoResultado = contrato_;
    }

    function sumar(uint256 numero1_, uint256 numero2_) external {
        uint256 resultado_ = numero1_ + numero2_;
        IResultado(ContratoResultado).setResultado(resultado_);
        

    }

 //palabra (function) + nombre + argumentos + visibilidad + modificadores + tipo de retorno

}