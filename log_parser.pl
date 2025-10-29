#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $random_string = "";
    my @chars = ("a".."z", "A".."Z", "0".."9");
    for (1..10) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Function to count errors in log file
sub count_errors {
    my ($log_file) = @_;
    my $error_count = 0;
    my $warning_count = 0;
    my $critical_count = 0;
    
    open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        if ($line =~ /error/i) {
            $error_count++;
        }
        if ($line =~ /warning/i) {
            $warning_count++;
        }
        if ($line =~ /critical|fatal/i) {
            $critical_count++;
        }
    }
    
    close($fh);
    
    return ($error_count, $warning_count, $critical_count);
}

# Main script
print "Log File Parser\n";
print "==============\n";

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    print "Example: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if the log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist!\n";
    exit 1;
}

# Count errors in the log file
my ($errors, $warnings, $criticals) = count_errors($log_file);

# Generate random filename
my $random_filename = generate_random_filename();

# Create the output script with statistics
open(my $out_fh, '>', $random_filename) or die "Cannot create output file '$random_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";
print $out_fh "# Log Analysis Results\n";
print $out_fh "# Generated from log file: $log_file\n\n";
print $out_fh "my \$log_file = '$log_file';\n";
print $out_fh "my \$error_count = $errors;\n";
print $out_fh "my \$warning_count = $warnings;\n";
print $out_fh "my \$critical_count = $criticals;\n";
print $out_fh "my \$total_issues = " . ($errors + $warnings + $criticals) . ";\n\n";
print $out_fh "print \"Log Analysis Results\\n\";\n";
print $out_fh "print \"==================\\n\";\n";
print $out_fh "print \"Log file: \$log_file\\n\";\n";
print $out_fh "print \"Errors: \$error_count\\n\";\n";
print $out_fh "print \"Warnings: \$warning_count\\n\";\n";
print $out_fh "print \"Critical issues: \$critical_count\\n\";\n";
print $out_fh "print \"Total issues: \$total_issues\\n\";\n";
print $out_fh "\nprint \"\\nDone.\\n\";\n";

close($out_fh);

print "Analysis complete!\n";
print "Statistics saved to: $random_filename\n";
print "Found $errors errors, $warnings warnings, and $criticals critical issues in '$log_file'.\n";
print "\nTo execute the generated script: perl $random_filename\n";