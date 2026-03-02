require ["fileinto", "mailbox"];

if header :contains "Authentication-Results" "dmarc=fail" {

    if header :contains "Authentication-Results" "p=reject" {
        discard;
        stop;
    }

    if header :contains "Authentication-Results" "p=quarantine" {
        fileinto :create "Spam";
        stop;
    }
}