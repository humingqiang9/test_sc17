#!/usr/bin/perl
use strict;
use warnings;
use File::Temp qw(tempfile);

# Sample text to count words in
my $text = "Perl is a powerful programming language. Perl is widely used for text processing and system administration. Many developers love Perl for its flexibility and expressiveness.";

# Create a hash to store word counts
my %word_count;

# Convert text to lowercase and split into words
$text = lc($text);
my @words = split(/\s+/, $text);

# Count each word
foreach my $word (@words) {
    # Remove punctuation from the word
    $word =~ s/[^\w]//g;
    
    # Skip empty strings
    next if $word eq '';
    
    # Increment the count for this word
    $word_count{$word}++;
}

# Create a temporary file with a random name
my ($fh, $filename) = tempfile(DIR => '/workspace', SUFFIX => '.txt', UNLINK => 0);
print "Saving word counts to: $filename\n";

# Write the word counts to the file
foreach my $word (sort keys %word_count) {
    print $fh "$word: $word_count{$word}\n";
}

close($fh);

print "Word count completed and saved to $filename\n";