-include .env

deploy-sepolia:
	 forge script script/DeployFundMe.s.sol:DeployFundMe \
		--rpc-url $(SEPOLIA_RPC) \
		--private-key $(SEPOLIA_PRIVATE_KEY) \
		--broadcast \
		--verify \
		--etherscan-api-key $(ETHERSCAN_API) \
		-vvvv
