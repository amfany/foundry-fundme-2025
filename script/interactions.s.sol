// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;
import{Script,console} from "forge-std/Script.sol";
import{DevOpsTools} from "foundry-devops/src/DevOpsTools.sol";
import {FundMe} from "../src/FundMe.sol";


contract FundFundMe is Script {

uint constant SENDVALUE = 0.5e18;
function fundFundMe(address mostRecentDeployed) public {
    
    FundMe(payable(mostRecentDeployed)).Fund{value: SENDVALUE}();
   
    console.log("FundMe is Funded With: ", SENDVALUE);
}
    function run() external {
        address mostRecentDeployed = DevOpsTools.get_most_recent_deployment("FundMe", block.chainid);
        vm.startBroadcast();
        fundFundMe(mostRecentDeployed);
        vm.stopBroadcast();

        fundFundMe(mostRecentDeployed);
    }
}

contract WithdrawFundMe is Script {
    function withdrawFundMe(address mostRecentDeployed) public {
    vm.startBroadcast();
    FundMe(payable(mostRecentDeployed)).Withdraw();
    vm.stopBroadcast();
   
}
    function run() external {
        address mostRecentDeployed = DevOpsTools.get_most_recent_deployment("FundMe", block.chainid);
        withdrawFundMe(mostRecentDeployed);
    }
}