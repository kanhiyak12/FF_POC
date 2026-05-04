
drop trigger job_processing_audit_trigger ON hs.job_processing;
drop function hs.job_processing_audit_trigger_function();
-- 1. Create the trigger function to insert data into the audit table
CREATE
OR REPLACE FUNCTION hs.job_processing_audit_trigger_function()
RETURNS trigger AS
$$
BEGIN
INSERT INTO hs.job_processing_audit(job_id, job_status, status, created_on, updated_on, st_created_on, st_updated_on,
                                    audit_created_timestamp)
VALUES (NEW.job_id,
        NEW.jobs ->>'jobStatus', -- Extract the jobStatus from the JSONB field
        NEW.status,
        NEW.created_on,
        NEW.updated_on,
        NEW.jobs ->>'createdOn',
        NEW.jobs ->>'modifiedOn',
        CURRENT_TIMESTAMP);
RETURN NEW;
END;
$$
LANGUAGE plpgsql;

-- 2. Create the trigger to call the function on insert or update
CREATE TRIGGER job_processing_audit_trigger
    AFTER INSERT OR
UPDATE ON hs.job_processing
    FOR EACH ROW
    EXECUTE FUNCTION hs.job_processing_audit_trigger_function();