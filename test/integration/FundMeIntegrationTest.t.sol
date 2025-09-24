// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;
import{Test,console} from "forge-std/Test.sol";
import{DevOpsTools} from "foundry-devops/src/DevOpsTools.sol";
import {FundMe} from "../../src/FundMe.sol";
import{FundFundMe,WithdrawFundMe} from "../../script/interactions.s.sol";
import {DeployFundMe} from "../../script/DeployFundMe.s.sol";

contract FundMeIntegrationTest is Test {

    address TESTER = makeAddr("user");
    FundMe fundme;
    FundFundMe fundfundme;
    WithdrawFundMe withdrawFundME;
   

    function setUp() external {
       DeployFundMe deployfundme = new DeployFundMe();
       fundme = deployfundme.run();
       fundfundme = new FundFundMe();
       withdrawFundME = new WithdrawFundMe();
       vm.deal(address(fundfundme), 100e18);
       
    }

    function testInteractionFund() public {
      vm.prank(address(fundfundme));
      
      fundfundme.fundFundMe(address(fundme));
      address funder = fundme.getFunderAddress(0);
      assert(funder == address(fundfundme));

    }

    function testInteractionWithdraw() public {
      withdrawFundME.withdrawFundMe(address(fundme));
      assertEq(address(fundme).balance,0);

    }
}
