-- S4-DBA-05: a payment cannot be added to, or restored under, a deleted sale.
-- (Sales with active details or payments are already blocked from deletion by trg_check_children.)
-- This closes the last gap in the sales delete rules.

CREATE OR REPLACE FUNCTION trg_check_payment_sale() RETURNS trigger
LANGUAGE plpgsql AS $$
BEGIN
  IF NEW.is_deleted OR NEW.transno IS NULL THEN
    RETURN NEW;                                   -- deleted payments and unlinked rows need no check
  END IF;
  IF TG_OP = 'UPDATE' AND NOT OLD.is_deleted AND OLD.transno IS NOT DISTINCT FROM NEW.transno THEN
    RETURN NEW;                                   -- active payment, same sale: unchanged
  END IF;
  IF EXISTS (SELECT 1 FROM sales WHERE transno = NEW.transno AND is_deleted) THEN
    RAISE EXCEPTION 'Cannot add or restore payment %: sale % is deleted.', NEW.orno, NEW.transno;
  END IF;
  RETURN NEW;
END $$;

DROP TRIGGER IF EXISTS payment_biu_parent ON payment;
CREATE TRIGGER payment_biu_parent
  BEFORE INSERT OR UPDATE ON payment
  FOR EACH ROW EXECUTE FUNCTION trg_check_payment_sale();
