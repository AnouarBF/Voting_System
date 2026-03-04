// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract VotingSystem {

    error Vote__Invalid_Address();
    error Vote__Invalid_partyID();

    event Voted(uint indexed partyID, uint indexed VotesNumber);

    mapping(address => uint) private s_partyID;
    mapping(uint => uint) private s_votesNum;
    mapping(address => uint) private s_votedFor;
    uint private immutable i_partiesAmount;


    // This Modifier could be updated in future upgrades !!!
    modifier isValid_VoterAddress(address _voter) {
        if(_voter == address(0)) revert Vote__Invalid_Address();
        _;
    }

    modifier isValid_PartyNum(uint _partyNum) {
        if(_partyNum > i_partiesAmount || _partyNum == 0) revert Vote__Invalid_partyID();
        _;
    }

    constructor(address[] memory _parties) {
        i_partiesAmount = _parties.length;
        for(uint i = 1; i <= i_partiesAmount; i++){
            s_partyID[_parties[i]] = i;
        } 
    }

    function vote(uint _partyID) external isValid_VoterAddress(msg.sender) isValid_PartyNum(_partyID){
        if(_partyID > i_partiesAmount || _partyID == 0) revert Vote__Invalid_partyID();
        s_votedFor[msg.sender] = _partyID;
        s_votesNum[_partyID]++;
        emit Voted(_partyID, s_votesNum[_partyID]);
    }

    function get_PartyID(address _party) external view returns(uint) {
        return s_partyID[_party];
    }

    function get_votesNum(uint _party) external view returns(uint) {
        return s_votesNum[_party];
    }

}