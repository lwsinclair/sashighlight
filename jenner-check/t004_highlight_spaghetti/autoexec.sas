options obs=100;

/* %fig_setup must run first to initialize the package's font and palette
 * macro variables (sashighlight/06_macro/fig_setup.sas, verbatim). It is
 * placed in the autoexec so script.sas holds the %highlight_spaghetti
 * definition and its invocation. */
%macro fig_setup;
  %global font_E size font_size color0 color1 color2 color3 color4 color5 color6 color7 color8 color9 color_allset;
  %let font_E = MS Gothic;
  %let size = 8;
  %let font_size = %str(family = "&font_E." size = &size.) ;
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

/* Dummy_TestData01 (sashighlight/04_data/mylib1.dummy_testdata01.sas),
 * the spaghetti-plot test data, generated into WORK with its fixed seed. */
data Dummy_TestData01;
  length USUBJID 8. PARAM $20 ADY AVAL 8.; call streaminit(100);
  PARAM = "Parameter 1 (Unit)";
  do USUBJID = 10001 to 10100;
    do ADY = 0 to 140 by 7;
      AVAL = round(rand('normal',200,5),0.1);
      output;
    end;
  end;
run;
