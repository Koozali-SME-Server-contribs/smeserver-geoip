#!/usr/bin/perl

use GeoIP2::Database::Reader;
use Data::Dumper;

if ( $ARGV[0] eq '-h' || $ARGV[0] eq '-help' || $ARGV[0] eq '' ) {
    help();
    exit;
}

my $reader = GeoIP2::Database::Reader->new(
    file    => '/usr/share/GeoIP/GeoLite2-ASN.mmdb',
    locales => [ 'en', 'de', ]
);

my $asn = $reader->asn( ip => $ARGV[0] );

#print Dumper ($asn);
#  'ip_address' => '1.2.3.4',
#  'autonomous_system_number' => 3352,
#  'autonomous_system_organization' => 'Telefonica De Espana S.a.u.'

my $system_org = $asn->autonomous_system_organization();
my $system_no = $asn->autonomous_system_number();

print "ASN: ", $system_org, "\n";
print "No: ", $system_no, "\n";

sub help {
    print "Usage: ./geoasn.pl 1.2.3.4\n";
}

