#!/usr/bin/perl -w
#
# (c) Copyright 2026 Terry Burton
# (c) Copyright 2026 Jessica Burton
#
# Regenerate all example images from the wiki documentation
#
# Usage: ./regenerate_images.pl [--dry-run]
#
# This script parses the markdown files in symbologies/ and options/ to extract
# example Data/Options/Encoder blocks and regenerates the corresponding
# PDF and SVG images using make_image.sh
#
# PDF is used directly by LaTeX for PDF documentation.
# SVG is used by GitHub wiki and HTML documentation.
#

use strict;
use File::Basename;
use Cwd qw(abs_path);
use POSIX qw(_exit);

my $dry_run = (@ARGV && $ARGV[0] eq '--dry-run') ? 1 : 0;

my $script_dir = dirname(abs_path($0));
my $wiki_dir = dirname($script_dir);
my $repo_root = dirname($wiki_dir);
my $make_image = "$repo_root/contrib/development/make_image.sh";
my $images_dir = "$wiki_dir/images";

die "Error: $make_image not found or not executable\n" unless -x $make_image;

chdir $repo_root or die "Cannot chdir to $repo_root: $!\n";

die "Error: build/monolithic/barcode.ps not found. Run 'make' first.\n"
    unless -f "build/monolithic/barcode.ps";

# Run a command with stdout redirected to a file, bypassing the shell
sub run_to_file {
    my ($outfile, @cmd) = @_;
    my $pid = fork();
    if (!defined $pid) {
        warn "  ERROR: fork failed: $!\n";
        return 0;
    }
    if ($pid == 0) {
        open(STDOUT, '>', $outfile) or POSIX::_exit(1);
        exec(@cmd) or POSIX::_exit(1);
    }
    waitpid($pid, 0);
    return $? == 0;
}

my @mdfiles = (glob("$wiki_dir/symbologies/*.md"), glob("$wiki_dir/options/*.md"));

for my $mdfile (@mdfiles) {
    my $basename = basename($mdfile);

    # Skip sidebar and reference files
    next if $basename =~ /^_/ || $basename =~ /-Reference\.md$/;

    open my $fh, '<', $mdfile or do {
        warn "Cannot open $mdfile: $!\n";
        next;
    };
    my $md = do { local $/; <$fh> };
    close $fh;

    # Match pattern:
    # ```
    # Data:    ...
    # Options: ...
    # Encoder: ...
    # ```
    # Continuation: backslash at EOL = concat; leading whitespace = space join
    # ... (possibly more code blocks)
    # ![](images/name.svg)  (or .png for backwards compatibility)

    while ($md =~ /
        ^Data:[ ]*((?:(?!^```).)*?)      # Each field within its own code block
        (?=^Options:)
        ^Options:[ ]*((?:(?!^```).)*?)
        (?=^Encoder:)
        ^Encoder:[ ]*(\S+)
        (?:(?!^\#).)*?                    # Not past a heading, for an example without an image
        ^\!\[.*?\]\(images\/([^)]+)\.(?:svg|png)\)
    /msgx) {

        my $data = $1;
        my $options = $2;
        my $encoder = $3;
        my $imgname = $4;

        # Clean up whitespace and join continuation lines
        # Backslash at end of line: concatenate directly
        # Otherwise continuation lines (starting with whitespace): join with space
        for my $str (\$data, \$options) {
            $$str =~ s/\\\n\s*//g;   # Backslash continuation: concat
            $$str =~ s/\n\s+/ /g;    # Whitespace continuation: space join
            $$str =~ s/^\s+|\s+$//g; # Trim
        }
        $encoder =~ s/^\s+|\s+$//g;

        print "Generating: $imgname\n";
        print "  Encoder: $encoder\n";
        print "  Data:    $data\n";
        print "  Options: $options\n";

        if ($dry_run) {
            print "  [dry-run] Would generate $imgname.pdf and $imgname.svg\n\n";
            next;
        }

        my $pdf_file = "$images_dir/$imgname.pdf";
        my $svg_file = "$images_dir/$imgname.svg";

        run_to_file($pdf_file, $make_image, '--scale=1', 'pdf', $encoder, $data, $options)
            or warn "  ERROR: Failed to generate PDF\n";

        run_to_file($svg_file, $make_image, '--scale=1', 'svg', $encoder, $data, $options)
            or warn "  ERROR: Failed to generate SVG\n";

        print "\n";
    }
}

print "Done.\n";
