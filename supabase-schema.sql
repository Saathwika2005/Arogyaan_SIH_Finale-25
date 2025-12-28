-- ============================================
-- SUPABASE DATABASE SCHEMA
-- ============================================
-- Run this SQL in your Supabase SQL Editor
-- Go to: https://app.supabase.com > Your Project > SQL Editor > New Query
-- ============================================

-- Enable UUID extension (if not already enabled)
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ============================================
-- PRACTICE ENTRIES TABLE
-- Stores daily practice records for streak tracking
-- ============================================
CREATE TABLE IF NOT EXISTS practice_entries (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  practiced_on DATE NOT NULL DEFAULT (NOW() AT TIME ZONE 'utc')::DATE,
  duration_minutes INTEGER NOT NULL DEFAULT 0,
  total_asanas_count INTEGER NOT NULL DEFAULT 0,
  asanas_performed TEXT[] DEFAULT '{}',
  average_accuracy NUMERIC(5,2) DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  
  -- Ensure one entry per user per day
  UNIQUE (user_id, practiced_on)
);

-- Create index for faster queries
CREATE INDEX IF NOT EXISTS idx_practice_entries_user_id ON practice_entries(user_id);
CREATE INDEX IF NOT EXISTS idx_practice_entries_practiced_on ON practice_entries(practiced_on);
CREATE INDEX IF NOT EXISTS idx_practice_entries_user_date ON practice_entries(user_id, practiced_on DESC);

-- ============================================
-- ROW LEVEL SECURITY (RLS)
-- Ensures users can only access their own data
-- ============================================

-- Enable RLS on practice_entries table
ALTER TABLE practice_entries ENABLE ROW LEVEL SECURITY;

-- Policy: Users can read their own practice entries
DROP POLICY IF EXISTS "Users can read their own practice entries" ON practice_entries;
CREATE POLICY "Users can read their own practice entries"
  ON practice_entries
  FOR SELECT
  USING (auth.uid() = user_id);

-- Policy: Users can insert their own practice entries
DROP POLICY IF EXISTS "Users can insert their own practice entries" ON practice_entries;
CREATE POLICY "Users can insert their own practice entries"
  ON practice_entries
  FOR INSERT
  WITH CHECK (auth.uid() = user_id);

-- Policy: Users can update their own practice entries (optional, for future use)
DROP POLICY IF EXISTS "Users can update their own practice entries" ON practice_entries;
CREATE POLICY "Users can update their own practice entries"
  ON practice_entries
  FOR UPDATE
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

-- Function to update practice_entries updated_at timestamp
CREATE OR REPLACE FUNCTION update_practice_entries_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger to automatically update updated_at
DROP TRIGGER IF EXISTS update_practice_entries_updated_at ON practice_entries;
CREATE TRIGGER update_practice_entries_updated_at
  BEFORE UPDATE ON practice_entries
  FOR EACH ROW
  EXECUTE FUNCTION update_practice_entries_updated_at();

-- ============================================
-- USER PREFERENCES TABLE
-- Stores user-specific preferences like auto-connect
-- ============================================
CREATE TABLE IF NOT EXISTS user_preferences (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  auto_connect BOOLEAN NOT NULL DEFAULT false,
  share_data_with_ai BOOLEAN NOT NULL DEFAULT false,
  language VARCHAR(10) NOT NULL DEFAULT 'en',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  
  -- Ensure one preference record per user
  UNIQUE (user_id)
);

-- Create index for faster queries
CREATE INDEX IF NOT EXISTS idx_user_preferences_user_id ON user_preferences(user_id);

-- Enable RLS on user_preferences table
ALTER TABLE user_preferences ENABLE ROW LEVEL SECURITY;

-- Policy: Users can read their own preferences
DROP POLICY IF EXISTS "Users can read their own preferences" ON user_preferences;
CREATE POLICY "Users can read their own preferences"
  ON user_preferences
  FOR SELECT
  USING (auth.uid() = user_id);

-- Policy: Users can insert their own preferences
DROP POLICY IF EXISTS "Users can insert their own preferences" ON user_preferences;
CREATE POLICY "Users can insert their own preferences"
  ON user_preferences
  FOR INSERT
  WITH CHECK (auth.uid() = user_id);

-- Policy: Users can update their own preferences
DROP POLICY IF EXISTS "Users can update their own preferences" ON user_preferences;
CREATE POLICY "Users can update their own preferences"
  ON user_preferences
  FOR UPDATE
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

-- Function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_user_preferences_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger to automatically update updated_at
DROP TRIGGER IF EXISTS update_user_preferences_updated_at ON user_preferences;
CREATE TRIGGER update_user_preferences_updated_at
  BEFORE UPDATE ON user_preferences
  FOR EACH ROW
  EXECUTE FUNCTION update_user_preferences_updated_at();

