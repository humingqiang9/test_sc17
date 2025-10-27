#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to match email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Sample text with email addresses
my $text = q{Contact us at support@example.com or sales@company.org for more information. You can also reach john.doe+newsletter@gmail.com for newsletter subscriptions.};

# Find all email addresses in the text
my @emails = $text =~ /($email_regex)/g;

print "Found email addresses:\n";
foreach my $email (@emails) {
    print "$email\n";
}

# Alternative: Read from a file and find emails
# Uncomment the following lines to process a file
=begin comment
if (@ARGV) {
    my $filename = $ARGV[0];
    open(my $fh, '<', $filename) or die "Could not open file '$filename': $!";
    my $content = do { local $/; <$fh> };
    close($fh);
    
    my @file_emails = $content =~ /($email_regex)/g;
    print "Emails found in file:\n";
    foreach my $email (@file_emails) {
        print "$email\n";
    }
}
=end comment