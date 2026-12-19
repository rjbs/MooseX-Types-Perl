use strict;
use warnings;

# Params::Util's XS _CLASS (and friends) returned undef when passed a regex
# capture variable like $1 (rt#81276).  Make sure our types are not affected.

use MooseX::Types::Perl -all;
use Test::More;

for my $name (qw(Foo Foo::Bar Foo::Bar::Baz)) {
  "<$name>" =~ /<(.*)>/ or die;
  ok(is_ModuleName($1),  "$name (via \$1) is a module name");
  "<$name>" =~ /<(.*)>/ or die;
  ok(is_PackageName($1), "$name (via \$1) is a package name");
  (my $dist = $name) =~ s/::/-/g;
  "<$dist>" =~ /<(.*)>/ or die;
  ok(is_DistName($1),    "$dist (via \$1) is a dist name");
}

"<foo>" =~ /<(.*)>/ or die;
ok(is_Identifier($1), "foo (via \$1) is an identifier");

done_testing;