-- ============================================
-- USER PROFILES TABLE
-- Stores user profile information including points and streaks
-- ============================================
CREATE TABLE IF NOT EXISTS user_profiles (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  username VARCHAR(50) UNIQUE NOT NULL,
  display_name VARCHAR(100),
  avatar_url TEXT,
  bio TEXT,
  total_points INTEGER NOT NULL DEFAULT 0,
  current_streak INTEGER NOT NULL DEFAULT 0,
  longest_streak INTEGER NOT NULL DEFAULT 0,
  practice_count INTEGER NOT NULL DEFAULT 0,
  badges_earned INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  
  -- Ensure one profile per user
  UNIQUE (user_id)
);

-- Create indexes for faster queries
CREATE INDEX IF NOT EXISTS idx_user_profiles_user_id ON user_profiles(user_id);
CREATE INDEX IF NOT EXISTS idx_user_profiles_username ON user_profiles(username);
CREATE INDEX IF NOT EXISTS idx_user_profiles_total_points ON user_profiles(total_points DESC);

-- Enable RLS on user_profiles table
ALTER TABLE user_profiles ENABLE ROW LEVEL SECURITY;

-- Policy: Anyone can read user profiles (for leaderboards)
DROP POLICY IF EXISTS "Anyone can read user profiles" ON user_profiles;
CREATE POLICY "Anyone can read user profiles"
  ON user_profiles
  FOR SELECT
  USING (true);

-- Policy: Users can insert their own profile
DROP POLICY IF EXISTS "Users can insert their own profile" ON user_profiles;
CREATE POLICY "Users can insert their own profile"
  ON user_profiles
  FOR INSERT
  WITH CHECK (auth.uid() = user_id);

-- Policy: Users can update their own profile
DROP POLICY IF EXISTS "Users can update their own profile" ON user_profiles;
CREATE POLICY "Users can update their own profile"
  ON user_profiles
  FOR UPDATE
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

-- Function to update user_profiles updated_at timestamp
CREATE OR REPLACE FUNCTION update_user_profiles_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger to automatically update updated_at
DROP TRIGGER IF EXISTS update_user_profiles_updated_at ON user_profiles;
CREATE TRIGGER update_user_profiles_updated_at
  BEFORE UPDATE ON user_profiles
  FOR EACH ROW
  EXECUTE FUNCTION update_user_profiles_updated_at();

-- ============================================
-- FRIENDSHIPS TABLE
-- Stores friend relationships between users
-- ============================================
CREATE TABLE IF NOT EXISTS friendships (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  friend_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  status VARCHAR(20) NOT NULL DEFAULT 'pending', -- 'pending', 'accepted', 'declined', 'blocked'
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  
  -- Ensure no duplicate friendship requests
  UNIQUE (user_id, friend_id),
  
  -- Prevent self-friendship
  CHECK (user_id != friend_id)
);

-- Create indexes for faster queries
CREATE INDEX IF NOT EXISTS idx_friendships_user_id ON friendships(user_id);
CREATE INDEX IF NOT EXISTS idx_friendships_friend_id ON friendships(friend_id);
CREATE INDEX IF NOT EXISTS idx_friendships_status ON friendships(status);

-- Enable RLS on friendships table
ALTER TABLE friendships ENABLE ROW LEVEL SECURITY;

-- Policy: Users can read their own friendships (sent and received)
DROP POLICY IF EXISTS "Users can read their own friendships" ON friendships;
CREATE POLICY "Users can read their own friendships"
  ON friendships
  FOR SELECT
  USING (auth.uid() = user_id OR auth.uid() = friend_id);

-- Policy: Users can send friend requests
DROP POLICY IF EXISTS "Users can send friend requests" ON friendships;
CREATE POLICY "Users can send friend requests"
  ON friendships
  FOR INSERT
  WITH CHECK (auth.uid() = user_id);

-- Policy: Users can update friendships they're involved in
DROP POLICY IF EXISTS "Users can update their friendships" ON friendships;
CREATE POLICY "Users can update their friendships"
  ON friendships
  FOR UPDATE
  USING (auth.uid() = user_id OR auth.uid() = friend_id)
  WITH CHECK (auth.uid() = user_id OR auth.uid() = friend_id);

-- Policy: Users can delete friendships they're involved in
DROP POLICY IF EXISTS "Users can delete their friendships" ON friendships;
CREATE POLICY "Users can delete their friendships"
  ON friendships
  FOR DELETE
  USING (auth.uid() = user_id OR auth.uid() = friend_id);

-- Function to update friendships updated_at timestamp
CREATE OR REPLACE FUNCTION update_friendships_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger to automatically update updated_at
DROP TRIGGER IF EXISTS update_friendships_updated_at ON friendships;
CREATE TRIGGER update_friendships_updated_at
  BEFORE UPDATE ON friendships
  FOR EACH ROW
  EXECUTE FUNCTION update_friendships_updated_at();

-- ============================================
-- FUNCTION: Update user streak and points
-- Call this when a user completes a practice
-- ============================================
CREATE OR REPLACE FUNCTION update_user_stats_after_practice()
RETURNS TRIGGER AS $$
DECLARE
  yesterday_practiced BOOLEAN;
  points_to_add INTEGER := 50; -- Base points per practice
