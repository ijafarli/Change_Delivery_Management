/* cap input rows for the captured run */
options obs=100;

/* sample input tables for the offer-assignment script: one row per loan_type x balance_group x rate x random draw */
data current;
  length loan_type $10 Balance_Group $8 branch $4 risk_segment $14;
  risk_segment = 'Low & Medium';
  do loan_type = 'Increase', 'New', 'Refinance';
    do Balance_Group = '> 5000', '<= 5000';
      do current_int = 29.99, 41.99;
        do random_number = 0.20, 0.80;
          branch = '1001';
          output;
        end;
      end;
    end;
  end;
run;

data lm_1_30;
  set current;
  output;
  risk_segment = 'High';
  random_number = 0.50;
  if loan_type = 'New' then branch = '4529';
  output;
run;

data _31plus;
  set current;
run;
