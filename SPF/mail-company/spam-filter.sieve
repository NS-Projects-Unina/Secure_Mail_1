require ["fileinto", "mailbox"];

if header :contains "Received-SPF" ["none", "fail", "softfail", "neutral", "temperror", "permerror"] {
    fileinto :create "Spam";
    stop;
}