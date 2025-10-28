#!/usr/bin/perl
use strict;
use warnings;

# 日志解析脚本 - 统计错误次数
sub count_errors {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在!\n";
        return;
    }
    
    # 打开日志文件
    open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    # 逐行读取文件
    while (my $line = <$fh>) {
        chomp $line;
        
        # 查找包含错误关键字的行（不区分大小写）
        if ($line =~ /error|exception|critical|fatal|warning/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    # 输出结果
    print "日志文件: $log_file\n";
    print "发现错误数量: $error_count\n";
    
    # 如果有错误，可以选择显示错误行
    if (@error_lines) {
        print "\n错误详情:\n";
        foreach my $error_line (@error_lines) {
            print "$error_line\n";
        }
    } else {
        print "未发现错误。\n";
    }
}

# 主程序
if (@ARGV < 1) {
    print "用法: $0 <log_file_path>\n";
    print "示例: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
count_errors($log_file);
