// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;
import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";
library PriceConverter {

    function getprice(AggregatorV3Interface pricefeed) internal view returns(uint){
        (,int price,,,)=pricefeed.latestRoundData();
        return uint(price * 1e10);

    }

function getConversionRate(uint _amount,AggregatorV3Interface pricefeed) internal view returns(uint){
    uint ethprice = getprice(pricefeed);
    uint AmountInUSD = (ethprice * _amount) / 1e18;
    return AmountInUSD;

}
    
}