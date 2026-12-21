CREATE SCHEMA etl;
GO
CREATE TABLE etl.ingestion_config (
  config_id INT NOT NULL, source_system VARCHAR(100), source_container VARCHAR(100),
  source_folder VARCHAR(500), file_prefix VARCHAR(100), file_extension VARCHAR(20),
  landing_folder VARCHAR(500), load_type VARCHAR(30), expected_arrival VARCHAR(10), is_active BIT
);
INSERT INTO etl.ingestion_config
VALUES (1,'chaitanya','','raw','avd_','.csv','landing','FILE_INCREMENTAL','06:00',1);

CREATE TABLE etl.ingestion_audit (
  audit_id VARCHAR(100) NOT NULL, run_id VARCHAR(100), parent_run_id VARCHAR(100),
  batch_id VARCHAR(200), config_id INT, pipeline_name VARCHAR(100), business_date DATE,
  source_file_name VARCHAR(255), source_file_size BIGINT, landing_file_size BIGINT,
  files_read INT, files_written INT, start_time DATETIME2(6), end_time DATETIME2(6),
  status VARCHAR(30), error_message VARCHAR(4000)
);

CREATE TABLE etl.file_registry (
  batch_id VARCHAR(200) NOT NULL, config_id INT, business_date DATE,
  source_file_path VARCHAR(1000), source_file_name VARCHAR(255), source_file_size BIGINT,
  source_last_modified DATETIME2(6), landing_file_path VARCHAR(1000),
  ingestion_status VARCHAR(30), created_at DATETIME2(6), completed_at DATETIME2(6)
);
