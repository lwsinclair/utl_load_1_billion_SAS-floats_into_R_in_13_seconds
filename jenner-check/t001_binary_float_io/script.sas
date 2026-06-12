/* Adapted from utl_load_1_billion_SAS-floats_into_R_in_13_seconds.sas
   Original: writes 1 billion SAS floats as raw 8-byte IEEE doubles to binary,
   then reads them in R with readBin().

   This bundle demonstrates the same binary serialization technique with 20
   values. The DATA step loop and rb8. format are from the original script;
   only the count (1e9 -> 20) and path (d:/bin/binmat.bin -> ./binmat.bin)
   are changed.
*/

/* === Write 20 IEEE doubles to binary === */
filename bin "./binmat.bin" lrecl=160 recfm=f;

data _null_;
  file bin;
  do i = 1 to 20;
    put i rb8. @;
  end;
run;

/* === Show the binary file was produced === */
data filecheck;
  length fname $256;
  fname = pathname("bin");
  fid   = fopen("bin");
  fsize = finfo(fid, "File Size (bytes)");
  rc    = fclose(fid);
  put "Binary file: " fname;
  put "Size (bytes): " fsize;
run;

/* === Also create a SAS dataset of the same 20 values for verification === */
data floats;
  do i = 1 to 20;
    var = i;
    output;
  end;
run;

proc means data=floats sum n;
  var var;
  title "Sum of 1..20 = 210 (same values serialized to binmat.bin)";
run;
