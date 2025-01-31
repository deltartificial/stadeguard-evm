build               :; forge build --names --sizes
buildh              :; forge build --contracts ./contracts
clean               :; forge clean
testq               :; forge test
testd               :; forge test -vvvv
testv               :; forge test -vvvvv
testvg              :; forge test -vvvvv --gas-report
test_inv            :; forge test --match-contract ".*Invariant.*"  -vvvv
test_reg            :; forge test --match-contract ".*Regression.*"  -vvvv
test_sc             :; forge test --match-path "test/Scenarios/*" -vvvv
install_ds          :; forge install ds-test
install_f           :; forge install foundry-rs/forge-std --no-commit
install_op          :; forge install https://github.com/OpenZeppelin/openzeppelin-contracts --no-commit
install_sy          :; forge install vectorized/solady --no-commit
install_sm			:; forge install transmissions11/solmate --no-commit
install_v2p 		:; forge install https://github.com/Uniswap/v2-periphery --no-commit
install_v2c 		:; forge install https://github.com/Uniswap/v2-core --no-commit
install_v3p 		:; forge install https://github.com/Uniswap/v3-periphery --no-commit
install_v3c 		:; forge install https://github.com/Uniswap/v3-core --no-commit
all                 :; forge clean && forge install && forge build && forge test -vvv --gas-report
testc               :; forge clean && forge test
lcov				:; forge coverage --report lcov && lcov --ignore-errors unused --remove lcov.info 'contracts/Mocks/*' 'src/*' 'test/*' 'script/*' 'contracts/mocks/*' 'contracts/Libraries/*' -o lcov_parsed.info && genhtml lcov_parsed.info -o report --branch-coverage && open report/index.html
fmt				    :; forge fmt && forge fmt ./contracts/ && forge fmt ./scripts/
ci					:; forge fmt --check && forge fmt ./contracts/ --check && make all && forge snapshot --fuzz-seed=$(echo $(( $(date +%s) / 3600 ))) --check