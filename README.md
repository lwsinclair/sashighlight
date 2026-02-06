# sashighlight
SAS Highlight is a utility package designed to visually highlight data points, subjects, or groups that meet specific conditions in ODS Graphics plots.  
<img width="300" height="307" alt="image" src="https://github.com/user-attachments/assets/d1f4389c-7860-4dbd-87f6-1ea371cf5a0e" />  

The package focuses on commonly used exploratory and review graphics in clinical and analytical workflows, especially:  
- Spaghetti plots  
- Scatter plots
Highlighting can be performed based on user-defined conditions, either by subject (e.g. SUBJID, USUBJID) or by group (e.g. TRTP, TRTA).  
Main features include:  
- Subject-level highlighting in spaghetti plots  
- Group-level highlighting in spaghetti plots  
- Subject-level highlighting in scatter plots  
- Group-level highlighting in scatter plots  
  
The package is designed to separate highlighting logic from plotting logic, allowing users to apply consistent visual highlight across multiple plots with minimal code duplication.  

## `%fig_setup()` macro <a name="figsetup-macro-7"></a> ######
### Purpose:
    Basic settings for the figure display. 
### Note:
- From color 0 to color 9 were based on the seaborn color palette.  
- This macro must be executed first to initialize the font and color settings for the figure.  

## `%highlight_attrmap()` macro <a name="highlightattrmap-macro-8"></a> ######
### Purpose:  
    This macro sets up attribute map and included in highlight_series macro.   
### Note:  
Users can customize the program within the macro as needed to build the attribute map required for this package.  
### Parameters:  
~~~text
 - `Num_group_var =     Numerical group variables (e.g. TRTAN)
~~~
### Example usage: 
~~~
%highlight_attrmap(
  Group_var = TRTAN
  );
~~~

## `%highlight_refline()` macro <a name="highlightrefline-macro-9"></a> ######
### Purpose:  
    This macro displays reference lines on the X-axis and Yaxis respectively, and includes in 'highlight_scatter_by_individual' and 'highlight_scatter_by_group' macro.   
### Note:  
Users can customize the line patterns, colors, and other settings if needed.  
### Parameters:  
~~~text
 - 'x_refval =     Reference line values on the X-axis (e.g. 100)
 - 'y_refval =     Reference line values on the Y-axis (e.g. 120)
~~~
### Example usage:   
~~~sas
  %macro highlight_refline(
  x_refval = 100, 
  y_refval = 120);
  );
~~~
