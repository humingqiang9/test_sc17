#!/usr/bin/perl
use strict;
use warnings;

# Crear un array de ejemplo
my @array = ('manzana', 'banana', 'cereza', 'dátil', 'frambuesa');

print "Array original: @array\n";

# Manipular el array: añadir un elemento
push @array, 'uva';

print "Array después de añadir 'uva': @array\n";

# Manipular el array: ordenar alfabéticamente
@array = sort @array;

print "Array ordenado: @array\n";

# Manipular el array: eliminar el primer elemento
my $primer_elemento = shift @array;

print "Primer elemento eliminado: $primer_elemento\n";
print "Array después de eliminar el primer elemento: @array\n";

# Generar un nombre de archivo aleatorio
my $nombre_aleatorio = generar_nombre_aleatorio();

# Guardar el array manipulado en el archivo
open my $fh, '>', $nombre_aleatorio or die "No se puede abrir el archivo '$nombre_aleatorio' para escritura: $!";
print $fh "Array manipulado:\n";
foreach my $elemento (@array) {
    print $fh "$elemento\n";
}
close $fh;

print "El array manipulado se ha guardado en '$nombre_aleatorio'\n";

sub generar_nombre_aleatorio {
    my @caracteres = ('a'..'z', 'A'..'Z', '0'..'9');
    my $longitud = 16;  # Longitud del nombre del archivo
    my $nombre = '';

    for (1..$longitud) {
        $nombre .= $caracteres[rand @caracteres];
    }

    return $nombre . '.txt';
}