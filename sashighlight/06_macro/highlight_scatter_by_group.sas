/*** HELP START ***//*

### Macro:
    %highlight_scatter_by_group
### Purpose:
    This macro highlights only the plots by group in the scatter plot that meet specific conditions.
### Parameters:  
 - 'Dataset = Input dataset name (e.g. ADLB)
 - 'Highlight_Cond = Set conditions to identify data to be highlighted. (e.g. %str(XVAL > 100 and YVAL > 100))
 - 'Group_var = Set the group variable. (e.g. TRTAN)
 - 'Subject_var = Set the variable representing the Sunject ID. (e.g. SUBJID)
 - 'Xaxis_Value_var = Set the value to display on the X-axis. (e.g. XVAL)
 - 'Yaxis_Value_var = Set the value to display on the Y-axis. (e.g. YVAL)
 - 'Xaxis_labelnm = X-axis label name (e.g. %str(Assessment 1))
 - 'Yaxis_labelnm = Y-axis label name (e.g. %str(Assessment 2))
 - 'Xmin = Set the minimum value for the X-axis (e.g. 0)
 - 'Xmax = Set the maximum value for the X-axis (e.g. 200)
 - 'Xinc = Set the increment value for the X-axis (e.g. 50)
 - 'Ymin = Set the minimum value for the Y-axis (e.g. -100)
 - 'Ymax = Set the maximum value for the Y-axis (e.g. 100)
 - 'Yinc = Set the increment value for the Y-axis (e.g. 100)
 - 'X_ref = Set the reference line value for the X-axis (e.g. 100)
 - 'Y_ref = Set the reference line value for the Y-axis (e.g. 100)
 - 'Fig_title = Figure title (e.g. %str(Parameter (Unit)))
 - 'Outdir = Figure file output directory
 - 'Fignm = Figure name (e.g. dummy01)
 - 'FIgfmt = Figure format (e.g. PNG, PDF)
### Example usage: 
%highlight_scatter_by_group(Dataset = dummy_TestData04,  
                                      Highlight_Cond = %str(XVAL > 200 and YVAL > 200),
                                      Group_var = TRTAN, 
                                      Subject_var = USUBJID, 
                                      Xaxis_Value_var = XVAL, 
                                      Yaxis_Value_var = YVAL, 
                                      Xaxis_labelnm = %str(Assessment 1), 
                                      Yaxis_labelnm = %str(Assessment 2),
                                      Xmin = 0,
                                      Xmax = 300,
                                      Xinc = 100,
                                      Ymin = 0,
                                      Ymax = 300,
                                      Yinc = 100,
                                      X_ref = 200, 
                                      Y_ref = 200,
                                      Outdir = %, 
                                      Fig_title = %str(Parameter (Unit)), 
                                      Fignm = dummy04, 
                                      Figfmt= PDF
                                      );
---
Author: Yoshiki Tokuda
Latest udpate Date: 2026-02-06
---

*//*** HELP END ***/

%macro highlight_scatter_by_group(Dataset =,  
                                      Highlight_Cond = ,
                                      Group_var =, 
                                      Subject_var =, 
                                      Xaxis_Value_var =, 
                                      Yaxis_Value_var =, 
                                      Xaxis_labelnm =, 
                                      Yaxis_labelnm =,
                                      Xmin = ,
                                      Xmax = ,
                                      Xinc = ,
                                      Ymin = ,
                                      Ymax = ,
                                      Yinc = ,
                                      X_ref =, 
                                      Y_ref =,
                                      Outdir = ,
                                      Fig_title = , 
                                      Fignm = , 
                                      Figfmt= 
                                      );

data &Dataset._highlight;
  set &Dataset.;

  /*Highlight_&Subject_var.: Store the subject ID of the data to be highlighted.*/
  /*Highlight_&Xaxis_Value_var.: Store the X-axis value of the data to be highlighted.*/
  /*Highlight_&Yaxis_Value_var.: Store the Y-axis value of the data to be highlighted.*/
  length Highlight_&Xaxis_Value_var. Highlight_&Yaxis_Value_var. 8.
            Highlight_&Subject_var. $100;

  /*Identify the data to be highlighted*/
  if &Highlight_Cond. then do;
    Highlight_&Xaxis_Value_var. = &Xaxis_Value_var.;
    Highlight_&Yaxis_Value_var. = &Yaxis_Value_var.;
    Highlight_&Subject_var. = strip(USUBJID);

    &Xaxis_Value_var. = .;
    &Yaxis_Value_var. = .;
    &Subject_var. = "";
  end;
run;

proc template;
  define statgraph scatter_plot_group;
    begingraph/
      datacontrastcolors = (&color_allset.)
      datacolors = (&color_allset.)
      datasymbols=(circlefilled trianglefilled squarefilled diamondfilled starfilled);
      ;
  
      entrytitle "&Fig_title" / textattrs = (&font_size.) ;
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
        scatterplot x = &Xaxis_Value_var. y = &Yaxis_Value_var. /
        markerattrs = (color = CXDEDEDE)
        group = &Group_var.
        ;

        /*Highlight data displayed*/
        scatterplot x = Highlight_&Xaxis_Value_var. y = Highlight_&Yaxis_Value_var. /
        name = "legend"
        datalabel = Highlight_&Subject_var.
        datalabelattrs = (&font_size.)
        group = &Group_var.
        ;

      /*Reference line displayed*/
      %highlight_refline(x_refval = &X_ref., y_refval = &Y_ref.);

      /*Legend*/
      discretelegend "legend" /
      exclude=(".")
      titleattrs=(&font_size.)
      valueattrs=(&font_size.)
      displayclipped=TRUE
        ;

      endlayout;
    endgraph;
  end;
run;

/*Creating figures in PDF format*/
ods html close;
ods graphics  /  reset=index  imagename="&Fignm." height=550px width=900px outputfmt=&Figfmt.;
ods listing style=listing gpath="&Outdir.";

proc sgrender data=&Dataset._highlight template=scatter_plot_group;
  format &Group_var. group.;
run;

ods graphics / reset = all ;
ods listing close ;
ods html  ;
%mend highlight_scatter_by_group;
