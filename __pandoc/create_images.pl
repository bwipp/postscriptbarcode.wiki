#!/usr/bin/perl -Tw

use strict;
use URI::Escape;
use LWP::Simple;
use File::Basename;

use constant endpoint => 'http://localhost/imagegen';

my $outdir = dirname(__FILE__).'/images';

my $if = $ARGV[0];

open my $fh, '<', $if or die "Error opening input file";
my $md = do { local $/; <$fh> };
close $fh;


# ```
# Data:    593221132401234567
# Options: custinfoenc=numeric
# Encoder: auspost
# ```
#
# ![](images/auspost-2.png)

print "Processing $if\n";

#while ($md =~ /
#  ^Data:\s+(\S.*?)
#  ^Options:\s+(\S.*?)
#  ^Encoder:\s+(\S.*?)
#  ^.*?
#  ^!\[.*?\]\(images\/(.*?).png\)$
#/msgx) {

while ($md =~ /
  ^Data:(.*?)
  ^Options:(.*?)
  ^Encoder:(.*?)
  ^.*?
  ^!\[.*?\]\(images\/(.*?).png\)$
/msgx) {

  my $dat = $1; chomp $dat;
  my $opt = $2; chomp $opt;
  my $enc = $3; chomp $enc;
  my $img = $4; chomp $img;

  $dat =~ s/^\s+//;
  $opt =~ s/^\s+//;
  $enc =~ s/^\s+//;

  next if $enc eq 'swissqrcode' ||
          $enc eq 'dotcode' ||
          $enc eq 'auspost' ||
          $enc eq 'japanpost' ||
          $enc eq 'kix' ||
          $enc eq 'onecode' ||
          $enc eq 'planet' ||
          $enc eq 'postnet' ||
          $enc eq 'royalmail' ||
          $enc eq 'daft' ||
          $enc eq 'posicode' ||
          $enc eq 'pharmacode' ||
          $enc eq 'pharmacode2';

  my $uri = endpoint . "?encoder=".uri_escape($enc)."&data=".uri_escape($dat)."&options=".uri_escape($opt)."&scale_x=1&scale_y=1";

  my $of = "$outdir/$img.eps";
  print "Writing $of\n";
  my $contents = get($uri."&action=eps");
  open $fh, '>', $of or die "Error opening EPS output file";
  print $fh $contents;
  close $fh;

  $of = "$outdir/$img.png";
  print "Writing $of\n";
  $contents = get($uri."&action=png");
  open $fh, '>', $of or die "Error opening PNG output file";
  print $fh $contents;
  close $fh;

}
