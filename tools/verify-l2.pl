#!/usr/bin/perl
# verify-l2.pl — the L2 safety net.
# Reads a minified/pretty L2 page and mechanically checks the invariants a human
# cannot eyeball on a 9,000-character line. This is what makes L2 edits safe:
# the script reads the diff you can't.
#
# Usage:
#   perl tools/verify-l2.pl baseline                 # (re)generate the frozen prompt baseline from the 8 pristine files
#   perl tools/verify-l2.pl <file.html>              # verify one edited file against the baseline + structural rules
#   perl tools/verify-l2.pl all                      # verify all 8 L2 files
#
# Exit code: 0 = all checks pass, 1 = at least one FAIL. Warnings never fail the run.

use strict;
use warnings;
use Digest::SHA qw(sha256_hex);

my $ROOT = do { my $d = $0; $d =~ s{[/\\]tools[/\\]verify-l2\.pl$}{}; $d eq $0 ? '.' : $d };
my $BASELINE = "$ROOT/tools/l2-prompt-baseline.txt";

my @L2 = qw(
  t1-l2-weekly-preview-builder.html
  t2-l2-difficult-conversation-rehearsal-room.html
  t3-l2-self-talk-transcriber.html
  t4-l2-love-evening-designer.html
  t5-l2-values-collision-detector.html
  t6-l2-green-minutes-map.html
  t7-l2-book-to-practice-extractor.html
  t8-l2-opportunity-radar.html
);

sub slurp { local $/; open my $fh, '<:raw', $_[0] or die "cannot read $_[0]: $!"; <$fh> }

# Extract every id'd <pre> block that is product (Instructions / framing), keyed by id.
# Product blocks must stay byte-identical (rule 5). Editable "example-*" blocks are excluded
# so a light-cut example never trips the byte-identity gate.
# Works across both families: t1-t6 use prompt-vi/en; t7/t8 use inst-vi/en + frame-vi/en.
# On minified files </pre><pre id="..."> sit on one line; a non-greedy /s regex cuts cleanly.
sub prompt_blocks {
  my $html = shift;
  my %blocks;
  while ($html =~ /<pre\b[^>]*\bid="([^"]+)"[^>]*>(.*?)<\/pre>/sg) {
    my ($id, $body) = ($1, $2);
    next if $id =~ /^example-/;   # examples are editable; do not lock
    $blocks{$id} = $body;
  }
  return %blocks;
}

sub make_baseline {
  open my $out, '>:raw', $BASELINE or die "cannot write $BASELINE: $!";
  print $out "# Frozen sha256 of the Instructions <pre> blocks, captured while pristine.\n";
  print $out "# Regenerate ONLY when a prompt change is deliberate and approved.\n";
  for my $f (@L2) {
    my $path = "$ROOT/$f";
    next unless -e $path;
    my %blocks = prompt_blocks(slurp($path));
    for my $id (sort keys %blocks) {
      printf $out "%s\t%s\t%s\n", $f, $id, sha256_hex($blocks{$id});
    }
  }
  close $out;
  print "Baseline written: $BASELINE (", scalar(@L2), " files x 2 prompt blocks)\n";
}

sub load_baseline {
  my %h;
  open my $fh, '<:raw', $BASELINE or die "no baseline — run: perl tools/verify-l2.pl baseline\n";
  while (<$fh>) {
    next if /^#/;
    chomp;
    my ($f, $k, $v) = split /\t/;
    $h{"$f\t$k"} = $v if defined $v;
  }
  return \%h;
}

