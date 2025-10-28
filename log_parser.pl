#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Generate a random filename for the output script
my $random_name = "log_parser_" . int(rand(10000)) . ".pl";

# Create the Perl script that will parse log files and count errors
my $script_content = <<'EOF';
#!/usr/bin/perl
use strict;
use warnings;

# Function to parse log file and count errors
sub parse_log_file {
    my ($log_file) = @_;
    
    # Check if log file exists
    unless (-e $log_file) {
        print "Error: Log file '$log_file' does not exist.\n";
        return;
    }
    
    my $error_count = 0;
    my @error_lines = ();
    
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # Look for common error patterns in the log line
        if ($line =~ /ERROR|error|Error|CRITICAL|critical|Critical|FATAL|fatal|Fatal/) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    # Print results
    print "Log file: $log_file\n";
    print "Total errors found: $error_count\n";
    
    # Optionally print the error lines
    if (@error_lines) {
        print "\nError lines found:\n";
        foreach my $error_line (@error_lines) {
            print "  $error_line\n";
        }
    }
    
    return $error_count;
}

# Main execution
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    print "Example: $0 /path/to/application.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $count = parse_log_file($log_file);

print "\nProcessing complete. Found $count errors in the log file.\n";
EOF

# Write the generated script to the random-named file
open(my $out_fh, '>', $random_name) or die "Could not create file '$random_name': $!";
print $out_fh $script_content;
close($out_fh);

print "Created Perl script: $random_name\n";
print "This script can parse log files and count errors.\n";
print "To use it, run: perl $random_name /path/to/your/logfile.log\n";

# Make the generated script executable
chmod 0755, $random_name;