#!/usr/bin/env python3
"""
Message Server - Receives messages from netcat clients and logs them.
Message format: <Team ID>$<Message>
Log format: timestamp, team, message
"""

import socket
import threading
import logging
from datetime import datetime


# Configuration
HOST = '0.0.0.0'  # Listen on all interfaces
PORT = 9999
LOG_FILE = 'messages.log'
BUFFER_SIZE = 4096

# Setup logging
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(levelname)s - %(message)s'
)
logger = logging.getLogger(__name__)


def parse_message(raw_message):
    """
    Parse message in format: <Team ID>$<Message>
    Returns tuple: (team_id, message)
    """
    try:
        parts = raw_message.split('$', 1)
        if len(parts) == 2:
            team_id = parts[0].strip()
            message = parts[1].strip()
            return team_id, message
        else:
            return "UNKNOWN", raw_message.strip()
    except Exception as e:
        logger.error(f"Error parsing message: {e}")
        return "ERROR", raw_message.strip()


def log_message(team_id, message):
    """
    Log message to file with format: timestamp, team, message
    """
    timestamp = datetime.now().strftime("%b %d, %Y %I:%M:%S %p")
    log_entry = f"{timestamp}, {team_id}, {message}\n"

    # Print to terminal
    print(f"[{timestamp}] Team: {team_id} | Message: {message}")

    try:
        with open(LOG_FILE, 'a') as f:
            f.write(log_entry)
        logger.info(f"Logged message from team '{team_id}': {message}")
    except Exception as e:
        logger.error(f"Error writing to log file: {e}")


def handle_client(client_socket, client_address):
    """
    Handle individual client connection
    """
    logger.info(f"New connection from {client_address}")

    try:
        while True:
            # Receive data from client
            data = client_socket.recv(BUFFER_SIZE)

            if not data:
                logger.info(f"Client {client_address} disconnected")
                break

            # Decode and process the message
            raw_message = data.decode('utf-8').strip()
            if raw_message:
                team_id, message = parse_message(raw_message)
                log_message(team_id, message)

                # Send acknowledgment back to client
                ack = f"Message received from team {team_id}\n"
                client_socket.send(ack.encode('utf-8'))

    except Exception as e:
        logger.error(f"Error handling client {client_address}: {e}")
    finally:
        client_socket.close()
        logger.info(f"Connection closed for {client_address}")


def start_server():
    """
    Start the TCP server
    """
    server_socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    server_socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)

    try:
        server_socket.bind((HOST, PORT))
        server_socket.listen(5)
        logger.info(f"Server listening on {HOST}:{PORT}")
        logger.info(f"Logging messages to {LOG_FILE}")
        logger.info("Press Ctrl+C to stop the server")

        while True:
            # Accept new connection
            client_socket, client_address = server_socket.accept()

            # Create a new thread to handle the client
            client_thread = threading.Thread(
                target=handle_client,
                args=(client_socket, client_address),
                daemon=True
            )
            client_thread.start()

    except KeyboardInterrupt:
        logger.info("\nServer shutting down...")
    except Exception as e:
        logger.error(f"Server error: {e}")
    finally:
        server_socket.close()
        logger.info("Server stopped")


if __name__ == "__main__":
    start_server()
