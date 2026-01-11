// SPDX-License-Identifier: MIT
pragma solidity >=0.7.0 <0.9.0;


contract Lottery{
    //entities- manager , players and winners
    address public manager;
    address payable[] public players;
    address payable public winner;

    constructor(){
        manager = msg.sender;

    }
    function participate() public payable{
        require(msg.value ==1 ether,"Please pay 1 ether ");
        players.push(payable(msg.sender));
    }
    function getBalance() public view returns(uint){
        require(manager==msg.sender,"You are the manager");
        return address(this).balance;
    } 

    function random() internal view returns(uint){
        return uint(keccak256(abi.encodePacked(block.prevrandao,block.timestamp,players.length)));
    }
    function pickWinner() public{
        require(manager==msg.sender,"you are not the manager");
        require(players.length>=3,"Not enough players");
        uint r= random();
        uint index = r%players.length;
        winner= players[index];
        (bool success, ) = winner.call{value: getBalance()}("");
        require(success, "Transfer failed");
        players= new address payable [](0);


    }

}