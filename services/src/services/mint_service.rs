use alloy::{primitives::Address, providers::ProviderBuilder, sol, primitives::Uint};
use eyre::Result;
use std::str::FromStr;
use crate::config::{RPC_URL, CONTRACT_ADDRESS, COLLECTION_ADDRESS, OWNER_ID};

sol!(
    #[allow(missing_docs)]
    #[sol(rpc)]
    StadeGuardManager,
    "src/abi/StadeGuardManager.abi.json"
);

pub async fn execute_mint() -> Result<String> {
    let provider =
        ProviderBuilder::new().on_anvil_with_wallet_and_config(|anvil| anvil.fork(RPC_URL));

    let contract_address = Address::from_str(CONTRACT_ADDRESS).unwrap();
    let collection_address = Address::from_str(COLLECTION_ADDRESS).unwrap();

    let contract = StadeGuardManager::new(contract_address, provider);

    let owner_id = Uint::<96, 2>::from(OWNER_ID);

    let tx_builder = contract.mintTicket(collection_address, owner_id);

    let tx_hash = tx_builder.send().await?;
    Ok(format!("{:?}", tx_hash))
}
