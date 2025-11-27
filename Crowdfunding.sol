// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title TaskManager Project Contract
 * @dev A simple contract for creating and managing tasks.
 */
contract Project {
    address public owner;

    struct Task {
        string description;
        bool completed;
    }

    Task[] public tasks;

    event TaskCreated(uint256 taskId, string description);
    event TaskCompleted(uint256 taskId);

    constructor() {
        owner = msg.sender;
    }

    // 1. Create a new task
    function createTask(string calldata _description) external {
        require(bytes(_description).length > 0, "Description required");

        tasks.push(Task(_description, false));
        emit TaskCreated(tasks.length - 1, _description);
    }

    // 2. Mark a task as completed
    function completeTask(uint256 _taskId) external {
        require(_taskId < tasks.length, "Invalid task ID");
        require(!tasks[_taskId].completed, "Task already completed");

        tasks[_taskId].completed = true;
        emit TaskCompleted(_taskId);
    }

    // 3. Get total number of tasks
    function getTaskCount() external view returns (uint256) {
        return tasks.length;
    }
}
