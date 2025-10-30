#!/usr/bin/perl
use strict;
use warnings;

# Регулярное выражение для поиска email-адресов
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Пример текста для поиска
my $text = "Контактные данные: john.doe\@example.com, admin\@test.org, и неверный email: not-an-email";

# Поиск всех email-адресов в тексте
my @emails = $text =~ /$email_regex/g;

print "Найденные email-адреса:\n";
foreach my $email (@emails) {
    print "$email\n";
}

# Также можно использовать для обработки ввода из файла или STDIN
print "\nДля поиска в другом тексте используйте регулярное выражение:\n";
print "$email_regex\n";