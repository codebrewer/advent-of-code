package AdventOfCode::Day01;

use strict;
use warnings FATAL => 'all';
use Sub::Exporter -setup => {
    exports => [ qw(part_1 part_2) ],
};

sub sort_ascending {
    my ($left, $right, $counts_by_id_ref) = @_;
    $counts_by_id_ref->{$left} <=> $counts_by_id_ref->{$right};
}

sub sort_descending {
    my ($left, $right, $counts_by_id_ref) = @_;
    $counts_by_id_ref->{$right} <=> $counts_by_id_ref->{$left};
}

sub solve {
    my ($input_ref, $sort_sub_ref) = @_;
    my %counts_by_id = ();
    my @ids_in_descending_order = ();

    foreach (@$input_ref) {
        if (exists($counts_by_id{$_})) {
            $counts_by_id{$_} += 1;
        } else {
            $counts_by_id{$_} = 1;
        }
    }

    foreach my $id (sort { $sort_sub_ref->($a, $b, \%counts_by_id) } keys %counts_by_id) {
        push @ids_in_descending_order, $id;
        last if scalar @ids_in_descending_order >= 3;
    }

    die "Expected exactly 3 IDs but got " . @ids_in_descending_order if scalar @ids_in_descending_order != 3;

    $ids_in_descending_order[0] * $ids_in_descending_order[1] * $ids_in_descending_order[2];
}

sub part_1 {
    solve(\@_, \&sort_descending)
}

sub part_2 {
    solve(\@_, \&sort_ascending)
}

1;
