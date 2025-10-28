#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 创建一个随机命名的.pl文件来保存脚本
sub generate_random_name {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 生成随机文件名
my $random_filename = generate_random_name();

# 创建完整的脚本内容
my $script_content = <<'EOF';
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
EOF

# 将脚本内容写入随机命名的文件
open(my $out_fh, '>', $random_filename) or die "无法创建文件 '$random_filename': $!";
print $out_fh $script_content;
close($out_fh);

# 添加执行权限
chmod 0755, $random_filename;

print "Perl日志解析脚本已创建并保存到: $random_filename\n";
print "脚本功能:\n";
print "- 解析日志文件中的错误信息\n";
print "- 统计包含 'error', 'exception', 'critical', 'fatal', 'warning' 等关键词的行数\n";
print "- 显示错误详情\n";
print "\n使用方法:\n";
print "perl $random_filename <your_log_file.log>\n";

# 同时创建一个示例日志文件用于测试
my $sample_log = "sample.log";
open(my $log_fh, '>', $sample_log) or die "无法创建示例日志文件: $!";
print $log_fh "2023-01-01 10:00:00 INFO Application started\n";
print $log_fh "2023-01-01 10:01:00 ERROR Database connection failed\n";
print $log_fh "2023-01-01 10:02:00 WARNING Memory usage high\n";
print $log_fh "2023-01-01 10:03:00 INFO User login successful\n";
print $log_fh "2023-01-01 10:04:00 CRITICAL Server timeout\n";
print $log_fh "2023-01-01 10:05:00 ERROR File not found\n";
close($log_fh);

print "\n已创建示例日志文件: $sample_log\n";
print "您可以使用以下命令测试脚本:\n";
print "perl $random_filename $sample_log\n";