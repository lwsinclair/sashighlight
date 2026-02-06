/*** HELP START ***//*

Create mylib1 library under work directory. 
(No need to write location column if content is written in body column.)

*//*** HELP END ***/

data _null_;
length rc0 $ 32767 rc1 rc2 8; 
lib = "mylib1"; 
rc0 = DCREATE(lib, "%sysfunc(pathname(work))/"); 
put rc0 = ; 
rc1 = LIBNAME(lib, "%sysfunc(pathname(work))/" !! lib, "BASE"); 
rc2 = LIBREF (lib); 
if rc2 NE 0 then rc1 = LIBNAME(lib, "%sysfunc(pathname(work))", "BASE");
run; 
libname mylib1 LIST;
