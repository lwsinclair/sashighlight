/*** HELP START ***//*

### Macro:
    %fig_setup
### Purpose:
    Basic settings for the figure display. 
### Note:
- From color 0 to color 9 were based on the seaborn color palette.
- This macro must be executed first to initialize the font and color settings for the figure.
---
Author: Yoshiki Tokuda
Latest udpate Date: 2026-02-06
---

*//*** HELP END ***/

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
