/*** HELP START ***//*

### Macro:
    %highlight_refline
### Purpose:
    This macro displays reference lines on the X-axis and Yaxis respectively, and includes in 'highlight_scatter_by_individual' and 'highlight_scatter_by_group' macro. 
### Note:
Users can customize the line patterns, colors, and other settings if needed.
### Parameters:  
 - 'x_refval =     Reference line values on the X-axis (e.g. 100)
 - 'y_refval =     Reference line values on the Y-axis (e.g. 120)
### Example usage: 
  %macro highlight_refline(
  x_refval = 100, 
  y_refval = 120);
  );
---
Author: Yoshiki Tokuda
Latest udpate Date: 2026-02-06
---

*//*** HELP END ***/

%macro highlight_refline(x_refval = , y_refval = );
        referenceline x = &x_refval. / lineattrs=(color=gray pattern=3 thickness=1);
        referenceline y = &y_refval. / lineattrs=(color=gray pattern=3 thickness=1);
  %mend highlight_refline;
