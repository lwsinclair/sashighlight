/*** HELP START ***//*

This is a `Dummy_TestData03` data set. Test data set for scatter plot by individual.


*//*** HELP END ***/

data mylib1.Dummy_TestData03;
  length USUBJID 8. PARAM $20 XVAL YVAL 8.; call streaminit(100);
  PARAM="Parameter 1 (Unit)";
  do USUBJID=10001 to 10100;
    XVAL=rand('normal',140,35);
    YVAL=rand('normal',200,40);
    output;
  end;
run;
