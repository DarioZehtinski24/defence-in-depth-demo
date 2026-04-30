# Testing and Attack Simulation



## Overview



To validate the security architecture, several tests and attack simulations were performed.



## Test 1: Service Availability



The web server was tested using:



curl http://192.168.68.110



Result:

The web page was successfully returned.



Conclusion:

The protected service is operational.



---



## Test 2: Firewall Verification



Command used:



sudo ufw status



Result:

Only ports 22 (SSH) and 80 (HTTP) are allowed.



Conclusion:

The attack surface is minimized.



---



## Test 3: Root Login Attempt



Command used:



ssh root@192.168.68.110



Result:

Access denied.



Conclusion:

Root login is successfully disabled.



---



## Test 4: Brute-force Attack Simulation



Multiple failed SSH login attempts were performed.



Observed behavior:

- SSH limits attempts per connection (MaxAuthTries)

- After repeated failures, Fail2ban bans the attacking IP



Final result:



ssh: connect to host ... port 22: Connection refused



Conclusio
