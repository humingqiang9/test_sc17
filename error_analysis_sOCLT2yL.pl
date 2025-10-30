#!/usr/bin/perl
use strict;
use warnings;

# 日志分析结果
# 源日志文件: /workspace/sample.log
# 分析时间: Thu Oct 30 16:04:30 2025

# 错误统计
my $total_errors = 4;
print "日志文件 '/workspace/sample.log' 中发现 $total_errors 个错误/异常条目\n";

# 错误详情
my @errors = (
    "2023-05-15 10:05:23 ERROR Database connection failed",
    "2023-05-15 10:08:30 ERROR Exception occurred in data processing",
    "2023-05-15 10:10:20 CRITICAL System failure detected",
    "2023-05-15 10:12:05 ERROR Failed to send notification",
);

# 打印错误详情
if ($total_errors > 0) {
    print "错误详情:\n";
    for my $i (0 .. $#errors) {
        print "  " . ($i + 1) . ". $errors[$i]\n";
    }
} else {
    print "未发现错误/异常条目\n";
}
