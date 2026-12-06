-- S4-DBA-04: audit log search with filters, plus indexes so it stays fast as the log grows.
-- Every filter is optional (NULL = no filter). Dates are read as Philippine dates (Asia/Manila),
-- both ends inclusive. The audit log itself stays append-only; this only reads it.

CREATE INDEX IF NOT EXISTS audit_log_at_idx        ON audit_log (action_at DESC, audit_id DESC);
CREATE INDEX IF NOT EXISTS audit_log_table_at_idx  ON audit_log (table_name, action_at DESC);
CREATE INDEX IF NOT EXISTS audit_log_key_idx       ON audit_log (record_key);

CREATE OR REPLACE FUNCTION audit_log_search(
    p_from   DATE    DEFAULT NULL,
    p_to     DATE    DEFAULT NULL,
    p_table  VARCHAR DEFAULT NULL,   -- exact table name, e.g. 'sales'
    p_action VARCHAR DEFAULT NULL,   -- ADD, EDIT, DELETE or RESTORE
    p_by     VARCHAR DEFAULT NULL,   -- part of the user name or email (not case sensitive)
    p_key    VARCHAR DEFAULT NULL,   -- record key, e.g. 'S000001' or 'S000001|AD0002'
    p_limit  INT     DEFAULT 100,    -- 1 to 500
    p_offset INT     DEFAULT 0)
RETURNS TABLE (audit_id BIGINT, action_at TIMESTAMPTZ, table_name VARCHAR, action VARCHAR,
               record_key VARCHAR, action_by VARCHAR, changed_fields TEXT[],
               old_values JSONB, new_values JSONB, total_count BIGINT)
LANGUAGE plpgsql STABLE AS $$
BEGIN
  IF p_from IS NOT NULL AND p_to IS NOT NULL AND p_from > p_to THEN
    RAISE EXCEPTION 'From date must not be after To date';
  END IF;
  IF p_action IS NOT NULL AND upper(p_action) NOT IN ('ADD','EDIT','DELETE','RESTORE') THEN
    RAISE EXCEPTION 'Action must be ADD, EDIT, DELETE or RESTORE';
  END IF;
  IF p_limit IS NULL OR p_limit < 1 OR p_limit > 500 THEN
    RAISE EXCEPTION 'Limit must be between 1 and 500';
  END IF;
  IF p_offset IS NULL OR p_offset < 0 THEN
    RAISE EXCEPTION 'Offset must be 0 or more';
  END IF;

  RETURN QUERY
  SELECT a.audit_id, a.action_at, a.table_name, a.action, a.record_key, a.action_by,
         CASE WHEN a.action = 'EDIT' THEN
           (SELECT array_agg(k ORDER BY k)
              FROM jsonb_object_keys(a.new_values) k
             WHERE k <> 'stamp' AND a.new_values -> k IS DISTINCT FROM a.old_values -> k)
         END,
         a.old_values, a.new_values,
         COUNT(*) OVER ()
    FROM audit_log a
   WHERE (p_from   IS NULL OR a.action_at >= (p_from::timestamp AT TIME ZONE 'Asia/Manila'))
     AND (p_to     IS NULL OR a.action_at <  ((p_to + 1)::timestamp AT TIME ZONE 'Asia/Manila'))
     AND (p_table  IS NULL OR a.table_name = p_table)
     AND (p_action IS NULL OR a.action = upper(p_action))
     AND (p_by     IS NULL OR position(lower(p_by) IN lower(a.action_by)) > 0)
     AND (p_key    IS NULL OR a.record_key = p_key)
   ORDER BY a.action_at DESC, a.audit_id DESC
   LIMIT p_limit OFFSET p_offset;
END $$;
