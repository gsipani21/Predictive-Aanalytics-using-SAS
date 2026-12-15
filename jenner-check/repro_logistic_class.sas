/* 100 simulated ads with the variable names of Project 2.sas. publisher_id_class is a
   code 1-5: publishers 2 and 4 install far more often than 1, 3 and 5. */
data advertise_sampled;
  length device_platform_class $7;
  do i = 1 to 100;
    publisher_id_class = mod(i, 5) + 1;
    k = floor((i - 1) / 5);
    install = (publisher_id_class in (2, 4) and k < 12) or
              (publisher_id_class in (1, 3, 5) and k < 2);
    device_os_class = mod(floor(i / 3), 4) + 1;
    device_make_class = mod(floor(i / 4), 3) + 1;
    if mod(i, 7) < 3 then device_platform_class = 'iOS'; else device_platform_class = 'Android';
    wifi = mod(i, 2);
    device_volume = 20 + mod(i * 7, 13);
    resolution = 160 + 80 * mod(i * 3, 7);
    device_height = 800 + 100 * mod(i * 5, 4);
    device_width = 400 + 100 * mod(i * 11, 3);
    output;
  end;
run;

title 'As written (lines 157-160): publisher, OS and make fitted as numbers';
proc logistic data=advertise_sampled;
  class device_platform_class;
  model install (event='1') = device_volume wifi resolution device_height device_width
        publisher_id_class device_os_class device_make_class device_platform_class;
run;

title 'With the three codes in CLASS';
proc logistic data=advertise_sampled;
  class device_platform_class publisher_id_class device_os_class device_make_class;
  model install (event='1') = device_volume wifi resolution device_height device_width
        publisher_id_class device_os_class device_make_class device_platform_class;
run;
