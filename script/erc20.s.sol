// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.30;

import "forge-std/Script.sol";
import "../src/IErc20.sol";

contract erc20 is Script{

    IERC20 router = IERC20(0x6B175474E89094C44Da98b954EedeAC495271d0F);
    address whale = 0x28C6c06298d514Db089934071355E5743bf21d60;

    address addr1 = address(0x01);
    address addr2 = address(0x02);
    address addr3 = address(0x03);
    address addr4 = address(0x04);

    function run() external{
        this.checkBalance();
    }

    function checkBalance() external{
        vm.startPrank(whale);

        uint balance = router.balanceOf(whale);

        console.log(balance);

    } 


}