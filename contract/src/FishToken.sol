// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC1155/ERC1155.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/Strings.sol";

contract FishToken is ERC1155, Ownable {
    // Token IDs
    uint256 public constant GOLDFISH = 1;
    uint256 public constant SHARK = 2;

    constructor() ERC1155("https://game.com/api/item/{id}.json") Ownable(msg.sender) {
        // Mint 100 Goldfish to the deployer
        _mint(msg.sender, GOLDFISH, 100, "");

        // Mint 1 rare Shark to the deployer
        _mint(msg.sender, SHARK, 1, "");
    }

    // Function to let the game mint more fish later (e.g., as rewards)
    // 'amount' allows for semi-fungible behavior
    function mintFish(address to, uint256 id, uint256 amount) external onlyOwner {
        _mint(to, id, amount, "");
    }

    // Override URI to return actual metadata links
    function uri(uint256 _tokenID) override public pure returns (string memory) {
        return string(
            abi.encodePacked(
                "https://game.com/api/item/",
                Strings.toString(_tokenID),
                ".json"
            )
        );
    }
}
