#!/usr/bin/perl

use strict;
use warnings;
use LWP::UserAgent;
use JSON;
use Digest::MD5 qw(md5_hex);
use Socket;
use Net::Whois::Raw;
use Term::ANSIColor;

# Initialize UserAgent
my $ua = LWP::UserAgent->new;
$ua->timeout(10);
$ua->agent("CyberNinjar/1.0");

# Display Help
sub show_help {
    print color('bold green');
    print "\nCyberNinjar - Multifunctional Cybersecurity Tool\n";
    print color('reset');
    print "Usage: cyberninjar.pl [option]\n";
    print "Options:\n";
    print "  --help             Show this help message\n";
    print "  --menu             Launch interactive menu\n";
    print "  --cc-validate      Validate a credit card number\n";
    print "  --fb-info          Retrieve Facebook account information\n";
    print "  --username-check   Check social media username availability\n";
    print "  --backdoor-scan    Scan website for backdoors\n";
    print "  --http-header      Retrieve HTTP headers from a website\n";
    print "  --vuln-scan        Scan website for vulnerabilities\n";
    print "  --find-admin       Find admin login page of a website\n";
    print "  --gmail-check      Check if a Gmail account exists\n";
    print "  --fb-id            Find Facebook user ID from profile URL\n";
    print "  --dump-fb-ids      Dump all friend IDs from your Facebook account\n";
    print "  --domain-age       Check the age of a domain\n";
    print "  --md5-crack        Crack an MD5 hash using a dictionary\n";
    print "  --ip-info          Retrieve information about an IP address\n";
    print "\n";
}

# Interactive Menu
sub main_menu {
    while (1) {
        print color('bold blue');
        print "\n=== CyberNinjar Main Menu ===\n";
        print color('reset');
        print "1. Credit Card Validator\n";
        print "2. Facebook Account Information\n";
        print "3. Social Media Username Checker\n";
        print "4. Website Backdoor Scanner\n";
        print "5. HTTP Header Information\n";
        print "6. Website Vulnerability Scanner\n";
        print "7. Find Admin Login Page\n";
        print "8. Gmail Account Checker\n";
        print "9. Find Facebook User ID\n";
        print "10. Dump All Facebook Friend IDs\n";
        print "11. Domain Age Checker\n";
        print "12. MD5 Hash Cracker\n";
        print "13. IP Address Information\n";
        print "0. Exit\n";
        print "Select an option: ";
        chomp(my $choice = <STDIN>);
        if    ($choice eq '1')  { cc_validator(); }
        elsif ($choice eq '2')  { fb_info(); }
        elsif ($choice eq '3')  { username_checker(); }
        elsif ($choice eq '4')  { backdoor_scanner(); }
        elsif ($choice eq '5')  { http_header_info(); }
        elsif ($choice eq '6')  { vuln_scanner(); }
        elsif ($choice eq '7')  { find_admin_page(); }
        elsif ($choice eq '8')  { gmail_checker(); }
        elsif ($choice eq '9')  { find_fb_id(); }
        elsif ($choice eq '10') { dump_fb_ids(); }
        elsif ($choice eq '11') { domain_age_checker(); }
        elsif ($choice eq '12') { md5_cracker(); }
        elsif ($choice eq '13') { ip_info(); }
        elsif ($choice eq '0')  { exit; }
        else { print "Invalid option. Please try again.\n"; }
    }
}

# 1. Credit Card Validator
sub cc_validator {
    print "Enter Credit Card Number: ";
    chomp(my $cc = <STDIN>);
    if ($cc =~ /^\d{13,19}$/) {
        my @digits = split //, $cc;
        my $sum = 0;
        my $alt = 0;
        for (my $i = $#digits; $i >= 0; $i--) {
            my $num = $digits[$i];
            if ($alt) {
                $num *= 2;
                $num -= 9 if $num > 9;
            }
            $sum += $num;
            $alt = !$alt;
        }
        if ($sum % 10 == 0) {
            print "Valid credit card number (Luhn check passed).\n";
        } else {
            print "Invalid credit card number (Luhn check failed).\n";
        }
    } else {
        print "Invalid format. Enter 13 to 19 digit number.\n";
    }
}

