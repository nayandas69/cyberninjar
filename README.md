# CyberNinjar

**CyberNinjar** is a multi-purpose cyber reconnaissance and utility toolkit written in **Perl** and **Bash Shell**. It aims to provide various modules such as credit card validators, social media tools, IP analysis, Facebook ID tools, domain scanners, MD5 hash crackers, and more — all accessible via a simple CLI.

## Features (Planned)

- [x] Credit Card Validator (simple Luhn check)
- [x] Facebook Friend ID Dumper (via Access Token)
- [x] Social Media Username Checker
- [x] Website Backdoor Scanner
- [x] HTTP Header Fetcher
- [x] Website Vulnerability Scanner
- [x] Admin Login Finder
- [x] Gmail Existence Checker (limited placeholder)
- [x] Facebook ID Finder
- [x] Domain Age Checker
- [x] MD5 Hash Cracker
- [x] IP Address Info Lookup

> [!TIP]  
> To run any of the tools above after installation, simply type `cyberninjar` in the terminal and follow the prompts.

## 🚧 Current Project Status

> [!IMPORTANT]  
> **This project is not yet fully complete or functional.** Several features/nope all are still in early prototype or placeholder stages, and not all are guaranteed to work correctly yet.

> [!WARNING]  
> Use of Facebook APIs or scraping techniques may violate Facebook's terms of service. Always use your own access tokens and never misuse data or breach privacy policies.

> \[!NOTE]
> Don't blame me before it crashes. This is a **work in progress** and not a production-ready tool.

## Installation

Run the following commands in your Linux terminal:

```bash
git clone https://github.com/nayandas69/cyberninjar.git
cd cyberninjar
chmod +x install.sh cyberninjar.pl
sudo ./install.sh
````

> \[!IMPORTANT]
> You **must run the installer as root (with `sudo`)** because it installs system-wide dependencies and places the tool in `/usr/bin`.


## Usage

After installation, run the tool using:

```bash
cyberninjar        # or: ./cyberninjar.pl
```

You can also invoke specific tools directly with flags:

```bash
./cyberninjar.pl --help                      # Show help and usage info
./cyberninjar.pl --menu                      # Launch interactive menu
./cyberninjar.pl --cc-validate <card_number> # Validate a credit card using Luhn algorithm
./cyberninjar.pl --fb-friends <access_token> # Dump Facebook friend IDs using an access token
./cyberninjar.pl --username-check <name>     # Check if a username is taken on major platforms
./cyberninjar.pl --backdoor-scan <url>       # Scan a website for potential backdoors
./cyberninjar.pl --headers <url>             # Fetch HTTP headers of a website
./cyberninjar.pl --vuln-scan <domain>        # Run a basic vulnerability scan
./cyberninjar.pl --admin-finder <url>        # Try to find admin login pages
./cyberninjar.pl --gmail-check <email>       # Check if a Gmail account exists (limited)
./cyberninjar.pl --fb-id <profile_url>       # Get Facebook ID from a profile URL
./cyberninjar.pl --domain-age <domain>       # Check the age of a domain
./cyberninjar.pl --md5-crack <hash>          # Crack an MD5 hash using a wordlist
./cyberninjar.pl --ip-info <ip_address>      # Lookup geolocation and details for an IP
```

> Run `./cyberninjar.pl --help` to see this list anytime.

## Uninstallation

Run the installer again and choose **Uninstall** from the menu:

```bash
sudo ./install.sh
```

## Known Issues

* Facebook tools depend on valid and active access tokens, which may expire quickly.
* Domain and email checkers are based on placeholder methods for now.
* Vulnerability scanners use basic shell utilities (e.g., `nmap`, `curl`) and are not exhaustive.
* Functionality may be limited or broken due to incomplete implementation.
* All tools are in **early prototype** stages and may not work as expected.

## ✅ To Do

* [ ] Improve API integration for more accurate results
* [ ] Add logging for each tool output
* [ ] Refactor `cyberninjar.pl` into modular Perl files for maintainability
* [ ] Add proper error messages and validation for all user inputs
* [ ] Finalize feature testing on real-world targets (legally permitted)
* [ ] Release a more stable version with all features fully functional

## Legal Disclaimer

This tool is created for **educational and ethical penetration testing** purposes only. Do **not** use it to target any system or data without **explicit permission**.

> \[!WARNING]
> The developer is **not responsible** for any misuse of this tool. Use responsibly.

## 📌 Final Note

> \[!TIP]
> The full, functional version of `CyberNinjar` will be published only **after all features are implemented and tested**.

Until then, consider this repository an **early-stage proof of concept** and **not ready for production use**.

## Contributing
If you would like to contribute to this project, please fork the repository and submit a pull request. Contributions are welcome!

## Contact
For any questions, suggestions, or contributions, please reach out to me on GitHub or via email.

**Author:** [nayandas69](https://github.com/nayandas69)    
**Email:** [nayanchandradas@hotmail.com](mailto:nayanchandradas@hotmail.com)    

## License
This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.