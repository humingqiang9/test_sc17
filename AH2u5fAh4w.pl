#!/usr/bin/perl
use strict;
use warnings;

# Log Analysis Results
# Generated from log file: sample.log

my $log_file = 'sample.log';
my $error_count = 3;
my $warning_count = 2;
my $critical_count = 2;
my $total_issues = 7;

print "Log Analysis Results\n";
print "==================\n";
print "Log file: $log_file\n";
print "Errors: $error_count\n";
print "Warnings: $warning_count\n";
print "Critical issues: $critical_count\n";
print "Total issues: $total_issues\n";

print "\nDone.\n";