# 2. Facebook Account Information
sub fb_info {
    print "Enter Facebook Profile URL: ";
    chomp(my $url = <STDIN>);
    if ($url =~ m{facebook\.com/([A-Za-z0-9\.]+)}) {
        my $username = $1;
        my $api_url = "https://graph.facebook.com/$username";
        my $response = $ua->get($api_url);
        if ($response->is_success) {
            my $data = decode_json($response->decoded_content);
            foreach my $key (keys %$data) {
                print "$key: $data->{$key}\n";
            }
        } else {
            print "Failed to retrieve information. Ensure the profile is public.\n";
        }
    } else {
        print "Invalid Facebook URL.\n";
    }
}

# 3. Social Media Username Checker
sub username_checker {
    print "Enter Username to Check: ";
    chomp(my $username = <STDIN>);
    my @platforms = (
        "https://www.facebook.com/$username",
        "https://www.twitter.com/$username",
        "https://www.instagram.com/$username",
        "https://www.youtube.com/$username",
        "https://www.linkedin.com/in/$username"
    );
    foreach my $url (@platforms) {
        my $res = $ua->get($url);
        if ($res->is_success) {
            print "$url => Exists\n";
        } else {
            print "$url => Not Found\n";
        }
    }
}

# 4. Website Backdoor Scanner
sub backdoor_scanner {
    print "Enter Website URL (e.g., https://example.com): ";
    chomp(my $url = <STDIN>);
    my @paths = qw(
        shell.php cmd.php upload.php admin.php
        backdoor.php c99.php r57.php
    );
    foreach my $path (@paths) {
        my $full_url = "$url/$path";
        my $res = $ua->get($full_url);
        if ($res->is_success) {
            print "Potential backdoor found: $full_url\n";
        }
    }
}

# 5. HTTP Header Information
sub http_header_info {
    print "Enter Website URL: ";
    chomp(my $url = <STDIN>);
    my $res = $ua->head($url);
    if ($res->is_success) {
        foreach my $header ($res->headers->header_field_names) {
            print "$header: " . $res->header($header) . "\n";
        }
    } else {
        print "Failed to retrieve headers.\n";
    }
}

# 6. Website Vulnerability Scanner
sub vuln_scanner {
    print "Enter Website URL: ";
    chomp(my $url = <STDIN>);
    my @paths = qw(
        test.php?param=
        index.php?id=
        page.php?name=
    );
    my @payloads = ("' OR '1'='1", "<script>alert(1)</script>");
    foreach my $path (@paths) {
        foreach my $payload (@payloads) {
            my $test_url = "$url/$path$payload";
            my $res = $ua->get($test_url);
            if ($res->is_success && $res->decoded_content =~ /$payload/) {
                print "Potential vulnerability at: $test_url\n";
            }
        }
    }
}

# 7. Find Admin Login Page
sub find_admin_page {
    print "Enter Website URL (e.g., https://example.com): ";
    chomp(my $url = <STDIN>);
    my @paths = qw(
        admin admin/login adminpanel administrator
        login admin1 admin2
    );
    foreach my $path (@paths) {
        my $full_url = "$url/$path";
        my $res = $ua->get($full_url);
        if ($res->is_success) {
            print "Admin page found: $full_url\n";
        }
    }
}

# 8. Gmail Account Checker
# sub gmail_checker {
#    print "Enter Gmail Address: ";
#    chomp(my $email = <STDIN>);
#    if ($email =~ /^[a-zA-Z0-9_.+-]+@gmail\.com$/) {
#        print "Due to privacy policies, verifying Gmail account existence is not permitted.\n";
#    } else {
#        print "Invalid Gmail address format.\n";
#    }
#}

