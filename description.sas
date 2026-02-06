Type : Package
Package : sashighlight
Title : SAS Highlight
Version : 0.0.1
Author : Yoshiki Tokuda(tokuda-y@a2healthcare.com)
Maintainer : Yoshiki Tokuda(tokuda-y@a2healthcare.com)
License : MIT
Encoding : UTF8
Required : "Base SAS Software"
ReqPackages :  

DESCRIPTION START:
## The sashighlight ##
SAS Highlight is a utility package designed to visually highlight data points, subjects, or groups that meet specific conditions in ODS Graphics plots.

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

DESCRIPTION END:
