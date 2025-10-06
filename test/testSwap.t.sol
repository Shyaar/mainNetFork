// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.30;

import "forge-std/Test.sol";
import "../src/IErc20.sol";

contract swapTest is Test {
    IERC20 router;
    address whale;

    address addr1 = address(0x01);
    address addr2 = address(0x02);
    address addr3 = address(0x03);

    function setUp() external {
        router = IERC20(0x6B175474E89094C44Da98b954EedeAC495271d0F);
        whale = 0x28C6c06298d514Db089934071355E5743bf21d60;
        vm.startPrank(whale);
    }

    function testName() external view {
        string memory name = router.name();
        console.log(name);
    }

    function testBalanceOf() view external{
        // vm.startPrank(whale);
        uint balance = router.balanceOf(whale);
        console.log("Whale DAI balance:", balance / 1e18);
    }

    function testTransfer() external{
        uint8 amount= 100;

        console.log(router.balanceOf(addr2),router.balanceOf(whale));

        router.transfer(addr2, amount);

        console.log(router.balanceOf(addr2),router.balanceOf(whale));
    }
}
