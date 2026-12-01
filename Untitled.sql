-- 1. Allowlist the hosts dbt needs to download packages.
CREATE OR REPLACE NETWORK RULE dbt_network_rule
  MODE = EGRESS
  TYPE = HOST_PORT
  VALUE_LIST = (
    'hub.getdbt.com',       -- dbt Package hub
    'codeload.github.com'   -- packages hosted on GitHub
  );

-- 2. Wrap the rule in an external access integration that dbt can use.
CREATE OR REPLACE EXTERNAL ACCESS INTEGRATION dbt_ext_access
  ALLOWED_NETWORK_RULES = (dbt_network_rule)
  ENABLED = TRUE;

-- 3. Grant USAGE so data engineers can select and use the integration.
GRANT USAGE ON INTEGRATION dbt_ext_access TO ROLE TRANSFORMER_ROLE;



select seq4(), dateadd(day,seq4(), to_date('2019-01-01')) as DATE_DAY
from table(generator(rowcount=>31))
where DATE_DAY<to_date('2019-02-01');



drop schema ANALYTICS.snapshots cascade;