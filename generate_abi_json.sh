#!/bin/bash

mkdir -p abi

contracts=("StadeGuardFactory" "StadeGuardManager" "StadeGuardCollection")

for contract in "${contracts[@]}"
do
    forge inspect $contract abi > abi/$contract.abi.json
    echo "Generated ABI for $contract"
done