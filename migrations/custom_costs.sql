-- Add custom_costs column to resellers table
ALTER TABLE resellers 
ADD COLUMN IF NOT EXISTS custom_costs JSONB DEFAULT NULL;

-- Example structure for custom_costs:
-- {
--   "daily": 1.0,
--   "weekly": 5.0,
--   "monthly": 15.0
-- }
-- If NULL, the system uses global settings.
