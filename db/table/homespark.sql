CREATE TYPE hs.accesslevel_type as ENUM ('TECHNICIAN', 'MANAGER','TORCH','LEADERSHIP');
create type hs.job_status_type as ENUM ( 'SCHEDULED','INPROGRESS','HOLD','COMPLETED','CANCELED');
create type hs.category_clip_source_type as ENUM ( 'TRAINER','AI_GENERATED','EMPLOYEE_RECORDING','ROLE_PLAY');
create type hs.category_clipType_type as ENUM ( 'VIDEO','AUDIO_RECORDING');
CREATE TYPE hs.email_type_val AS ENUM ('WELCOME_MAIL', 'PASSWORD_RESET','FORGET_PASSWORD','RESOURCE_FAILURE','ANNOUNCEMENT','INTERNAL_COMMUNICATION','SUPPORT');
CREATE TYPE hs.audio_script_type AS ENUM ('MASTER','TRIMMED_INTRODUCTION','TRIMMED_PROGNOSIS','TRIMMED_DIAGNOSIS','TRIMMED_CONCLUSION','TRIMMED_RANDOM','MERGED','OTHER');
CREATE TYPE hs.rag_script_type AS ENUM ('FIRST_IMPRESSION','GATHERING_INTEL','START_THE_WORK','ASSESS_OTHER_ISSUES','LEVERAGE_OTHER_REPAIRS_AND_EXPERT_HELP','SELL_IT_RIGHT','OBJECTION');
CREATE TYPE hs.rag_outline_script_type AS ENUM ('CUSTOMER_DISCOVERY','PRODUCT_DEMO','WRAPPING_UP','INSPECTION','CLOSING_SEQUENCE');
CREATE TYPE hs.kpi_type AS ENUM ('AVG_CONVERSION_RATE','AVG_SERVICE_TO_SALE','AVG_PERF_AGAINST_SCRIPT', 'YTD_REVENUE_PINNACLE');
CREATE TYPE hs.kpi_period_type AS ENUM ('QUATERLY','MONTHLY');
CREATE TYPE hs.kpi_aggregate_metrics AS ENUM ('TOP_5_TEAM','TOP_5_REPS','ENTIRE_COMPANY','ENTIRE_TEAM','ENTIRE_LLM_TEAM','INDIVIDUAL');
CREATE TYPE hs.focus_area_type AS ENUM ('COMPANY_FOCUS','TEAM_FOCUS');
CREATE TYPE hs.query_type AS ENUM ('BUSINESS_AVG_CONVERSION_RATE','COMPANY_AVG_CONVERSION_RATE', 'TECH_AVG_CONVERSION_RATE', 'BUSINESS_JOB_AVG', 'COMPANY_JOB_AVG', 'TECH_JOB_AVG', 'BUSINESS_SCRIPT_PERF', 'COMPANY_SCRIPT_PERF', 'TECH_SCRIPT_PERF','TECH_YTD_REVENUE','BUSINESS_YTD_REVENUE','TOP_REPS_AVG_CONVERSION_RATE','TOP_REPS_JOB_AVG','LLM_JOB_AVG','LLM_AVG_CONVERSION_RATE');
CREATE TYPE hs.month_enum AS ENUM ('JANUARY', 'FEBRUARY', 'MARCH', 'APRIL', 'MAY', 'JUNE','JULY', 'AUGUST', 'SEPTEMBER', 'OCTOBER', 'NOVEMBER', 'DECEMBER');

CREATE TABLE IF NOT EXISTS hs.USER
(
    ID bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    FIRST_NAME character varying,
    LAST_NAME character varying,
    EMAIL character varying UNIQUE,
    st_tech_emp_id bigint,
    PHONE_NUMBER character varying,
    TEAM character varying,
    business_unit_name character varying,
    ACCESS_LEVEL hs.accesslevel_type NOT NULL,
    ENCRYPTED_PASSWORD character varying,
    ridealong_settings_id bigint,
    scope character varying,
    CREATED_ON timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UPDATED_ON timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (ID)
);

