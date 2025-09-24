// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;
import{Script} from "forge-std/Script.sol";
import {MockV3Aggregator} from "../src/mocks/mockAggregatorV3.sol";

//if we are on anvil this contract we auto deploy mock pricefeed
//else if will grab the address of the network we are using

contract HelperConfig is Script {
    uint8 public constant ETHDECIMAL = 8;
    int256 public constant INITIAL_PRICE = 2000e8;
    struct NetworkConfig{
        address PriceFeed;
    }

    NetworkConfig public activeNetworkConfig;
    constructor() {
        if(block.chainid == 11155111){
            activeNetworkConfig = getSepoliaConfig();
        }
        else{
            activeNetworkConfig = getAnvilETHConfig();
        }
    }
    function getSepoliaConfig() public pure returns(NetworkConfig memory) {
        NetworkConfig memory sepoliaConfig = NetworkConfig({PriceFeed: 0x694AA1769357215DE4FAC081bf1f309aDC325306});
        return sepoliaConfig;
    }

    function getAnvilETHConfig() public returns(NetworkConfig memory) {
        if(activeNetworkConfig.PriceFeed != address(0)) {
            return activeNetworkConfig;
        }
        vm.startBroadcast();
        MockV3Aggregator mockV3aggregator = new MockV3Aggregator(ETHDECIMAL, INITIAL_PRICE);
        vm.stopBroadcast();

        NetworkConfig memory anvilConfig = NetworkConfig({PriceFeed: address(mockV3aggregator)});
        return anvilConfig;
    }

}