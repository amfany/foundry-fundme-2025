// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;
import{Test, console} from "forge-std/Test.sol";
import{FundMe} from "../../src/FundMe.sol";
import {DeployFundMe} from "../../script/DeployFundMe.s.sol";

contract FundMeTest is Test {

    address TESTER = makeAddr("user");
    FundMe fundme;
    function setUp() external  {
      // fundme = new FundMe(0x694AA1769357215DE4FAC081bf1f309aDC325306);
      DeployFundMe deployfundme = new DeployFundMe();
      fundme = deployfundme.run();
      vm.deal(TESTER, 20 ether);
       
    }

    function testMininmumUSD() public view {
        
        assertEq(fundme.MINIMUM_USD(), 5e18);
       
    }

    function testOwner() public view {
       assertEq(fundme.getOwner(), msg.sender);
    }

    function testFundFunction() public {
        vm.expectRevert();
        fundme.Fund();
    }

    modifier SendETH() {
        vm.prank(TESTER);
        fundme.Fund{value: 10e18}();
        _;
    }

    function testFundUpdatesFundDateStructures() public SendETH {
        uint amountfunded = fundme.getAddressToAmmount(TESTER);
        assertEq( amountfunded, 10e18);

    }

    function testFunderAddesToArray() public SendETH {
        address funderAddress = fundme.getFunderAddress(0);
        assertEq(TESTER, funderAddress);
    }

    function testOnlyOwnerwithdraw() public SendETH {
        vm.expectRevert();
        vm.prank(TESTER);
        fundme.Withdraw();
        
    }

    function testWithdrawWithSingleFunder() public {
        // Arrange
        uint startinOwnerBalance = fundme.getOwner().balance;
        uint startingFundMeBalanace = address(fundme).balance;

        // Act
        vm.prank(fundme.getOwner());
        fundme.Withdraw();

        // Assert
        uint endingOwnerBalanace = fundme.getOwner().balance;
        uint endingFundMeBalance = address(fundme).balance;
        assertEq(endingFundMeBalance, 0);
        assertEq(startingFundMeBalanace + startinOwnerBalance, endingOwnerBalanace);
    }

    function testWithMultipleFunders() public {
        uint160 numberOfFunders = 10;
        uint160 startingFunderIndex = 1;

        for(uint i = startingFunderIndex; i < numberOfFunders; i++){
            hoax(address(uint160(i)), 50 ether);
            fundme.Fund{value: 10 ether}();
        }

        uint startingOwnerBalance = fundme.getOwner().balance;
        uint startingFundMeBalance = address(fundme).balance;

        // Act
        vm.startPrank(fundme.getOwner());
        fundme.Withdraw();
        vm.stopPrank();

        // Assert

        assertEq(address(fundme).balance, 0);
        assert(startingOwnerBalance + startingFundMeBalance == fundme.getOwner().balance);
    }
}