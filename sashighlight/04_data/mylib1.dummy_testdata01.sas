/*** HELP START ***//*

This is a `Dummy_TestData01` data set. Test data for spaghetti plot.


*//*** HELP END ***/

data mylib1.Dummy_TestData01;
  length USUBJID 8. PARAM $20 ADY AVAL 8.; call streaminit(100);
  PARAM = "Parameter 1 (Unit)";
  do USUBJID = 10001 to 10100;
    do ADY = 0 to 140 by 7;
      AVAL = round(rand('normal',200,5),0.1);
      output;
    end;
  end;
run;