CREATE TABLE IF NOT EXISTS hs.users_resetpwd
(
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    email text COLLATE pg_catalog."default" NOT NULL,
    reset_link text COLLATE pg_catalog."default" NOT NULL,
    is_used boolean NOT NULL,
    expiry_time timestamp without time zone NOT NULL,
    created_timestamp timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    token character varying COLLATE pg_catalog."default" NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS hs.ridealong_settings
(
    ID bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    value text,
    CREATED_ON timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UPDATED_ON timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (ID)
);

CREATE TABLE IF NOT EXISTS hs.test_transcripts
(
    ID bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    name text,
    content_key character varying,
    is_uploaded boolean,
    CREATED_ON timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UPDATED_ON timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (ID)
);

CREATE TABLE IF NOT EXISTS hs.interaction_stats
(
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    job_id bigint,
    appointment_id bigint,
    technician_id bigint,
    customer_id bigint,
    clip_id UUID,
    talk_ratio double precision,
    longest_customer_monologue character varying,
    longest_monologue character varying,
    tech_talk_time character varying,
    customer_talk_time character varying,
    interactivity bigint,
    patience character varying,
    talk_speed character varying,
    created_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS hs.FCM_USER_TOKEN
(
    ID bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    USER_ID bigint NOT NULL,
    TOKEN_ID text NOT NULL,
    CREATED_ON timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UPDATED_ON timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (ID)
);

CREATE TABLE IF NOT EXISTS hs.FCM_PUSH_MESSAGE
(
    ID bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    USER_ID bigint NOT NULL,
    JOB_ID bigint,
    TITLE text,
    MESSAGE text NOT NULL,
    STATUS text,
    is_archived boolean default false,
    is_followup_required default false,
    followup_time timestamp without time zone,
    CREATED_ON timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UPDATED_ON timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (ID)
);

CREATE TABLE IF NOT EXISTS hs.tenant_scheduler_run
(
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    tenant_id character varying NOT NULL,
    last_run_time_st timestamp without time zone,
    scheduler_type character varying,
    updated_timestamp timestamp without time zone,
    created_timestamp timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS hs.crm_pull_data
(
    job_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    location_id bigint NOT NULL,
    estimates_id bigint,
    last_appointment_id bigint NOT NULL, -- Add foreign relation
    first_appointment_id bigint NOT NULL,
    appointment_count bigint,
    summary text,
    business_unit_id bigint,
    business_unit_name character varying,
    priority character varying,
    job_number character varying,
    job_status hs.job_status_type NOT NULL,
    is_archived boolean default true,
    is_technician_location_tracked boolean default false,
    is_practice_job boolean default false,
    created_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    modified_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (job_id)
);

CREATE TABLE IF NOT EXISTS hs.crm_appointment
(
    appointment_id bigint NOT NULL,
    job_id bigint,  -- Add foreign relation
	appointment_number character varying,
	start_time timestamp without time zone,
	end_time timestamp without time zone,
	arrival_window_start timestamp without time zone,
	arrival_window_end timestamp without time zone,
    status character varying,
    created_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    modified_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (appointment_id)
);

CREATE TABLE IF NOT EXISTS hs.crm_customer
(
    customer_id bigint NOT NULL,
    name character varying,
	type character varying,
    address_street character varying,
    address_unit character varying,
    address_city character varying,
    address_state character varying,
    address_zip character varying,
    address_country character varying,
    created_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    modified_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (customer_id)
);

CREATE TABLE IF NOT EXISTS hs.crm_location
(
    location_id bigint NOT NULL,
    customer_id bigint,
    phone_number character varying,
    active boolean,
    address_street character varying,
    address_unit character varying,
    address_city character varying,
    address_state character varying,
    address_zip character varying,
    address_country character varying,
    address_latitude character varying,
    address_longitude character varying,
    created_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    modified_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (location_id)
);

CREATE TABLE IF NOT EXISTS hs.library_category
(
    ID bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    category_title text,
    CREATED_ON timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UPDATED_ON timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (ID)
);

CREATE TABLE IF NOT EXISTS hs.library
(
    library_id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    category_title character varying,
    category_clip_source hs.category_clip_source_type,
    category_clip_type hs.category_clipType_type,
    category_clip_heading character varying,
    category_clip_subheading character varying,
    category_clip_owner character varying,
    file_key character varying,
    is_uploaded boolean NOT NULL DEFAULT false,
    status character varying DEFAULT 'COMPLETED',
    duration character varying,
    category_clip_description text,
    category_clip_recorded_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_on timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (library_id)
);

CREATE TABLE IF NOT EXISTS hs.crm_technician
(
    technician_id bigint NOT NULL,
    user_id bigint,
    name character varying NOT NULL,
    roles_id character varying,
    buisness_unit_id bigint,
    buisness_unit_name character varying,
    email character varying,
    phone_number character varying,
    login_name character varying,
    active boolean,
    team character varying,
    created_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    modified_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (technician_id)
);

CREATE TABLE IF NOT EXISTS hs.crm_employee
(
    employee_id bigint NOT NULL,
    user_id bigint,
    name character varying NOT NULL,
    roles_id character varying,
    buisness_unit_id bigint,
    buisness_unit_name character varying,
    email character varying,
    phone_number character varying,
    login_name character varying,
    active boolean,
    created_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    modified_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id)
);

CREATE TABLE IF NOT EXISTS hs.crm_business_unit
(
    business_unit_id bigint NOT NULL,
    name character varying,
	official_name character varying,
	email character varying,
	currency character varying,
	phone_number character varying,
    address_street character varying,
    address_unit character varying,
    address_city character varying,
    address_state character varying,
    address_zip character varying,
    address_country character varying,
    tenant_name character varying,
    tenant_account_code character varying,
    tenant_franchise_id character varying,
    created_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    modified_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (business_unit_id)
);

CREATE TABLE IF NOT EXISTS hs.region_business_unit_mapping
(
    ID bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    region character varying,
    market character varying,
    lowest_level character varying,
    key character varying,
    business_unit_name character varying,
    CREATED_ON timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UPDATED_ON timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (ID)
);

CREATE TABLE IF NOT EXISTS hs.coachable_moments
(
    ID bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    job_id bigint,
    appointment_id bigint,
    time character varying,
    description character varying,
    CREATED_ON timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UPDATED_ON timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (ID)
);

CREATE TABLE IF NOT EXISTS hs.crm_estimates
(
    job_id bigint NOT NULL,
    estimates_id bigint,
    customer_id bigint,
    location_id bigint,
    project_id bigint,
    name character varying,
    job_number character varying,
    sold_on character varying,
    sold_by bigint,
    active boolean,
    sub_total NUMERIC(12,2),
    created_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    modified_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (job_id)
);

CREATE TABLE IF NOT EXISTS hs.job_tech_appnt
(
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    job_id bigint,
    tech_id bigint,
    appointment_id bigint,
    updated_on timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    created_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(job_id,tech_id,appointment_id),
    PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS hs.job_processing
(
    job_id bigint,
    jobs jsonb,
    status character varying,
    is_archived boolean,
    instance_name character varying DEFAULT 'st1',
    updated_on timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    created_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (job_id)
);

CREATE TABLE IF NOT EXISTS hs.job_processing_audit
(
    id serial PRIMARY KEY,
    job_id bigint,
    job_status character varying,
    status character varying,
    created_on timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_on timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    audit_created_timestamp timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    st_created_on text,
    st_updated_on text
);

CREATE TABLE IF NOT EXISTS hs.mail
(
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    user_id bigint NOT NULL,-- Add foreign relation
    email_from text COLLATE pg_catalog."default" NOT NULL,
    email_to text COLLATE pg_catalog."default" NOT NULL,
    cc text COLLATE pg_catalog."default",
    bcc text COLLATE pg_catalog."default",
    email_type hs.email_type_val,
    subject text COLLATE pg_catalog."default",
    email_body text COLLATE pg_catalog."default",
    no_of_attempts integer NOT NULL DEFAULT 0,
    is_submitted boolean NOT NULL DEFAULT false,
    template_id text,
    rep_val text,
    updated_timestamp timestamp without time zone,
    created_timestamp timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tm_mail_pkey
    PRIMARY KEY (id)
);

CREATE TABLE hs.audio_clips (
    clip_id UUID DEFAULT gen_random_uuid(),
    job_id VARCHAR,
    request_id VARCHAR,
    technician_id bigint,
    role VARCHAR DEFAULT 'TECHNICIAN',
    location_id bigint,
    audio_timing bigint,
    audio_extension VARCHAR,
    speaker1 VARCHAR,
    speaker2 VARCHAR,
    speaker3 VARCHAR,
    customer_id  bigint,
    appointment_no bigint,
    file_key VARCHAR,
    script_type hs.audio_script_type,
    download_url VARCHAR,
    start_time bigint,
    end_time bigint,
    transcription_file_key VARCHAR,
    transcription_download_url VARCHAR,
    is_uploaded BOOLEAN DEFAULT false,
    created_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (clip_id)
);

CREATE TABLE hs.job_speakers (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    job_id bigint,
    appointment_id bigint,
    speaker1 VARCHAR,
    speaker2 VARCHAR,
    speaker3 VARCHAR,
    created_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (id)
);

CREATE TABLE hs.conversation_summary (
    job_id bigint,
    appointment_id bigint,
    transcription_content_id VARCHAR,
    request_id VARCHAR,
    summary TEXT,
    created_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (job_id,appointment_id)
);

CREATE TABLE hs.content_table (
    content_key VARCHAR,
    content_url VARCHAR,
    created_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY(content_key)
);

CREATE TABLE IF NOT EXISTS hs.customer_role_play (
    ID bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    role_play_title character varying,
    performance_criteria character varying,
    role_play_type character varying,
    customer_profile character varying,
    purpose character varying,
    status character varying,
    avatar_id bigint,
    created_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY(ID)
);

CREATE TABLE hs.rag_hits_table (
    hit_id UUID DEFAULT gen_random_uuid(),
    job_id VARCHAR,
    tech_torch_id bigint,
    tech_torch_name VARCHAR,
    appointment_no INTEGER,
    script_type VARCHAR,
    summary TEXT,
    start_timestamp VARCHAR,
    created_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY(hit_id)
);

CREATE TABLE IF NOT EXISTS hs.rag_processing
(
    ID bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    request_body jsonb,
    status character varying,
    CREATED_ON timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UPDATED_ON timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (ID)
);

CREATE TABLE hs.tech_torch_script_stat(
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    tech_torch_id bigint,
    tech_torch_name VARCHAR,
    business_unit_name VARCHAR,
    user_role VARCHAR,
    script_type VARCHAR,
    stats_val NUMERIC(10,2),
    created_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY(id)
);

CREATE TABLE hs.rag_dialogue (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    hit_id UUID,
    dialogue_time VARCHAR,
    dialogue_text TEXT,
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY(id)
);

CREATE TABLE hs.job_outline_rag_hits_table (
    hit_id UUID DEFAULT gen_random_uuid(),
    job_id VARCHAR,
    tech_torch_id bigint,
    tech_torch_name VARCHAR,
    appointment_no INTEGER,
    script_type hs.rag_outline_script_type,
    summary TEXT,
    start_timestamp VARCHAR,
    created_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY(hit_id)
);

CREATE TABLE hs.rag_script_master (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    script_type VARCHAR,
    script_value TEXT,
    user_role VARCHAR,
    type VARCHAR,
    prompt text,
    token_limit integer default 512,
    status character varying,
    keywords character varying,
    created_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
 	updated_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
 	PRIMARY KEY(id)
 );

CREATE TABLE hs.job_outline_rag_dialogue (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    hit_id UUID,
    dialogue_time VARCHAR,
    dialogue_text TEXT,
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY(id)
);

CREATE TABLE hs.job_feedback (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    job_id bigint,
    clip_id UUID,
    appointment_id bigint,
    technician_id bigint,
    technician_name character varying,
    start_time bigint,
    end_time bigint,
    feedback_heading character varying,
    feedback_comment text,
    feedback_content_id character varying,
    feedback_given_by character varying,
    status character varying,
    is_general_feedback_comment boolean,
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY(id)
);

CREATE TABLE hs.coaching_opportunity (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    technician_id bigint,
    tech_name character varying,
    conversion_rate character varying,
    growth_area text,
    business_unit_name character varying,
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY(id)
);

CREATE TABLE hs.kpi (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    type hs.kpi_type,
    period_type hs.kpi_period_type,
    period_value character varying,
    metrics_value character varying,
    business_unit_name character varying,
    tech_torch_id bigint,
    tech_torch_name character varying,
    aggregate_metrics hs.kpi_aggregate_metrics,
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY(id)
);

CREATE TABLE hs.focus_area (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    type hs.focus_area_type,
    description text,
    business_unit_name character varying,
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY(id)
);

CREATE TABLE hs.top_reps_conversion_rate (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    user_id bigint,
    name character varying,
    conversion_rate bigint,
    business_unit_name character varying,
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY(id)
);

CREATE TABLE hs.top_reps_performance_script (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    user_id bigint,
    name character varying,
    performance_value bigint,
    quater character varying,
    business_unit_name character varying,
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY(id)
);

CREATE TABLE hs.team_pinnacle_goal (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    technician_id bigint,
    technician_name character varying,
    revenue_amount bigint,
    threshold_amount bigint,
    business_unit_name character varying,
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY(id)
);

CREATE TABLE hs.library_user_map (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    library_id bigint,
    user_id bigint,
    overdue_on TIMESTAMP,
    job_id bigint,
    is_completed boolean,
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	UNIQUE(library_id,user_id),
	PRIMARY KEY(id)
);

CREATE TABLE hs.roleplay_user_map (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    session_id character varying,
    customer_role_play_id bigint,
    user_id bigint,
    is_uploaded boolean DEFAULT false,
    is_perf_analysis_completed boolean DEFAULT false,
    audio_file_key character varying,
    transcription_file_key character varying,
    message_content character varying,
    assigned_by character varying,
    objections character varying,
    duration character varying,
    recorded_on TIMESTAMP,
    overdue_on TIMESTAMP,
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	UNIQUE(customer_role_play_id,user_id),
	PRIMARY KEY(id)
);

CREATE TABLE hs.customer_role_play_perf_metrics (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    role_play_user_map_id bigint,
    tech_id bigint,
    role_play_user_session_id character varying,
    perf_category character varying,
    summary text,
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY(id)
);

CREATE TABLE hs.kpi_queries (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    query_type hs.query_type,
    query text,
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(query_type),
    PRIMARY KEY(id)
);

ALTER TABLE IF EXISTS hs.crm_pull_data
    ADD FOREIGN KEY (customer_id)
    REFERENCES hs.crm_customer (customer_id) MATCH SIMPLE
    ON UPDATE CASCADE
    ON DELETE CASCADE;

ALTER TABLE IF EXISTS hs.crm_pull_data
    ADD FOREIGN KEY (location_id)
    REFERENCES hs.crm_location (location_id) MATCH SIMPLE
    ON UPDATE CASCADE
    ON DELETE CASCADE;

ALTER TABLE IF EXISTS hs.crm_appointment
    ADD FOREIGN KEY (job_id)
    REFERENCES hs.crm_pull_data (job_id) MATCH SIMPLE
    ON UPDATE CASCADE
    ON DELETE CASCADE;

ALTER TABLE IF EXISTS hs.rag_dialogue
    ADD FOREIGN KEY (hit_id)
    REFERENCES hs.rag_hits_table (hit_id) MATCH SIMPLE
    ON UPDATE CASCADE
    ON DELETE CASCADE;

ALTER TABLE IF EXISTS hs.library_user_map
    ADD FOREIGN KEY (library_id)
    REFERENCES hs.library (library_id) MATCH SIMPLE
    ON UPDATE CASCADE
    ON DELETE CASCADE;

ALTER TABLE IF EXISTS hs.library_user_map
    ADD FOREIGN KEY (user_id)
    REFERENCES hs.user (id) MATCH SIMPLE
    ON UPDATE CASCADE
    ON DELETE CASCADE;

insert into hs.user(first_name,last_name,email,access_level) values('test','abc','user@example.com','MANAGER');

CREATE TABLE hs.enterprise_chat (
    id BIGINT NOT NULL GENERATED ALWAYS AS IDENTITY (INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1),
    user_id bigint NOT NULL,
    sender VARCHAR(50) NOT NULL,            -- 'user' or 'ai'
    message_content TEXT NOT NULL,
    was_it_helpful character varying NOT NULL,
    message_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hs.objection (
    id BIGINT NOT NULL GENERATED ALWAYS AS IDENTITY (INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1),
    job_id BIGINT NOT NULL,
    appointment_id int8,
    objection VARCHAR NOT NULL,
    approaches JSONB,
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    modified_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    FOREIGN KEY (job_id)
        REFERENCES hs.crm_pull_data (job_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);


ALTER TABLE hs.kpi_queries
    ADD COLUMN archived BOOLEAN DEFAULT true;

-- Insert the latest query into the `hs.kpi_queries` table
INSERT INTO hs.kpi_queries (query_type, query, archived)
VALUES (
           null,
           'SELECT
               EXTRACT(MONTH FROM pf.JobCompletedOn) AS Month,
               COUNT(CASE WHEN pf.Converted = 1 THEN 1 END) AS ConvertedCount,
               COUNT(CASE WHEN pf.Opportunities = 1 THEN 1 END) AS OpportunitiesCount,
               CASE
                   WHEN COUNT(CASE WHEN pf.Opportunities = 1 THEN 1 ELSE NULL END) = 0
                   THEN 0
                   ELSE SUM(CASE WHEN pf.Converted = 1 THEN pf.InvoiceSubtotal ELSE 0 END)
               END AS TotalRevenue,
               tech.TechId,
               tech.TechName,
               tech.BusinessUnitId,
               tech.BusinessUnitName
           FROM
               tmv-a1-data-platform-dev.edw_homespark.v_technicianDashboard tech
           LEFT JOIN
               tmv-a1-data-platform-dev.edw_homespark.v_performanceDashboard pf
               ON tech.JobId = pf.JobId
           WHERE
               EXTRACT(YEAR FROM pf.JobCompletedOn) = EXTRACT(YEAR FROM CURRENT_DATE())
               AND EXTRACT(MONTH FROM pf.JobCompletedOn) = (<month-number>)
               AND tech.TechId IN (<TECH_IDS>)
           GROUP BY
               Month,
               tech.TechId,
               tech.TechName,
               tech.BusinessUnitId,
               tech.BusinessUnitName
           ORDER BY
               Month;',
           false
       );


CREATE TABLE hs.technician_stats (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    month month_enum NOT NULL,
    tech_id BIGINT NOT NULL,
    tech_name VARCHAR(255) NOT NULL,
    business_unit_id BIGINT NOT NULL,
    area VARCHAR(255),
    region VARCHAR(255),
    market VARCHAR(255),
    business_unit_name VARCHAR(255) NOT NULL,
    total_revenue DECIMAL(15, 2) NOT NULL,
    total_opportunities BIGINT NOT NULL,
    total_converted BIGINT NOT NULL,
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY(id)
);

CREATE TABLE IF NOT EXISTS hs.technician_script_stats (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    month hs.month_enum NOT NULL,
    tech_torch_id BIGINT NOT NULL,
    tech_torch_name VARCHAR(255) NOT NULL,
    role hs.accesslevel_type NOT NULL,
    business_unit_id BIGINT,
    business_unit_name VARCHAR(255) NOT NULL,
    area VARCHAR(255),
    region VARCHAR(255),
    market VARCHAR(255),
    script_type VARCHAR(255) NOT NULL,
    total_jobs_for_tech BIGINT NOT NULL,
    jobs_with_this_script BIGINT NOT NULL,
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY(id)
);

CREATE TABLE IF NOT EXISTS hs.sentiment_tone (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    job_id BIGINT NOT NULL,
    appointment_no BIGINT NOT NULL,
    audio_clip_id VARCHAR(255),
    speaker_id BIGINT,
    speaker_role VARCHAR(255),
    tone_or_sentiment VARCHAR(255),
    segment_start DOUBLE PRECISION,
    segment_end DOUBLE PRECISION,
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY(id)
);



-- Update the query in the `hs.kpi_queries` table
UPDATE hs.kpi_queries
SET query =
        'SELECT
            EXTRACT(MONTH FROM pf.JobCompletedOn) AS Month,
            EXTRACT(YEAR FROM pf.JobCompletedOn) AS Year,
            COUNT(CASE WHEN pf.Converted = 1 THEN 1 END) AS ConvertedCount,
            COUNT(CASE WHEN pf.Opportunities = 1 THEN 1 END) AS OpportunitiesCount,
            CASE
                WHEN COUNT(CASE WHEN pf.Opportunities = 1 THEN 1 END) = 0
                THEN 0
                ELSE SUM(CASE WHEN pf.Converted = 1 THEN pf.InvoiceSubtotal ELSE 0 END)
            END AS TotalRevenue,
            tech.TechId,
            tech.TechName,
            tech.BusinessUnitId,
            tech.BusinessUnitName
        FROM
            `tmv-a1-data-platform-dev.edw_homespark.v_technicianDashboard` tech
        LEFT JOIN
            `tmv-a1-data-platform-dev.edw_homespark.v_performanceDashboard` pf
            ON tech.JobId = pf.JobId
        WHERE
            EXTRACT(YEAR FROM pf.JobCompletedOn) = EXTRACT(YEAR FROM CURRENT_DATE())
            AND EXTRACT(MONTH FROM pf.JobCompletedOn) = (<month-number>)
            AND tech.TechId IN (<TECH_IDS>)
            AND pf.JobType <> ''Torch Team Quote''
        GROUP BY
            Month, Year, tech.TechId, tech.TechName, tech.BusinessUnitId, tech.BusinessUnitName
        ORDER BY
            Year, Month'
WHERE query_type IS NULL;

ALTER TABLE hs.technician_stats
    ADD COLUMN year INTEGER;
ALTER TABLE hs.technician_script_stats
    ADD COLUMN year INTEGER;

UPDATE hs.technician_stats
    SET year = 2024;
UPDATE hs.technician_script_stats
    SET year = 2024;

INSERT INTO hs.region_business_unit_mapping
(
    region,
    market,
    lowest_level,
    key,
    business_unit_name
)
VALUES
    (
        '304-East',
        'ATL',
        'ATL',
        '304-East-ATL',
        'ATL-Business Unit'
    );

CREATE TYPE hs.process_status AS ENUM (
    'PROCESSED',
    'UNPROCESSED',
    'AI_PROCESSED',
    'FAILED'
);

CREATE TABLE hs.sentiments_tonality_process_status (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    clip_id UUID NOT NULL,
    job_id BIGINT NOT NULL,
    appointment_no BIGINT NOT NULL,
    request JSONB,
    response JSONB,
    status hs.process_status NOT NULL,
    error_message TEXT,
    st_instance_name VARCHAR(255),
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
);

INSERT INTO hs.region_business_unit_mapping (region, market, lowest_level, business_unit_name, key)
VALUES
    ('101-West', 'AGD', 'AGD', 'AGD-Business Unit', '101-West-AGD'),
    ('101-West', 'FLG', 'FLG', 'FLG-Business Unit', '101-West-FLG'),
    ('102-West', 'SFE', 'SFE', 'SFE-Business Unit', '102-West-SFE'),
    ('102-West', 'SRV', 'SRV', 'SRV-Business Unit', '102-West-SRV');

CREATE TABLE IF NOT EXISTS hs.market_stats (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    month hs.month_enum NOT NULL,
    year INTEGER NOT NULL,
    area VARCHAR(255),
    region VARCHAR(255),
    market VARCHAR(255),
    total_revenue DECIMAL(15, 2) NOT NULL,
    total_opportunities BIGINT NOT NULL,
    total_converted BIGINT NOT NULL,
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY(id)
);

--Delete the archived queries from the `hs.kpi_queries` table
DELETE FROM hs.kpi_queries
WHERE archived = true;

-- Update the query type in the `hs.kpi_queries` table for Technician Stats
UPDATE hs.kpi_queries
SET query_type = 'TECH_JOB_AVG';

-- Add the query type in the `hs.kpi_queries` table for Market Stats
INSERT INTO hs.kpi_queries (query_type, query, archived)
VALUES ('BUSINESS_JOB_AVG', 'market-stats-query', false);

CREATE TABLE IF NOT EXISTS hs.tech_acr_stats (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    month hs.month_enum NOT NULL,
    year INTEGER NOT NULL,
    tech_torch_id BIGINT NOT NULL,
    tech_torch_name VARCHAR(255) NOT NULL,
    role hs.accesslevel_type NOT NULL,
    business_unit_id BIGINT NOT NULL,
    area VARCHAR(255),
    region VARCHAR(255),
    market VARCHAR(255) NOT NULL,
    assigned_market_key VARCHAR(255),
    business_unit_name VARCHAR(255) NOT NULL,
    total_opportunities BIGINT NOT NULL,
    total_converted BIGINT NOT NULL,
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY(id)
);

CREATE TABLE IF NOT EXISTS hs.tech_oja_stats (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    month hs.month_enum NOT NULL,
    year INTEGER NOT NULL,
    tech_torch_id BIGINT NOT NULL,
    tech_torch_name VARCHAR(255) NOT NULL,
    role hs.accesslevel_type NOT NULL,
    business_unit_id BIGINT NOT NULL,
    area VARCHAR(255),
    region VARCHAR(255),
    market VARCHAR(255) NOT NULL,
    assigned_market_key VARCHAR(255),
    business_unit_name VARCHAR(255) NOT NULL,
    total_revenue DECIMAL(15, 2) NOT NULL,
    total_oja_revenue DECIMAL(15, 2) NOT NULL,
    total_revenue_opportunities BIGINT NOT NULL,
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY(id)
);

DELETE FROM hs.kpi_queries WHERE query_type = 'BUSINESS_JOB_AVG';

INSERT INTO hs.kpi_queries (query_type, query, archived)
VALUES ('TECH_AVG_CONVERSION_RATE', 'tech-acr-query', false);

-- new business unit IDs
INSERT INTO hs.crm_business_unit (business_unit_id, name)
VALUES
    (86445740, 'ATL-Door Sales'),
    (86455874, 'ATL-Installs'),
    (901331412, 'LAN-Maintenance'),
    (86445624, 'ATL-Service');

ALTER TABLE hs.technician_script_stats
    ADD COLUMN assigned_market_key VARCHAR(255);

UPDATE hs.technician_script_stats tss
SET assigned_market_key = u.business_unit_name
    FROM hs.user u
WHERE tss.tech_torch_id = u.st_tech_emp_id;


ALTER TABLE hs.tech_acr_stats
    ADD CONSTRAINT unique_tech_acr
        UNIQUE (month, year, tech_torch_id, business_unit_id);

ALTER TABLE hs.tech_oja_stats
    ADD CONSTRAINT unique_tech_oja
        UNIQUE (month, year, tech_torch_id, business_unit_id);

ALTER TABLE hs.technician_script_stats
    ADD CONSTRAINT unique_technician_script
        UNIQUE (month, year, tech_torch_id, business_unit_id, script_type);


CREATE TABLE hs.audio_recommendation (
    id bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    recommendation_id UUID NOT NULL,
    audio_clip_id UUID NOT NULL,
    recommender_id BIGINT NOT NULL,
    recommendee_id BIGINT,
    is_team_recommendation BOOLEAN DEFAULT FALSE,
    message TEXT,
    clip_highlights TEXT, -- Using TEXT to store large strings
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY(id)
);
