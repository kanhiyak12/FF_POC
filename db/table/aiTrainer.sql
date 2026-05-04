CREATE TYPE hs.ttt_processing_status as ENUM ('UNPROCESSED','PROCESSING', 'AUDIO_CLONE_PROCESSED','TRAINING_GENERATION_IN_PROGRESS','PROCESSED','FAILED');


CREATE TABLE hs.avatars
(
    id                           BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    avatar_name                  VARCHAR(100) UNIQUE,
    avatar_sample_image_file_key VARCHAR(255),
    avatar_sample_video_file_key VARCHAR(255),
    avatar_sample_audio_file_key VARCHAR(255),
    avatar_sample_file_type      VARCHAR(255),
    created_by                   VARCHAR(255),
    is_sample_uploaded           BOOLEAN DEFAULT FALSE,
    CREATED_ON                   timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UPDATED_ON                   timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE hs.ai_training
(
    id                        BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    avatar_id                 BIGINT NOT NULL,
    created_by                BIGINT,
    library_id                BIGINT,
    category_title            VARCHAR(255),
    category_clip_heading     VARCHAR(255),
    category_clip_description TEXT,
    message                   TEXT,
    training_script           TEXT,
    translate_to_language     VARCHAR(50),
    training_title            VARCHAR(255),
    training_category         VARCHAR(100),
    training_file_type        VARCHAR(50),
    training_cloned_voice_key VARCHAR(255),
    training_ai_gen_video_key VARCHAR(255),
    status                    VARCHAR(50),
    is_notification_sent      boolean DEFAULT false,
    is_training_generated     BOOLEAN     DEFAULT FALSE,
    created_on                timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_on                timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (avatar_id) REFERENCES hs.avatars (id)
);

CREATE TABLE hs.ttt_processing
(
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    training_id bigint,
    clone_audio_request jsonb,
    gen_training_request jsonb,
    status hs.ttt_processing_status,
    error  text,
    created_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_on timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);



