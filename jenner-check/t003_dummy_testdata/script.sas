/* sashighlight :: Dummy_TestData03 generator
 *
 * Source: sashighlight/04_data/mylib1.dummy_testdata03.sas (the scatter-plot
 * test data the package ships). The generator is reproduced as written --
 * fixed seed via call streaminit(100), 100 subjects, XVAL ~ N(140,35) and
 * YVAL ~ N(200,40) -- targeting WORK instead of the mylib1 libref so the
 * bundle is self-contained. A PROC MEANS makes the deterministic draw
 * verifiable.
 */

data Dummy_TestData03;
  length USUBJID 8. PARAM $20 XVAL YVAL 8.; call streaminit(100);
  PARAM="Parameter 1 (Unit)";
  do USUBJID=10001 to 10100;
    XVAL=rand('normal',140,35);
    YVAL=rand('normal',200,40);
    output;
  end;
run;

proc means data=Dummy_TestData03 n mean min max maxdec=2;
  var XVAL YVAL;
run;

proc print data=Dummy_TestData03(obs=5) noobs; run;
