/*** HELP START ***//*

This is a `Dummy_TestData02` data set. Test data for series plot.


*//*** HELP END ***/

data mylib1.Dummy_TestData02;
  length USUBJID 8. PARAM TRTA $20 TRTAN ADY AVAL 8.; call streaminit(100);
  PARAM = "Parameter 1 (Unit)";
  do USUBJID = 10001 to 10060;
    if USUBJID in (10001:10020) then do; TRTAN=0; TRTA = "Placebo"; end;
    else if USUBJID in (10021:10040) then do; TRTAN=1; TRTA = "Drug X 20mg"; end;
    else if USUBJID in (10041:10060) then do; TRTAN=2; TRTA = "Drug X 40mg"; end;
    do ADY = 0 to 140 by 7;
      AVAL = round(rand('normal',200,5),0.1);
      output;
    end;
  end;
run;
