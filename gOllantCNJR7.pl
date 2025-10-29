#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to match email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b/;

# Sample text to search for emails (you can replace this with reading from a file or input)
my $text = 'Contact us at support@example.com or sales@company.org. You can also reach john.doe+newsletter@gmail.com for more information.';

# Find all email addresses in the text
my @emails = $text =~ /($email_regex)/g;

print "Found " . scalar(@emails) . " email addresses:\n";
foreach my $email (@emails) {
    print "- $email\n";
}

# Alternative: Read from STDIN
print "\nEnter text to search for emails (press Ctrl+D when done):\n";
my $input_text = do { local $/; <STDIN> };

if ($input_text) {
    my @input_emails = $input_text =~ /($email_regex)/g;
    if (@input_emails) {
        print "Emails found in input text:\n";
        foreach my $email (@input_emails) {
            print "- $email\n";
        }
    } else {
        print "No emails found in the input text.\n";
    }
}