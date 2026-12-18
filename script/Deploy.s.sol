// SPDX-License-Identifier: MIT
pragma solidity 0.8.25;

import "forge-std/Script.sol";
import "../contracts/SAFUPool.sol";

/**
 * SAFUPool deploy script.
 *
 * Note: the pool stakes ETH through Lido and Curve at their Ethereum mainnet addresses,
 * so a real deployment needs Ethereum mainnet or a mainnet fork.
 *
 * Required env vars:
 *   DEPLOY_ORACLE    oracle address that signs claims
 *   DEPLOY_COSIGNER  second key for 2-of-2 overrides (must differ from the owner)
 *   DEPLOY_MAX_POOL  pool ETH cap in wei
 *   DEPLOY_TREASURY  treasury address
 *   DEPLOYER_PK      deployer key (becomes owner)
 *
 * Dry run:
 *   forge script script/Deploy.s.sol --rpc-url $RPC_URL -vvvv
 */
contract DeployScript is Script {
    function run() external {
        address oracle_    = vm.envAddress("DEPLOY_ORACLE");
        address coSigner_  = vm.envAddress("DEPLOY_COSIGNER");
        uint256 maxPool_   = vm.envUint("DEPLOY_MAX_POOL");
        address treasury_  = vm.envAddress("DEPLOY_TREASURY");
        uint256 deployerPk = vm.envUint("DEPLOYER_PK");
        address deployer   = vm.addr(deployerPk);

        require(oracle_   != address(0), "DEPLOY_ORACLE not set");
        require(coSigner_ != address(0), "DEPLOY_COSIGNER not set");
        require(coSigner_ != deployer,   "coSigner must differ from owner");
        require(maxPool_  > 0,           "DEPLOY_MAX_POOL not set");
        require(treasury_ != address(0), "DEPLOY_TREASURY not set");

        vm.startBroadcast(deployerPk);
        SAFUPool pool = new SAFUPool(oracle_, coSigner_, maxPool_, treasury_);
        vm.stopBroadcast();

        console.log("SAFUPool deployed:", address(pool));
    }
}
