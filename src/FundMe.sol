//FUNCTIONALITIES
//Get Funds From Users
//Withdraw Funds
//Set Minimum Funding Value In USD

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {PriceConverter} from "src//Priceconverter.sol";
import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";
error NotOwner();
contract FundMe {

    using PriceConverter for uint;
    uint public constant MINIMUM_USD = 5e18;
    address private immutable i_owner;
    AggregatorV3Interface private s_pricefeed;

    address[] private s_funders;
    mapping(address => uint) private s_amountFunded;

    constructor( address _price) {
        i_owner = msg.sender;
        s_pricefeed = AggregatorV3Interface(_price);
    }

    function Fund() public payable {
        require(msg.value.getConversionRate(s_pricefeed) >= MINIMUM_USD, "Please Deposit Higher Amount");
        s_funders.push(msg.sender);
        s_amountFunded[msg.sender] += msg.value;
    }

    function Withdraw() public OnlyOwner {
    uint counter = s_funders.length;
    for(uint i = 0; i < counter; i++){
        address Funder = s_funders[i];
        s_amountFunded[Funder] = 0;
    }
    s_funders = new address[](0);
    (bool CallSuccess,) = payable (msg.sender).call{value: address(this).balance}("");
    require(CallSuccess, "Withdrawal Failed");
    }

    modifier OnlyOwner(){
        if (msg.sender != i_owner) {
            revert NotOwner();
        }

        _;
    }

    receive() external payable{
        Fund();
    }

    fallback() external payable{
        Fund();
    }

    function getAddressToAmmount(address FunderAddress) external view returns(uint) {
        return s_amountFunded[FunderAddress];
    }
   

    function getFunderAddress(uint index) external view returns(address){
        return s_funders[index];
    }

    function getOwner() external view returns(address){
        return i_owner;
    }

}