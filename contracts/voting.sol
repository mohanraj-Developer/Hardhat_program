// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.0;
contract Voting{
    address public owner;
    struct Candidate{
        uint id; string name; uint voteCount;
    }
    mapping (uint => Candidate) public candidates;
    mapping (address => bool) public hasVoted;

    uint public CandidatesCount;

    event Voted(address voter, uint candidateId);
    constructor(){
        owner = msg.sender;
        addCandidate("C1");
        addCandidate("C2");
        addCandidate("C3");
    }

    function addCandidate(string memory _name) public{
        require(msg.sender == owner, "Only owner can add candidates");
        CandidatesCount++;
        candidates[CandidatesCount] = Candidate(CandidatesCount, _name, 0);
    }
    function vote(uint _candidateId) public{
        require(!hasVoted[msg.sender], "Already Voted");
        require(_candidateId >0 && _candidateId <= CandidatesCount, "Invalid Candidate");
        hasVoted [msg.sender] = true;
        candidates[_candidateId].voteCount++;
        emit Voted(msg.sender, _candidateId);
    }
    function getWinner() public view returns (string memory){
        uint maxVotes = 0;
        uint winnerId = 0;
        for (uint i =1; i<= CandidatesCount; i++){
            if (candidates[i].voteCount > maxVotes){
                maxVotes = candidates[i].voteCount;
                winnerId = i;
            }
        }
        return candidates[winnerId].name;
    }
    }