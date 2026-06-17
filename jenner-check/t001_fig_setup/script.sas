/* sashighlight :: %fig_setup
 *
 * Source: sashighlight/06_macro/fig_setup.sas (verbatim macro definition).
 * %fig_setup initializes the package's global font and seaborn colour
 * palette macro variables; every plotting macro reads them. This bundle
 * defines the macro exactly as shipped, invokes it, and surfaces the
 * resulting palette so the run is self-checking.
 */

%macro fig_setup;
  %global font_E size font_size color0 color1 color2 color3 color4 color5 color6 color7 color8 color9 color_allset;
  /*font and font size*/
  %let font_E = MS Gothic;
  %let size = 8;
  %let font_size = %str(family = "&font_E." size = &size.) ;

  /*color palette*/
  %let color0 = CX4C72B0;
  %let color1 = CXDD8452;
  %let color2 = CX55A868;
  %let color3 = CXC44E52;
  %let color4 = CX8172B2;
  %let color5 = CX937860;
  %let color6 = CXDA8BC3;
  %let color7 = CX8C8C8C;
  %let color8 = CXCCB974;
  %let color9 = CX64B5CD;
  %let color_allset = %str(&color0. &color1. &color2. &color3. &color4. &color5. &color6. &color7. &color8. &color9.);
%mend fig_setup;

%fig_setup;

data fig_check;
  length name $20 value $90;
  name = "color0";       value = "&color0.";        output;
  name = "color9";       value = "&color9.";        output;
  name = "color_allset"; value = "&color_allset.";  output;
run;

proc print data=fig_check noobs; run;
