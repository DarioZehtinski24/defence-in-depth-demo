# Architecture



## Overview



The system simulates a small web server exposed to a network.  

To protect it, multiple security layers are implemented following the Defence in Depth principle.



## Layers



### 1. Network Layer (Firewall)

UFW is used to restrict incoming traffic. Only necessary ports are allowed:

- 22 (SSH)

- 80 (HTTP)



### 2. Access Control (SSH Hardening)

Root login is disabled and the number of authentication attempts is limited.



### 3. Attack Prevention (Fail2ban)

Fail2ban monitors failed login attempts and bans IP addresses that show suspicious behavior.



### 4. System Layer (File Permissions)

The web directory is protected with strict permissions to prevent unauthorized modifications.



### 5. Monitoring Layer (Logs)

System logs are used to track authentication attempts and detect attacks.



## Key Idea



Even if one layer is bypassed, the other layers continue to protect the system.
