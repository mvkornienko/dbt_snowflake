ALTER ACCOUNT SET DEFAULT_DBT_VERSION = '2.0.0';

SHOW REGIONS;
SELECT DISTINCT
  'https://apps-api.c1.' || "region" || '.' || "cloud" || '.app.snowflake.com/oauth/complete-secret'
    AS redirect_uri
FROM TABLE(RESULT_SCAN(LAST_QUERY_ID()))
WHERE "snowflake_region" = SPLIT_PART(CURRENT_REGION(), '.', -1);


https://apps-api.c1.us-west-2.aws.app.snowflake.com/oauth/complete-secret


CREATE OR REPLACE API INTEGRATION git_api_integration
  API_PROVIDER = git_https_api
  API_ALLOWED_PREFIXES = ('https://github.com/mvkornienko')   -- your GitHub org or account URL
  API_USER_AUTHENTICATION = (TYPE = SNOWFLAKE_GITHUB_APP)
  ENABLED = TRUE;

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

GRANT CREATE DBT PROJECT ON SCHEMA "ANALYTICS"."DBT_MKORNIIENKO" TO ROLE SYSADMIN;

SHOW DBT PROJECTS in account;
grant USAGE  on DBT PROJECT ANALYTICS.PUBLIC.NEW_DBT to role accountadmin;

grant EXECUTE TASK on account to role transformer_role;

select system$get_dbt_log('01c8c859-040d-c9f0-0033-f24f00b770ca');



show storage integrations in account;