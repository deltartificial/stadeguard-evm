use actix_web::web;
use crate::controllers::mint_controller;

pub fn init_routes(cfg: &mut web::ServiceConfig) {
    cfg.route("/mint-ticket", web::get().to(mint_controller::mint_ticket));
}
