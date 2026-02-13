// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script, console} from "forge-std/Script.sol";
import {StudentAttendance} from "../src/StudentAttendance.sol";

contract StudentAttendanceScript is Script {
    function run() public {
        vm.startBroadcast();

        StudentAttendance attendance = new StudentAttendance();
        console.log("StudentAttendance deployed at:", address(attendance));

        vm.stopBroadcast();
    }
}
