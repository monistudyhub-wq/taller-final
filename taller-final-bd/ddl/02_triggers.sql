-- Script: Trigger para verificar suma de ponderaciones
CREATE OR REPLACE FUNCTION check_assessments_weight() RETURNS TRIGGER AS $$
DECLARE
  total NUMERIC;
BEGIN
  SELECT COALESCE(SUM(weight),0) INTO total FROM assessment WHERE id_section = NEW.id_section;
  total := total + NEW.weight;
  IF total > 100 THEN
    RAISE EXCEPTION 'La suma de ponderaciones excede 100 para la sección %', NEW.id_section;
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_check_weights BEFORE INSERT OR UPDATE ON assessment
FOR EACH ROW EXECUTE FUNCTION check_assessments_weight();
