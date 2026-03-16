# Brute Force Attack Log Analysis

## 📌 Project Overview

This project analyzes authentication logs to detect potential **brute-force login attacks** on a Linux system.

Security teams often monitor login logs to identify suspicious behavior such as repeated failed login attempts from the same IP address.

This script parses the system authentication log and provides useful insights including:

* Total number of failed login attempts
* Top attacking IP addresses
* Number of attempts per IP address

The analysis is performed on the system log file:

```
/var/log/auth.log
```

---

## 🎯 Problem Statement

**Real World Scenario**

A security team suspects that attackers are attempting to gain unauthorized access to a server using **brute-force login attacks**.

Your task is to analyze authentication logs and extract the following information:

* Failed login attempts
* Top attacking IP addresses
* Number of attempts per IP address

---

## ⚙️ Technologies Used

* **Linux**
* **Bash Scripting**
* **grep**
* **awk**
* **sort**
* **uniq**
* **wc**

---

## 📂 Log File Used

```
/var/log/auth.log
```

This file contains authentication-related events such as:

* SSH login attempts
* Failed login attempts
* User authentication logs

---

## 🧠 Script Logic

The script performs the following steps:

1. Checks whether the log file exists.
2. Counts the total number of failed login attempts.
3. Extracts IP addresses associated with failed login attempts.
4. Identifies the most frequent attacking IP addresses.
5. Displays the number of attempts per IP address.

---

## 📜 Bash Script

```bash
#!/bin/bash 

LOG_FILE="/var/log/auth.log"

echo "--- Brute Force Attack Analysis ---"

if [[ ! -f $LOG_FILE ]]; then
    echo "Log file not found"
    exit 1
fi

echo "Total Failed Login Attempts:"
grep "Failed password" $LOG_FILE | wc -l

echo "Top Attacking IP Addresses:"
grep "Failed password" $LOG_FILE | awk '{print $(NF)}' | sort | uniq -c | sort -nr | head

echo "Attempts Per IP:"
grep "Failed password" $LOG_FILE | awk '{print $(NF)}' | sort | uniq -c | sort -nr

echo "Analysis Completed."
```

---

## ▶️ How to Run the Script

1. Clone the repository or download the script.

2. Give execute permission to the script:

```
chmod +x brute_force_analysis.sh
```

3. Run the script:

```
sudo ./brute_force_analysis.sh
```

> **Note:** Root privileges may be required to access `/var/log/auth.log`.

---

## 📊 Example Output

```
--- Brute Force Attack Analysis ---

Total Failed Login Attempts:
128

Top Attacking IP Addresses:
45 192.168.1.20
30 10.0.0.15
18 203.0.113.5

Attempts Per IP:
45 192.168.1.20
30 10.0.0.15
18 203.0.113.5
12 198.51.100.3
8 172.16.0.9

Analysis Completed.
```

---

## 🔍 Commands Explained

### grep

Searches for lines containing `"Failed password"` which indicate failed login attempts.

### wc -l

Counts the number of matching lines to determine total failed attempts.

### awk

Extracts the last field from the log line, which usually contains the IP address.

### sort

Sorts the extracted IP addresses.

### uniq -c

Counts occurrences of each unique IP address.

### sort -nr

Sorts results numerically in descending order.

### head

Displays the top attacking IP addresses.

---

## 🛡️ Security Importance

Analyzing authentication logs helps in:

* Detecting brute-force attacks
* Identifying malicious IP addresses
* Strengthening server security
* Preventing unauthorized access

Security teams often use such scripts for **quick incident investigation and monitoring**.

---

## 🚀 Possible Improvements

Future enhancements could include:

* Automatically blocking malicious IPs using `iptables`
* Sending alerts to administrators
* Exporting reports for further analysis
* Real-time monitoring using log watchers

---

## 📜 License

This project is open-source and available for learning and security practice.
