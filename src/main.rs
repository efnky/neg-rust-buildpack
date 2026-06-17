use tiny_http::{Response, Server};

fn main() {
    let port = std::env::var("PORT").unwrap_or_else(|_| "8080".to_string());
    let addr = format!("0.0.0.0:{port}");
    let server = Server::http(&addr).expect("failed to bind");
    println!("listening on {addr}");

    for request in server.incoming_requests() {
        let response = Response::from_string("Hello, world!\n");
        let _ = request.respond(response);
    }
}
