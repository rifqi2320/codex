ALTER TABLE threads ADD COLUMN project_id TEXT;
ALTER TABLE threads ADD COLUMN project_kind TEXT;
ALTER TABLE threads ADD COLUMN project_display_name TEXT;
ALTER TABLE threads ADD COLUMN project_workspace_file_uri TEXT;
ALTER TABLE threads ADD COLUMN project_root_uris TEXT;
ALTER TABLE threads ADD COLUMN project_fingerprint_version INTEGER;

CREATE INDEX idx_threads_archived_project_id_created_at_ms ON threads(archived, project_id, created_at_ms DESC, id DESC);
CREATE INDEX idx_threads_archived_project_id_updated_at_ms ON threads(archived, project_id, updated_at_ms DESC, id DESC);
