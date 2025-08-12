-- Script to update existing users table with new profile fields
-- Run this script to add new columns to existing users table

-- Add new profile fields to users table
ALTER TABLE users 
ADD COLUMN IF NOT EXISTS first_name VARCHAR(100) AFTER name,
ADD COLUMN IF NOT EXISTS last_name VARCHAR(100) AFTER first_name,
ADD COLUMN IF NOT EXISTS job_title VARCHAR(100) AFTER company,
ADD COLUMN IF NOT EXISTS address TEXT AFTER location,
ADD COLUMN IF NOT EXISTS city VARCHAR(100) AFTER address,
ADD COLUMN IF NOT EXISTS state VARCHAR(100) AFTER city,
ADD COLUMN IF NOT EXISTS zip_code VARCHAR(20) AFTER state,
ADD COLUMN IF NOT EXISTS country VARCHAR(100) AFTER zip_code,
ADD COLUMN IF NOT EXISTS phone VARCHAR(20) AFTER mobile;

-- Update existing records to split name into first_name and last_name where possible
UPDATE users 
SET 
    first_name = SUBSTRING_INDEX(name, ' ', 1),
    last_name = CASE 
        WHEN LOCATE(' ', name) > 0 
        THEN SUBSTRING(name, LOCATE(' ', name) + 1)
        ELSE ''
    END
WHERE first_name IS NULL OR first_name = '';

-- Set default country for existing users
UPDATE users 
SET country = 'India' 
WHERE country IS NULL OR country = '';
