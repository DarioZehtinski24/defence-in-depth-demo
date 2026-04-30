# Defence in Depth Demo (Ubuntu Server)



## Overview



This project demonstrates a practical implementation of the Defence in Depth security principle using a simple Ubuntu Server virtual machine.



The goal is to show how multiple independent security layers work together to protect a system from attacks.



---



## Architecture



The system simulates a small web server exposed to a network.



Security layers implemented:



- Firewall (UFW) - limits exposed ports  

- SSH Hardening - disables root login  

- Brute-force protection - Fail2ban  

- File system permissions - restrict modifications  

- Logging - monitoring and detection  



Detailed architecture: see docs/architecture.md



---



## Attack Simulation



A brute-force SSH attack was simulated.



Steps:

1. Multiple failed login attempts

2. SSH limits attempts (MaxAuthTries)

3. Fail2ban detects repeated failures

4. Attacker IP is banned



Result:



ssh: connect to host ... port 22: Connection refused



Detailed testing: see docs

---

## Project Structure

defence-in-depth-demo/

|

|-- README.md

|-- setup/

|   `-- setup.sh

|-- config/

|   |-- sshd_config_example

|   |-- fail2ban_jail.local

|   `-- ufw_rules.txt

|-- docs/

|   |-- architecture.md

|   `-- testing.md

`-- screenshots/

---

## Setup

git clone <your-repo>
cd defence-in-depth-demo/setup
bash setup.sh

---

## Key Learning Outcome

This project demonstrates that:

Security should not rely on a single mechanism.  
Multiple independent layers provide stronger protection.

---

## Context

This project was developed as part of a university course and extended to demonstrate practical, real-world security concepts.
