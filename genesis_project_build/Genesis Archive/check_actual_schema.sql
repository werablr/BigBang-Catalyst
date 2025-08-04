-- Check what tables actually exist in the database
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public'
ORDER BY table_name;

-- Check columns in any existing audit or project-related tables
SELECT table_name, column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'public' 
  AND (table_name LIKE '%audit%' 
       OR table_name LIKE '%project%' 
       OR table_name LIKE '%task%'
       OR table_name LIKE '%gate%')
ORDER BY table_name, ordinal_position;