// SPDX-License-Identifier: MIT
  pragma solidity ^0.8.25;

import {Test} from "forge-std/Test.sol";
import {console} from "forge-std/console.sol";
import {BEAT} from "../src/BEAT.sol";
import {festival} from "../src/festival/Festival.sol";
import {ERC20} from "openzeppelin-contracts/token/ERC20/ERC20.sol";
import {AccessControl} from "openzeppelin-contracts/access/AccessControl.sol";
import {ERC20Burnable} from "openzeppelin-contracts/token/ERC20/extensions/ERC20Burnable.sol";
import {Ownable} from "openzeppelin-contracts/access/Ownable.sol";

/** @title PoC for Permanent Lock of Festival Contract
    @author Security Researcher
    @notice This PoC demonstrates the risk of permanently locking a contract reference
            due to a one-time set function without upgrade capabilities.
            @dev This is inspired by the FestivalLock issue in Festival.sol
            */

// Vulnerable Ticket System Contract
contract VulnerableTicketSystem {
    address public festivalContract;
    address public owner;


    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Only Owner");
        _;
    }

    function setFestivalContract(address _festival) external onlyOwner {
        require(festivalContract == address(0), "Festival contract already set"); //@audit cannot be reused for other festivals
        festivalContract = _festival;
    }
}

// Malicious/Wrong Festival Contract
contract MaliciousFestival {
    function exploit() external pure returns (string memory) {
        return "This is a malicious contract";
    }
}

contract UpgradedFestival {
     function newFeature() external pure returns (string memory) {
        return "This is an upgraded festival contract";
     }
}

// Test Contract to demonstrate the PoC
contract FestivalLockPoC is Test {
    VulnerableTicketSystem public ticketSystem;
    MaliciousFestival public maliciousFestival;
    UpgradedFestival public upgradedFestival;

    address public owner;
    
    function setUp() public {
        owner = address(this);
        ticketSystem = new VulnerableTicketSystem();
        maliciousFestival = new MaliciousFestival();
        upgradedFestival = new UpgradedFestival();
    }
    

    function testPermanentLockScenario() public {
        console.log("\n=== Scenario: Permanent Lock of Festival Contract ===\n");
        
        
        // Step 1: Owner sets malicious/wrong festival contract
           console.log("Step 1: Owner sets malicious festival contract");
           ticketSystem.setFestivalContract(address(maliciousFestival));
              console.log("Festival contract set to:", ticketSystem.festivalContract());


        // step 2: Owner attempts to set correct festival contract
           console.log("\nStep 2: Owner attempts to set correct festival contract");
              vm.expectRevert("Festival contract already set");


        // step 3: This will fail due to the one-time set restriction
        ticketSystem.setFestivalContract(address(upgradedFestival));
           console.log("Attempted to set festival contract to upgraded version");
            console.log("UpgradedFestival contract deployed");
            console.log("Attempted to upgrade festival contract to new version");
            console.log("Upgrade failed due to permanent lock");
            console.log("Business growth hindered by inability to adapt");

        // step 4: Demonstrate impact of permanent lock 
           console.log ("\nstep 4: Demonstrate impact of permanent lock");
           console.log("System permanently locked to malicious contract");
        
        console.log("Owner cannot update to correct contract");
        console.log("All future interactions are compromised");
        console.log("Business continuity at risk");
        console.log("System permanently locked to malicious contract");
    }

    function testScenario_SecurityIssue() public {
         console.log("\n=== Scenario: Security Issue Require Emergency Update ===\n");

        // Set initial contract
         ticketSystem.setFestivalContract(address(maliciousFestival));
         console.log("Initial Festival contract deployed");
         

        // Security issue discovered 
        console.log("\nSecurity Issue Discoverd:");
        console.log("- Critical vulnerability found in current festival contract");
        console.log("- Immediate replacement required to protect users");

        
        // Attempt emergency update
        vm.expectRevert("Festival contract already set");
        ticketSystem.setFestivalContract(address(upgradedFestival));
            console.log("Attempted to set festival contract to upgraded version");
    }
    
    function testScenario_SecurityIssue () public {
        console.log("\n=== Scenario: Business Evolution Requires New Features ===\n");
    }
        
        // Initial setup with vulnerable contract
          MaliciousFestival maliciousFestival = new MaliciousFestival();
            UpgradedFestival upgradedFestival = new UpgradedFestival();
            ticketSystem.setFestivalContract(address(maliciousFestival));
            console.log("Initial Festival contract deployed");

        
        // Business requirements evolve
          console.log('\nBusiness Requirements Evolve:');
          console.log("- New features needed to stay competitive");
            console.log("- Current contract lacks upgrade path");


        // Attempt to upgrade contract 
         vm.expectRevert("Festival contract already set");
         ticketSystem.setFestivalContract(address(upgradedFestival));
            console.log("Attempted to set festival contract to upgraded version");
            console.log("UpgradedFestival contract deployed");
            console.log("Attempted to upgrade festival contract to new version");
            console.log("Upgrade failed due to permanent lock");
            console.log("Business growth hindered by inability to adapt");
    }
}