CREATE INDEX idx_customer_name ON hs.crm_customer(name);
CREATE INDEX idx_customer_address_zip ON hs.crm_customer(address_zip);
CREATE INDEX idx_customer_created_on ON hs.crm_customer(created_on);
CREATE INDEX idx_customer_modified_on ON hs.crm_customer(modified_on);
CREATE INDEX idx_job_status ON hs.crm_pull_data(job_status);
CREATE INDEX idx_job_created_on ON hs.crm_pull_data(created_on);
CREATE INDEX idx_job_modified_on ON hs.crm_pull_data(modified_on);
CREATE INDEX idx_customer_id ON hs.crm_pull_data(customer_id);
CREATE INDEX idx_location_customer_id ON hs.crm_location(customer_id);
CREATE INDEX idx_location_created_on ON hs.crm_location(created_on);
CREATE INDEX idx_location_modified_on ON hs.crm_location(modified_on);
CREATE INDEX idx_location_active ON hs.crm_location(active);
CREATE INDEX idx_appointment_start_time ON hs.crm_appointment(start_time);
CREATE INDEX idx_appointment_end_time ON hs.crm_appointment(end_time);
CREATE INDEX idx_appointment_status ON hs.crm_appointment(status);
CREATE INDEX idx_appointment_created_on ON hs.crm_appointment(created_on);
CREATE INDEX idx_appointment_modified_on ON hs.crm_appointment(modified_on);
CREATE INDEX idx_mapping_job_id ON hs.job_tech_appnt(job_id);
CREATE INDEX idx_mapping_tech_id ON hs.job_tech_appnt(tech_id);
CREATE INDEX idx_mapping_appointment_id ON hs.job_tech_appnt(appointment_id);
CREATE INDEX idx_technician_user_id ON hs.crm_technician(user_id);
CREATE INDEX idx_technician_buisness_unit_id ON hs.crm_technician(buisness_unit_id);
CREATE INDEX idx_technician_created_on ON hs.crm_technician(created_on);
CREATE INDEX idx_technician_modified_on ON hs.crm_technician(modified_on);
CREATE INDEX idx_audio_job_id ON hs.audio_clips(job_id);
CREATE INDEX idx_audio_customer_id ON hs.audio_clips(customer_id);
CREATE INDEX idx_audio_technician_id ON hs.audio_clips(technician_id);
CREATE INDEX idx_audio_created_on ON hs.audio_clips(created_on);
CREATE INDEX idx_audio_updated_on ON hs.audio_clips(updated_on);

CREATE INDEX idx_category_title ON hs.library (category_title);
CREATE INDEX idx_is_uploaded ON hs.library (is_uploaded);
CREATE INDEX idx_file_key ON hs.library (file_key);

CREATE INDEX idx_status ON hs.job_processing(status);
CREATE INDEX idx_job_processing_created_on ON hs.job_processing(created_on);
CREATE INDEX idx_job_processing_is_archived ON hs.job_processing(is_archived);
CREATE INDEX idx_job_processing_status_archived_created_on ON hs.job_processing (status, is_archived, created_on);

-- Index for fast lookup of user by email
CREATE INDEX idx_user_email ON hs.user (lower(email));

-- Index for filtering by access level (TECHNICIAN, TORCH)
CREATE INDEX idx_user_access_level ON hs.user (access_level);

-- Index for filtering by business unit name (region name)
CREATE INDEX idx_user_business_unit_name ON hs.user (lower(business_unit_name));

-- Index for filtering by st_tech_emp_id (technician employee id)
CREATE INDEX idx_user_st_tech_emp_id ON hs.user (st_tech_emp_id);

-- Index for full name search (first_name and last_name)
CREATE INDEX idx_user_full_name ON hs.user (lower(first_name), lower(last_name));

-- Index for customer_id (for quick lookup by customer ID)
CREATE INDEX idx_user_stripe_customer_id ON hs.user (stripe_customer_id);

-- Composite index for fast access by full name or first and last name together
CREATE INDEX idx_user_name_search ON hs.user (lower(first_name), lower(last_name));

CREATE INDEX idx_job_processing_audit_job_id ON hs.job_processing_audit (job_id);
CREATE INDEX idx_job_processing_audit_created_on ON hs.job_processing_audit (created_on);
CREATE INDEX idx_job_processing_audit_job_id_created_on ON hs.job_processing_audit (job_id, created_on);