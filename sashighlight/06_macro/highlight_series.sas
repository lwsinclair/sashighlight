/*** HELP START ***//*

### Macro:
    %highlight_series
### Purpose:
    This macro highlights only the plots by group in the spaghetti plot that meet specific conditions.
### Parameters:  
 - 'Dataset = Input dataset name (e.g. ADLB)
 - 'Highlight_Cond = Set conditions to identify data to be highlighted. (e.g. %str(USUBJID = 10001), %str(TRTAN = 1))
In addition to specifying subject numbers, it is also possible to specify summary statistics(mean, std, min, max, and quartiles(min, median, max)) for evaluation items to be set on the Y-axis. (e.g. %str(min > 100 and max < 200))
 - 'Group_var = Set the group variable . (e.g. TRTAN)
 - 'Subject_var = Set the variable representing the Sunject ID. (e.g. SUBJID)
 - 'Value_var = Set the value to display on the Y-axis. (e.g. AVAL)
 - 'Time_var = Set the value to display on the X-axis. (e.g. ADY)
 - 'Xaxis_labelnm = X-axis label name (e.g. %str(Days))
 - 'Yaxis_labelnm = Y-axis label name (e.g. %str(Hemoglobin (g/dL)))
 - 'Xmin = Set the minimum value for the X-axis (e.g. 0)
 - 'Xmax = Set the maximum value for the X-axis (e.g. 200)
 - 'Xinc = Set the increment value for the X-axis (e.g. 50)
 - 'Ymin = Set the minimum value for the Y-axis (e.g. -100)
 - 'Ymax = Set the maximum value for the Y-axis (e.g. 100)
 - 'Yinc = Set the increment value for the Y-axis (e.g. 100)
 - 'Outdir = Figure file output directory
 - 'Fignm = Figure name (e.g. dummy01)
 - 'FIgfmt = Figure format (e.g. PNG)
### Example usage: 
%highlight_series(Dataset =dummy_testdata02, 
                                            Highlight_Cond = %str(USUBJID = 10001), 
                                            Group_var = TRTAN, 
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
                                            Outdir = %str(\\...),  
                                            Fignm = dummy02, 
                                            Figfmt= PDF
                                            );
---
Author: Yoshiki Tokuda
Latest udpate Date: 2026-02-06
---

*//*** HELP END ***/

%macro highlight_series(Dataset =,  
                                      Highlight_Cond = ,
                                      Group_var =, 
                                      Subject_var =, 
                                      Value_var=, 
                                      Time_var=, 
                                      Xaxis_labelnm =, 
                                      Yaxis_labelnm =, 
                                      Xmin = , 
                                      Xmax = , 
                                      Xinc = , 
                                      Ymin = , 
                                      Ymax = , 
                                      Yinc = , 
                                      Outdir =, 
                                      Fignm = ,
                                      Figfmt =);

/*Summary statistics preparation*/
proc summary data=&Dataset. noprint;
  by &Group_var. &Subject_var.;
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
  define statgraph series_plot;
    begingraph/
      datacontrastcolors = (&color_allset.)
      datacolors = (&color_allset.)
      datalinepatterns = (1)
      ;
      
      %highlight_attrmap(num_group_var = &group_var.);
    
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
        linecolorgroup=Highlight_cohort;
        ;

        /*Legend displayed*/
        discretelegend "l0" "l1" "l2";
        ;

      endlayout;
    endgraph;
  end;
run;

/*Creating figures in PDF format*/
ods html close;
ods graphics  /  reset=index  imagename="&Fignm." height=550px width=900px outputfmt=&Figfmt.;
ods listing style=listing gpath="&Outdir.";

proc sgrender data=&Dataset._highlight template=series_plot;
run;

ods graphics / reset = all ;
ods listing close ;
ods html  ;
%mend highlight_series;
