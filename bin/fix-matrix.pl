#!/usr/bin/env perl
use warnings;
use strict;

my %dist;
my $n;
my @ids;
while(<>) {
    if (/^(\d+)$/) {
	$n = $1;
    } else {
	s/\R+//;
	last unless /\S/;
	my ($id, @v) = split/\t/;
	$id =~ s/\.((fas)|(fasta)|(fna)|(fsa)|(fa))$//;
	push @ids, $id;
	$dist{$id}->{$id} = 1;
	for my $i (0..$#{ \@v}) {
	    $dist{$id}->{$ids[$i]} = $v[$i];
	    $dist{$ids[$i]}->{$id} = $v[$i];
	}
    }
}

unless ($n == scalar @ids) {
    die "ERROR: there should be $n entries, but there were " . scalar(@ids) . " in total\n";
}

print join("\t", "", @ids), "\n";
for my $i (@ids) {
    print join("\t", $i, map{if ($_ =~ /^[0123456789.]$/) { $_ / 100 } else { $_ } } map{ $dist{$i}->{$_} } @ids), "\n";
}
