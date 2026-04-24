// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Script.sol";

import "../src/MockUSDC.sol";
import "../src/AYCombinatorGovernanceToken.sol";
import "../src/InvestorDepositContract.sol";
import "../src/StartupDepositContract.sol";

contract Deploy is Script {
    AYCombinatorGovernanceToken public AYCG;
    InvestorDepositContract public investorDepositContract;
    MockUSDC public mockUSDC;

    address public daoTeam;
    address public InvestorAIAgent;
    address public depositManager;
    address public fundManager;

    function setUp() public {
        daoTeam = 0x90aA07b665b71b409F41953368A4aA913675BEb1;
        InvestorAIAgent = 0x76057A9C5AE5c70e01651cF45D4C7d16A6e53a73;
        depositManager = InvestorAIAgent;
        fundManager = InvestorAIAgent;
    }

    function run() public {
        vm.startBroadcast(vm.envUint("DEPLOYER_PRIVATE_KEY"));

        mockUSDC = new MockUSDC();
        AYCG = new AYCombinatorGovernanceToken();
        investorDepositContract =
            new InvestorDepositContract(daoTeam, depositManager, fundManager, address(mockUSDC), address(AYCG));
        new StartupDepositContract(InvestorAIAgent, address(AYCG));

        AYCG.setMinter(address(investorDepositContract));
        vm.stopBroadcast();
    }
}
