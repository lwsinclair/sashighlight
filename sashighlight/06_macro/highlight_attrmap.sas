/*** HELP START ***//*

### Macro:
    %highlight_attrmap
### Purpose:
    This macro sets up attribute map and included in highlight_series macro. 
### Note:
Users can customize the program within the macro as needed to build the attribute map required for this package.  
### Parameters:  
 - `Num_group_var =     Numerical group variables (e.g. TRTAN)
### Example usage: 
%highlight_attrmap(
  Group_var = TRTAN
  );
---
Author: Yoshiki Tokuda
Latest udpate Date: 2026-02-06
---

*//*** HELP END ***/

%macro highlight_attrmap(Num_group_var = );
      discreteattrmap name="cohort" ;
        value "0" / lineattrs=(pattern=solid color=&color0.);
        value "1" / lineattrs=(pattern=solid color=&color1.);
        value "2" / lineattrs=(pattern=solid color=&color2.);
      enddiscreteattrmap; 
      discreteattrvar  attrmap="cohort"  var=&Num_group_var. attrvar=Highlight_cohort ;
      legenditem type=line name="l0" / lineattrs=(pattern=solid color=&color0.) label="Placebo";
      legenditem type=line name="l1" / lineattrs=(pattern=solid color=&color1.) label="Drug X 20mg";
      legenditem type=line name="l2" / lineattrs=(pattern=solid color=&color2.) label="Drug X 40mg";
%mend highlight_attrmap;
