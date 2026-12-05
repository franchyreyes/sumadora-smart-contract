# Sistema Sumador Interoperable en Solidity

Proyecto desarrollado en **Solidity (`0.8.24`)** que implementa una arquitectura modular de contratos inteligentes para separar la **lógica de cálculo** del **almacenamiento de estado**, comunicándose entre sí mediante el uso de una interfaz.

## 🚀 Arquitectura y Funcionamiento

El sistema está compuesto por tres piezas clave dentro de la Máquina Virtual de Ethereum (EVM):

1. **`Resultado.sol` (Almacenamiento):** Guarda en una variable de estado privada (`resultado`) el valor obtenido y expone funciones para escribirlo (`setResultado`) y consultarlo (`getResultado`).
2. **`IResultado.sol` (Interfaz):** Define la firma de comunicación para que otros contratos puedan interactuar con `Resultado` sin conocer su implementación interna.
3. **`Sumador.sol` (Lógica):** Recibe dos números enteros (`uint256`), calcula la suma y envía el resultado al contrato `Resultado` mediante la interfaz `IResultado`.

## 📂 Estructura del Proyecto

```text
├── Sumador.sol       # Contrato de lógica que realiza la suma y llama al almacenamiento
├── Resultado.sol     # Contrato que almacena y permite consultar el resultado
├── IResultado.sol    # Interfaz de comunicación entre Sumador y Resultado
└── README.md         # Documentación del proyecto
```

## 🛠️ Especificaciones Técnicas

* **Lenguaje:** Solidity `0.8.24`
* **Licencia:** MIT

### 1. Contrato `Sumador.sol`

| Función | Visibilidad / Mutabilidad | Parámetros | Descripción |
| :--- | :--- | :--- | :--- |
| `constructor` | `public` | `address contrato_` | Guarda la dirección del contrato `Resultado` desplegado. |
| `sumar` | `external` | `uint256 numero1_`, `uint256 numero2_` | Suma ambos números y ejecuta `setResultado()` en el contrato `Resultado`. |

### 2. Contrato `Resultado.sol`

| Función | Visibilidad / Mutabilidad | Parámetros / Retorno | Descripción |
| :--- | :--- | :--- | :--- |
| `setResultado` | `external` | `uint256 value_` | Actualiza la variable privada `resultado` con el nuevo valor. |
| `getResultado` | `public view` | `returns (uint256)` | Devuelve el último valor almacenado en `resultado`. |

## 📋 Orden de Despliegue y Uso

1. **Desplegar `Resultado.sol`** y copiar la dirección generada del contrato.
2. **Desplegar `Sumador.sol`**, pasando en el `constructor` la dirección de `Resultado`.
3. **Ejecutar `sumar(numero1, numero2)`** en `Sumador` para realizar la operación.
4. **Consultar `getResultado()`** en `Resultado` para verificar que el valor se guardó correctamente.

## 📄 Licencia

Este proyecto está bajo la Licencia **MIT**.