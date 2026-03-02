require ["fileinto", "mailbox"];

if header :contains "Received-SPF" ["none", "fail", "softfail", "neutral", "temperror", "permerror"] {
    fileinto :create "Spam";
    stop;
}

if header :contains "Authentication-Results" ["dkim=none", "dkim=fail", "dkim=policy", "dkim=neutral", "dkim=temperror", "dkim=permerror"] {
    fileinto :create "Spam";
    stop;
}