// SPDX-License-Identifier: MIT
// Compatible with OpenZeppelin Contracts ^5.4.0
pragma solidity ^0.8.27;

import {AccessControl} from "@openzeppelin/contracts/access/AccessControl.sol";
import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

interface IBountyToken {
    function transferFrom(address from, address to, uint amount) external  returns (bool);
    function allowance(address owner, address spender) external view returns (uint256);
    function balanceOf(address account) external view returns (uint256);
}
contract BountyBoard {
    struct Bounty{
        string  nameOfBounty;
        string bountyDescription;
        uint reward;
        string submissionLink;
        address poster;
        address worker;
        bool bountyStatus;
    }
    uint public bountyCount;
    IBountyToken public bountyTokenAddress;
    mapping (uint => Bounty) public ledger;

    constructor (address _bountyTokenAddress){
        bountyTokenAddress =IBountyToken( _bountyTokenAddress);
    }

    function postBounty(string memory _name, string memory _description, uint _reward) public {
        require(bountyTokenAddress.balanceOf(msg.sender) >= _reward, "You dont have enough Token!");
        require(bountyTokenAddress.allowance(msg.sender, address(this)) >= _reward, "You are not allowed for this action");

        Bounty storage newBounty = ledger[bountyCount];
        newBounty.poster=msg.sender;
        newBounty.nameOfBounty=_name;
        newBounty.bountyDescription=_description;
        newBounty.reward=_reward;
        newBounty.bountyStatus= false;

        bountyCount ++;
    }

    function submitWork(uint _id, string memory _submissionLink) public {
        require(ledger[_id].bountyStatus == false,"Bounty had been completed !!!");

        Bounty storage newSubmission = ledger[_id];
        newSubmission.worker=msg.sender;
        newSubmission.submissionLink= _submissionLink;
    }

    function approveSubmission(uint _id) public{
        require(ledger[_id].bountyStatus == false,"Bounty had been completed !!!");
        require(ledger[_id].poster == msg.sender,"Invalid access!!!");

        Bounty storage approval= ledger[_id];
        approval.bountyStatus = true;

        bountyTokenAddress.transferFrom(msg.sender, ledger[_id].worker, ledger[_id].reward);
    }


}