sub verify_file {
  my ($path, $base) = @_;
  (my $f = $path) =~ s{.*[/\\]}{};   # basename: the key the baseline is stored under
  my $html = slurp($path);
  my @pass; my @fail; my @warn;

  # 1. Product <pre> byte-identity (Instructions / framing) ----------------
  my %blocks = prompt_blocks($html);
  # every baselined id for this file must still be present and identical
  my @expected = sort grep { /^\Q$f\E\t/ } keys %$base;
  for my $key (@expected) {
    my ($ff, $id) = split /\t/, $key;
    my $txt = $blocks{$id};
    if (!defined $txt) { push @fail, "product <pre id=\"$id\"> missing (tag/regex broke)"; next; }
    if (sha256_hex($txt) eq $base->{$key}) { push @pass, "$id byte-identical"; }
    else { push @fail, "$id CHANGED — product block must stay verbatim (rule 5)"; }
  }
  # a new product block appearing with no baseline is worth flagging
  for my $id (sort keys %blocks) {
    push @warn, "product <pre id=\"$id\"> has no baseline entry (new block?)"
      unless exists $base->{"$f\t$id"};
  }

  # 2. Language family + span balance -------------------------------------
  my ($aopen) = $html =~ /class="lv"/ ? 1 : 0;
  my ($fam, $ca, $cb, $la, $lb);
  if ($aopen) { $fam='lv/le'; $la='lv'; $lb='le'; }
  else        { $fam='vi/en'; $la='vi'; $lb='en'; }
  $ca = () = $html =~ /class="$la"/g;
  $cb = () = $html =~ /class="$lb"/g;
  if ($ca == $cb && $ca > 0) { push @pass, "span balance ok ($fam: $ca=$cb)"; }
  else { push @fail, "span IMBALANCE ($fam: $la=$ca, $lb=$cb) — a language pair is broken"; }

  # 3. Accordions: present, and none open by default ----------------------
  my $ndet = () = $html =~ /<details class="deep"/g;
  my $nopen = () = $html =~ /<details class="deep"[^>]*\bopen\b/g;
  if ($ndet == 0) { push @warn, "no <details class=\"deep\"> yet (pre-transform, or not wrapped)"; }
  elsif ($nopen == 0) { push @pass, "$ndet deep accordion(s), all closed by default"; }
  else { push @fail, "$nopen of $ndet deep accordion(s) are open by default — must be closed"; }

  # 4. Tag balance --------------------------------------------------------
  for my $t (qw(section details pre)) {
    my $o = () = $html =~ /<$t\b/g;
    my $c = () = $html =~ /<\/$t>/g;
    if ($o == $c) { push @pass, "<$t> balanced ($o)"; }
    else { push @fail, "<$t> UNBALANCED (open $o / close $c) — a block boundary is torn"; }
  }

  # 5. Rough word totals per language (budget signal, never a hard fail) ---
  my $plain = $html;
  $plain =~ s/<script.*?<\/script>//gs;
  $plain =~ s/<style.*?<\/style>//gs;
  my ($va) = $fam eq 'lv/le' ? 'lv' : 'vi';
  # crude: count words inside spans/pres of each class is hard on nested markup;
  # report total stripped word count as a coarse budget signal only.
  (my $textonly = $plain) =~ s/<[^>]+>/ /g;
  $textonly =~ s/&[a-z]+;/ /g;
  my $words = () = $textonly =~ /\S+/g;
  push @warn, sprintf("~%d words total (both languages, incl. Instructions — coarse signal only)", $words);

  # Report ----------------------------------------------------------------
  my $ok = @fail ? 0 : 1;
  printf "\n%s  %s\n", ($ok ? "[PASS]" : "[FAIL]"), $f;
  print  "       family: $fam\n";
  print  "       + $_\n" for @pass;
  print  "       ! $_\n" for @warn;
  print  "       X $_\n" for @fail;
  return $ok;
}

# --- main ---
my $arg = shift @ARGV // '';
if ($arg eq 'baseline') { make_baseline(); exit 0; }

my $base = load_baseline();
# 'all'/'' → the 8 pages in ROOT; otherwise verify exactly the path(s) given
# (a bare name resolves against ROOT; a real path — e.g. a scratch copy — is used as-is).
my @targets = ($arg eq 'all' || $arg eq '') ? map { "$ROOT/$_" } @L2 : ($arg);
my $allok = 1;
for my $p (@targets) {
  my $path = -e $p ? $p : "$ROOT/$p";
  unless (-e $path) { print "\n[SKIP] $p not found\n"; next; }
  $allok = 0 unless verify_file($path, $base);
}
print "\n", ($allok ? "== ALL CHECKS PASSED ==" : "== FAILURES ABOVE — do not ship =="), "\n";
exit($allok ? 0 : 1);
