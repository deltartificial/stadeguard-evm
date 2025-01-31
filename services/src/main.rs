use actix_web::{App, HttpServer};
use crate::routes::mint_route;
use crate::config::{IP, PORT};

mod controllers;
mod routes;
mod services;
mod config;

#[actix_web::main]
async fn main() -> std::io::Result<()> {
    println!("🦀 Server is running on http://{}:{}", IP, PORT);
    HttpServer::new(|| {
        App::new()
            .configure(mint_route::init_routes)
    })
    .bind((IP, PORT))?
    .run()
    .await
}
