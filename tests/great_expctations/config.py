
import great_expectations as gx
from great_expectations.core.batch import BatchRequest, RuntimeBatchRequest


context = gx.get_context()


#2.Configure Data Source
datasource_config = {
    "name": "my_snowflake_datasource",
    "class_name": "Datasource",
    "execution_engine": {
        "class_name": "SqlAlchemyExecutionEngine",
        "connection_string": "snowflake://suneelkumar:7LtCAnnZwQ3VdkP@DURLWXA-OKC81975/DEMODB/DEV?warehouse=COMPUTE_WH&role=ACCOUNTADMIN",
    },
    "data_connectors": {
        "default_runtime_data_connector_name": {
            "class_name": "RuntimeDataConnector",
            "batch_identifiers": ["default_identifier_name"],
        },
        "default_inferred_data_connector_name": {
            "class_name": "InferredAssetSqlDataConnector",
            "include_schema_name": True,
        },
    },
}

context.test_yaml_config(yaml.dump(datasource_config))