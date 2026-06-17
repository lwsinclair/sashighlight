/* sashighlight :: %highlight_spaghetti
 *
 * Source: sashighlight/06_macro/highlight_spaghetti.sas (macro body verbatim).
 * The macro summarises a value variable by subject (PROC SUMMARY ... / autoname),
 * MERGEs the per-subject statistics back, flags the rows matching Highlight_Cond,
 * and renders a spaghetti plot via a PROC TEMPLATE statgraph + PROC SGRENDER.
 *
 * %fig_setup and the Dummy_TestData01 generator run from autoexec.sas. The only
 * adaptation here is the Outdir argument, pointed at the working directory (./)
 * instead of the original UNC path, so the PNG lands beside the run.
 */

%macro highlight_spaghetti(Dataset =, Highlight_Cond = , Subject_var =, Value_var =, Time_var =, Xaxis_labelnm =, Yaxis_labelnm =, Xmin =, Xmax =, Xinc =, Ymin =, Ymax =, Yinc =, Outdir =, Fignm = , Figfmt = );

proc summary data=&Dataset. noprint;
  by &Subject_var.;
  var &Value_var.;
  output out=&Dataset._sumstat(drop=_:)
            n = n
            mean = mean
            std = std
            min = min
            q1 = q1
            median = median
            q3 = q3
            max = max
            / autoname;
run;

data &Dataset._highlight;
  /*Merge the summary statistics into the original dataset*/
  merge &Dataset. &Dataset._sumstat;
  by &Subject_var.;

  /*Highlight_&Subject_var.: Store the subject ID of the data to be highlighted.*/
  /*Highlight_&Value_var.: Store the value of the data to be highlighted.*/
  /*Label_&Subject_var.: Store the label of subject ID of the data to be highlighted.*/
  length Highlight_&Value_var. 8. Highlight_&Subject_var. Label_&Subject_var. $100;

  /*Identify the data to be highlighted*/
  if &Highlight_Cond. then do;
    Highlight_&Value_var. = &Value_var.;
    Highlight_&Subject_var. = strip(&Subject_var.);

    /*Subject ID for label*/
    if last.&Subject_var. = 1 then Label_&Subject_var. = strip(&Subject_var.);
    &Value_var. = .;
    &Subject_var. = "";
  end;
run;

proc template;
  define statgraph spaghetti_plot;
    begingraph/
      datacontrastcolors = (&color_allset.)
      datacolors = (&color_allset.)
      datalinepatterns = (1)
      ;
      layout overlay/
        xaxisopts = (label = "&Xaxis_labelnm"
                           labelattrs = (&font_size.)
                           tickvalueattrs = (&font_size.)
                           linearopts = (viewmin = &Xmin. viewmax = &Xmax.
                           tickvaluesequence = (start = &Xmin. end = &Xmax. increment = &Xinc.)
                           ))
        yaxisopts = (label = "&Yaxis_labelnm"
                           labelattrs = (&font_size.)
                           tickvalueattrs = (&font_size.)
                           linearopts = (viewmin = &Ymin. viewmax = &Ymax.
                           tickvaluesequence = (start = &Ymin. end = &Ymax. increment = &Yinc.)
                           ));
                           ;

        /*Non-highlight data displayed*/
        seriesplot x = &Time_var. y = &Value_var. /
                       lineattrs = (color = CXDEDEDE)
                       group = &Subject_var.
                       ;
        /*Highlight data displayed*/
        seriesplot x = &Time_var. y = Highlight_&Value_var. /
                        lineattrs = (color = black)

        datalabel = label_&Subject_var.
        datalabelattrs = (&font_size.)
        group = Highlight_&Subject_var.
        ;
      endlayout;
    endgraph;
  end;
run;

/*Creating figures*/
ods html close;
ods graphics  /  reset=index  imagename="&Fignm." height=550px width=900px outputfmt=&Figfmt.;
ods listing style=listing gpath="&Outdir.";

proc sgrender data=&Dataset._highlight template=spaghetti_plot;
run;

ods graphics / reset = all ;
ods listing close ;
ods html  ;
%mend highlight_spaghetti;

%highlight_spaghetti(Dataset = Dummy_TestData01,
                     Highlight_Cond = %str(USUBJID = 10001),
                     Subject_var = USUBJID,
                     Value_var = AVAL,
                     Time_var = ADY,
                     Xaxis_labelnm = %str(Days),
                     Yaxis_labelnm = %str(Parameter (Unit)),
                     Xmin = 0,
                     Xmax = 140,
                     Xinc = 7,
                     Ymin = 175,
                     Ymax = 225,
                     Yinc = 25,
                     Outdir = ./,
                     Fignm = Spaghetti,
                     Figfmt = PNG);