BEGIN
  -- Check if user practiced yesterday
  SELECT EXISTS (
    SELECT 1 FROM practice_entries
    WHERE user_id = NEW.user_id
    AND practiced_on = (NEW.practiced_on - INTERVAL '1 day')::DATE
  ) INTO yesterday_practiced;

  -- Update user profile
  UPDATE user_profiles
  SET 
    practice_count = practice_count + 1,
    total_points = total_points + points_to_add,
    current_streak = CASE 
      WHEN yesterday_practiced THEN current_streak + 1 
      ELSE 1 
    END,
    longest_streak = GREATEST(
      longest_streak, 
      CASE WHEN yesterday_practiced THEN current_streak + 1 ELSE 1 END
    )
  WHERE user_id = NEW.user_id;

  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger to update stats after practice entry
DROP TRIGGER IF EXISTS update_stats_after_practice ON practice_entries;
CREATE TRIGGER update_stats_after_practice
  AFTER INSERT ON practice_entries
  FOR EACH ROW
  EXECUTE FUNCTION update_user_stats_after_practice();

-- ============================================
-- STORAGE BUCKET SETUP
-- For profile picture uploads
-- ============================================
-- NOTE: Storage buckets must be created through the Supabase Dashboard
-- Go to: Storage > Create Bucket
-- Bucket Name: avatars
-- Public: Yes (or configure RLS policies below)
-- File Size Limit: 5MB (recommended)
-- Allowed MIME Types: image/* (recommended)
-- ============================================

-- Storage Policies for avatars bucket
-- These policies control access to the storage bucket
-- Run these AFTER creating the bucket in the dashboard

-- Policy: Allow authenticated users to upload avatars
DROP POLICY IF EXISTS "Authenticated users can upload avatars" ON storage.objects;
CREATE POLICY "Authenticated users can upload avatars"
  ON storage.objects
  FOR INSERT
  TO authenticated
  WITH CHECK (
    bucket_id = 'avatars' AND
    (string_to_array(name, '/'))[1] = 'avatars' AND
    (string_to_array((string_to_array(name, '/'))[2], '-'))[1] = auth.uid()::text
  );

-- Policy: Allow authenticated users to read avatars (public access)
DROP POLICY IF EXISTS "Anyone can read avatars" ON storage.objects;
CREATE POLICY "Anyone can read avatars"
  ON storage.objects
  FOR SELECT
  USING (bucket_id = 'avatars');

-- Policy: Allow users to update their own avatars
-- Users can only update files that match their user_id in the filename
DROP POLICY IF EXISTS "Users can update their own avatars" ON storage.objects;
CREATE POLICY "Users can update their own avatars"
  ON storage.objects
  FOR UPDATE
  TO authenticated
  USING (
    bucket_id = 'avatars' AND
    (string_to_array(name, '/'))[1] = 'avatars' AND
    (string_to_array((string_to_array(name, '/'))[2], '-'))[1] = auth.uid()::text
  )
  WITH CHECK (
    bucket_id = 'avatars' AND
    (string_to_array(name, '/'))[1] = 'avatars' AND
    (string_to_array((string_to_array(name, '/'))[2], '-'))[1] = auth.uid()::text
  );

-- Policy: Allow users to delete their own avatars
-- Users can only delete files that match their user_id in the filename
DROP POLICY IF EXISTS "Users can delete their own avatars" ON storage.objects;
CREATE POLICY "Users can delete their own avatars"
  ON storage.objects
  FOR DELETE
  TO authenticated
  USING (
    bucket_id = 'avatars' AND
    (string_to_array(name, '/'))[1] = 'avatars' AND
    (string_to_array((string_to_array(name, '/'))[2], '-'))[1] = auth.uid()::text
  );

-- ============================================
-- MIGRATIONS FOR EXISTING DATABASES
-- ============================================
-- If you already have the user_preferences table and need to add share_data_with_ai:
-- ALTER TABLE user_preferences 
-- ADD COLUMN IF NOT EXISTS share_data_with_ai BOOLEAN NOT NULL DEFAULT false;

-- If you already have the user_preferences table and need to add language:
-- ALTER TABLE user_preferences 
-- ADD COLUMN IF NOT EXISTS language VARCHAR(10) NOT NULL DEFAULT 'en';
-- ============================================

-- ============================================
-- NOTES:
-- ============================================
-- 1. The auth.users table is automatically created by Supabase Auth
-- 2. When a user signs up, they're automatically added to auth.users
-- 3. The user_id foreign key links to auth.users(id)
-- 4. RLS policies ensure users can only see/modify their own data
-- 5. The UNIQUE constraint prevents duplicate entries for the same day
-- 6. User preferences are stored per user with auto-connect and share_data_with_ai settings
-- 7. User profiles store points, streaks, and other stats
-- 8. Friendships support pending/accepted/declined/blocked states
-- 9. Points and streaks are automatically updated when practices are logged
-- 10. Leaderboards can query user_profiles ordered by total_points
-- 11. Storage bucket 'avatars' must be created manually in the dashboard
-- 12. Storage policies control access to uploaded profile pictures
-- 13. Avatar filenames follow pattern: {user_id}-{timestamp}-{random}.{ext}
-- 14. For existing databases, run the migration SQL above to add share_data_with_ai column
-- ============================================

