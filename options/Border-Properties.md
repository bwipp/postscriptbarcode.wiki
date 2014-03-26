#summary Reference for options affecting symbol borders

=Border Properties=

==showborder==

==borderwidth==

==borderleft==

==borderright==

==bordertop==

==borderbottom==

Display a border around the symbol of the specified width with the specified margin gap, in points.

*Example*

Display a customised border around this codabar symbol:

{{{
0 0 moveto (A3+14-63B) (includetext showborder borderwidth=2 borderbottom=8) /rationalizedCodabar /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/optborder.png