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


