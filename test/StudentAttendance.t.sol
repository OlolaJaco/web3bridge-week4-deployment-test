// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {StudentAttendance} from "../src/StudentAttendance.sol";

contract StudentAttendanceTest is Test {
    StudentAttendance public attendance;

    event StudentAdded(uint256 indexed studentId, string name, uint256 age);
    event AttendanceUpdated(uint256 indexed studentId, bool present);

    function setUp() public {
        attendance = new StudentAttendance();
    }

    function test_AddStudent() public {
        vm.expectEmit(true, false, false, true);
        emit StudentAdded(0, "Alice", 20);

        attendance.addStudent("Alice", 20);

        (string memory name, uint256 age, bool present) = attendance.getStudent(0);
        assertEq(name, "Alice");
        assertEq(age, 20);
        assertEq(present, false);
        assertEq(attendance.getTotalStudents(), 1);
    }

    function test_AddMultipleStudents() public {
        attendance.addStudent("Alice", 20);
        attendance.addStudent("Bob", 22);

        assertEq(attendance.getTotalStudents(), 2);

        (string memory name1,,) = attendance.getStudent(0);
        (string memory name2,,) = attendance.getStudent(1);
        assertEq(name1, "Alice");
        assertEq(name2, "Bob");
    }

    function test_UpdateAttendance() public {
        attendance.addStudent("Alice", 20);

        vm.expectEmit(true, false, false, true);
        emit AttendanceUpdated(0, true);

        attendance.updateAttendance(0, true);

        (,, bool present) = attendance.getStudent(0);
        assertEq(present, true);
    }

    function test_RevertUpdateAttendance_InvalidId() public {
        vm.expectRevert("Student does not exist");
        attendance.updateAttendance(0, true);
    }

    function test_RevertGetStudent_InvalidId() public {
        vm.expectRevert("Student does not exist");
        attendance.getStudent(0);
    }
}
