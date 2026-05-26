// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StudentRecords {
    struct Student {
        string studentId;
        string name;
        uint256 age;
        string department;
        bool exists;
    }

    mapping(string => Student) private students;
    string[] private studentIds;

    event StudentAdded(string studentId, string name, uint256 age, string department);
    event StudentUpdated(string studentId, string name, uint256 age, string department);

    function addStudent(
        string memory _studentId,
        string memory _name,
        uint256 _age,
        string memory _department
    ) public {
        require(bytes(_studentId).length > 0, "Student ID is required");
        require(bytes(_name).length > 0, "Name is required");
        require(_age > 0, "Age must be greater than 0");
        require(bytes(_department).length > 0, "Department is required");
        require(!students[_studentId].exists, "Student already exists");

        students[_studentId] = Student(_studentId, _name, _age, _department, true);
        studentIds.push(_studentId);

        emit StudentAdded(_studentId, _name, _age, _department);
    }

    function updateStudent(
        string memory _studentId,
        string memory _name,
        uint256 _age,
        string memory _department
    ) public {
        require(students[_studentId].exists, "Student does not exist");
        require(bytes(_name).length > 0, "Name is required");
        require(_age > 0, "Age must be greater than 0");
        require(bytes(_department).length > 0, "Department is required");

        students[_studentId].name = _name;
        students[_studentId].age = _age;
        students[_studentId].department = _department;

        emit StudentUpdated(_studentId, _name, _age, _department);
    }

    function getStudent(
        string memory _studentId
    ) public view returns (
        string memory,
        string memory,
        uint256,
        string memory
    ) {
        require(students[_studentId].exists, "Student does not exist");

        Student memory student = students[_studentId];

        return (
            student.studentId,
            student.name,
            student.age,
            student.department
        );
    }

    function getTotalStudents() public view returns (uint256) {
        return studentIds.length;
    }

    function getStudentIdByIndex(uint256 _index) public view returns (string memory) {
        require(_index < studentIds.length, "Invalid index");
        return studentIds[_index];
    }
}