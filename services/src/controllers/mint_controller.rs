use actix_web::{HttpResponse, Responder};
use crate::services::mint_service;

pub async fn mint_ticket() -> impl Responder {
    match mint_service::execute_mint().await {
        Ok(tx_hash) => HttpResponse::Ok().body(format!("Transaction hash: {:?}", tx_hash)),
        Err(e) => HttpResponse::InternalServerError().body(format!("Error: {:?}", e)),
    }
}
