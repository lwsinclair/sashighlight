/* sashighlight :: group. format
 *
 * Source: sashighlight/02_formats/group.sas. That file holds the package's
 * treatment-group VALUE clause (0 = Placebo, 1 = Drug X 20mg,
 * 2 = Drug X 40mg) which %highlight_scatter_by_group applies with
 * `format &Group_var. group.;`. Here the clause is wrapped in the
 * PROC FORMAT context it is designed to live in, then applied to a small
 * TRTAN dataset so the decode is visible.
 */

proc format;
  value group 0="Placebo" 1="Drug X 20mg" 2="Drug X 40mg";
run;

data demo;
  do TRTAN = 0 to 2;
    output;
  end;
run;

proc print data=demo noobs;
  var TRTAN;
  format TRTAN group.;
run;

proc freq data=demo;
  tables TRTAN / out=group_counts;
  format TRTAN group.;
run;
