// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title PriceOracle
 * @notice Prezzo di riferimento GPTOK espresso in USD (6 decimi).
 * Le ricompense del protocollo sono ESPRESSE IN USD e convertite in GPTOK
 * al cambio corrente: se il token sale di valore ne vengono pagati meno,
 * il costo reale resta sempre lo stesso (whitepaper v1.1).
 * Aggiornato dal multisig entro limiti di sicurezza.
 */
contract PriceOracle is Ownable {
    uint256 public constant MAX_PRICE = 1_000_000 * 10**6; // limite sicurezza: 1M USD per GPTOK
    uint256 public price; // USD per 1 GPTOK, 6 decimi (0.10 USD = 100000)

    event PriceUpdated(uint256 oldPrice, uint256 newPrice);
    event OwnershipAbandoned(address indexed previousOwner);

    constructor(uint256 _initialPrice) Ownable() {
        require(_initialPrice > 0 && _initialPrice <= MAX_PRICE, "PriceOracle: bad initial price");
        price = _initialPrice;
        emit PriceUpdated(0, _initialPrice);
    }

    function getPrice() external view returns (uint256) {
        return price;
    }

    function setPrice(uint256 newPrice) external onlyOwner {
        require(newPrice > 0 && newPrice <= MAX_PRICE, "PriceOracle: bad price");
        emit PriceUpdated(price, newPrice);
        price = newPrice;
    }

    function abandonOwnership() external onlyOwner {
        emit OwnershipAbandoned(msg.sender);
        _transferOwnership(address(0));
    }
}