# 9. Find Facebook User ID
sub find_fb_id {
    print "Enter Facebook Profile URL: ";
    chomp(my $url = <STDIN>);
    if ($url =~ m{facebook\.com/([A-Za-z0-9\.]+)}) {
        my $username = $1;
        my $api_url = "https://graph.facebook.com/$username";
        my $response = $ua->get($api_url);
        if ($response->is_success) {
            my $data = decode_json($response->decoded_content);
            if (exists $data->{id}) {
                print "Facebook User ID: $data->{id}\n";
            } else {
                print "User ID not found.\n";
            }
        } else {
            print "Failed to retrieve User ID.\n";
        }
    } else {
        print "Invalid Facebook URL.\n";
    }
}

# 10. Dump All Facebook Friend IDs
sub dump_fb_ids {
    print "Enter Access Token: ";
    chomp(my $token = <STDIN>);
    my $api_url = "https://graph.facebook.com/me/friends?access_token=$token";
    my $response = $ua->get($api_url);

    if ($response->is_success) {
        my $data = decode_json($response->decoded_content);

        if (exists $data->{data} && @{$data->{data}}) {
            foreach my $friend (@{$data->{data}}) {
                my $id = $friend->{id} // 'Unknown';
                my $name = $friend->{name} // 'Unnamed';
                print "ID: $id - Name: $name\n";
            }
        } else {
            print "No friends found or token is invalid/expired.\n";
        }
    } else {
        print "Error accessing Facebook Graph API: " . $response->status_line . "\n";
    }
}

# 11. Domain Age Checker
sub domain_age_checker {
    print "Enter domain (example.com): ";
    chomp(my $domain = <STDIN>);
    my $whois = whois($domain);
    if ($whois =~ /Creation Date:\s*(.*)/i) {
        print "Domain creation date: $1\n";
    } elsif ($whois =~ /Created On:\s*(.*)/i) {
        print "Domain creation date: $1\n";
    } else {
        print "Could not determine domain age.\n";
    }
}

# 12. MD5 Hash Cracker
sub md5_cracker {
    print "Enter MD5 hash: ";
    chomp(my $hash = <STDIN>);
    print "Enter dictionary file path: ";
    chomp(my $file = <STDIN>);
    if (-e $file) {
        open(my $fh, '<', $file) or die "Cannot open file: $!";
        while (my $word = <$fh>) {
            chomp($word);
            if (md5_hex($word) eq $hash) {
                print "Hash cracked! Plaintext: $word\n";
                close($fh);
                return;
            }
        }
        close($fh);
        print "Hash not found in dictionary.\n";
    } else {
        print "Dictionary file not found.\n";
    }
}

# 13. IP Address Checker
sub ip_info {
    print "Enter IP address: ";
    chomp(my $ip = <STDIN>);
    my $url = "http://ip-api.com/json/$ip";
    my $response = $ua->get($url);
    if ($response->is_success) {
        my $data = decode_json($response->decoded_content);
        foreach my $key (keys %$data) {
            print "$key: $data->{$key}\n";
        }
    } else {
        print "Failed to retrieve IP information.\n";
    }
}

# ==== CLI Arguments Handling ====

if (@ARGV) {
    my $arg = $ARGV[0];
    if    ($arg eq '--help')            { show_help(); }
    elsif ($arg eq '--menu')            { main_menu(); }
    elsif ($arg eq '--cc-validate')     { cc_validator(); }
    elsif ($arg eq '--fb-info')         { fb_info(); }
    elsif ($arg eq '--username-check')  { username_checker(); }
    elsif ($arg eq '--backdoor-scan')   { backdoor_scanner(); }
    elsif ($arg eq '--http-header')     { http_header_info(); }
    elsif ($arg eq '--vuln-scan')       { vuln_scanner(); }
    elsif ($arg eq '--find-admin')      { find_admin_page(); }
    elsif ($arg eq '--gmail-check')     { gmail_checker(); }
    elsif ($arg eq '--fb-id')           { find_fb_id(); }
    elsif ($arg eq '--dump-fb-ids')     { dump_fb_ids(); }
    elsif ($arg eq '--domain-age')      { domain_age_checker(); }
    elsif ($arg eq '--md5-crack')       { md5_cracker(); }
    elsif ($arg eq '--ip-info')         { ip_info(); }
    else {
        print "Unknown argument. Use --help for usage.\n";
    }
} else {
    show_help();
}
