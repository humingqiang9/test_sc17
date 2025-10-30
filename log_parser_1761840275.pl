#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 日志解析脚本
# 用于统计日志文件中的错误次数

sub count_errors {
    my ($log_file) = @_;
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        # 检查是否包含错误相关的关键词
        if ($line =~ /error|Error|ERROR|exception|Exception|EXCEPTION|critical|Critical|CRITICAL/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    return ($error_count, \@error_lines);
}

sub generate_random_filename {
    my $prefix = shift || "log_analysis";
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    
    for (1..8) {
        $random_string .= $chars[rand @chars];
    }
    
    return "${prefix}_${random_string}.pl";
}

# 主程序
if (@ARGV < 1) {
    print "使用方法: $0 <日志文件路径> [输出目录]\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_dir = $ARGV[1] || '.';

if (!-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

if (!-d $output_dir) {
    print "错误: 输出目录 '$output_dir' 不存在\n";
    exit 1;
}

# 统计错误
my ($error_count, $error_lines) = count_errors($log_file);

# 生成随机文件名
my $random_filename = generate_random_filename("error_analysis");

# 创建输出文件路径
my $output_file = "$output_dir/$random_filename";

# 写入结果到新的Perl文件
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# 日志分析结果\n";
print $out_fh "# 源日志文件: $log_file\n";
print $out_fh "# 分析时间: " . localtime() . "\n\n";

print $out_fh "# 错误统计\n";
print $out_fh "my \$total_errors = $error_count;\n";
print $out_fh "print \"日志文件 '$log_file' 中发现 \$total_errors 个错误/异常条目\\n\";\n\n";

print $out_fh "# 错误详情\n";
print $out_fh "my \@errors = (\n";
foreach my $error_line (@$error_lines) {
    # 转义引号和反斜杠
    $error_line =~ s/\\/\\\\/g;
    $error_line =~ s/"/\\"/g;
    print $out_fh "    \"$error_line\",\n";
}
print $out_fh ");\n\n";

print $out_fh "# 打印错误详情\n";
print $out_fh "if (\$total_errors > 0) {\n";
print $out_fh "    print \"错误详情:\\n\";\n";
print $out_fh "    for my \$i (0 .. \$#errors) {\n";
print $out_fh "        print \"  \" . (\$i + 1) . \". \$errors[\$i]\\n\";\n";
print $out_fh "    }\n";
print $out_fh "} else {\n";
print $out_fh "    print \"未发现错误/异常条目\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "日志分析完成!\n";
print "错误总数: $error_count\n";
print "结果已保存到: $output_file\n";

# 如果提供了示例日志文件，可以运行分析脚本
if ($error_count > 0) {
    print "要查看详细结果，可以运行: perl $output_file\n";
}