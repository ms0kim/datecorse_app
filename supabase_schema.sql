-- DateCourse App Supabase Database Schema
-- Run this SQL in Supabase SQL Editor

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ============================================
-- USERS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    email TEXT UNIQUE NOT NULL,
    nickname TEXT NOT NULL,
    avatar_url TEXT,
    preferences JSONB DEFAULT '{}',
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable Row Level Security
ALTER TABLE users ENABLE ROW LEVEL SECURITY;

-- Users can read their own data
CREATE POLICY "Users can view own profile"
    ON users FOR SELECT
    USING (auth.uid() = id);

-- Users can update their own data
CREATE POLICY "Users can update own profile"
    ON users FOR UPDATE
    USING (auth.uid() = id);

-- ============================================
-- PLANS TABLE
-- ============================================
CREATE TYPE plan_status AS ENUM ('planning', 'confirmed', 'completed', 'archived');

CREATE TABLE IF NOT EXISTS plans (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    title TEXT NOT NULL,
    region TEXT NOT NULL,
    date TIMESTAMPTZ NOT NULL,
    total_cost INTEGER DEFAULT 0,
    status plan_status DEFAULT 'planning',
    route_data JSONB DEFAULT '[]', -- Polyline and route segments
    created_by UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable Row Level Security
ALTER TABLE plans ENABLE ROW LEVEL SECURITY;

-- Users can view plans they created or are participating in
CREATE POLICY "Users can view accessible plans"
    ON plans FOR SELECT
    USING (
        created_by = auth.uid() OR
        id IN (
            SELECT plan_id FROM participants
            WHERE user_id = auth.uid() AND status = 'accepted'
        )
    );

-- Users can create plans
CREATE POLICY "Users can create plans"
    ON plans FOR INSERT
    WITH CHECK (created_by = auth.uid());

-- Users can update plans they created
CREATE POLICY "Users can update own plans"
    ON plans FOR UPDATE
    USING (created_by = auth.uid());

-- ============================================
-- PLAN_ITEMS TABLE (장소 목록)
-- ============================================
CREATE TYPE place_type AS ENUM ('food', 'cafe', 'activity', 'shopping', 'entertainment');

CREATE TABLE IF NOT EXISTS plan_items (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    plan_id UUID NOT NULL REFERENCES plans(id) ON DELETE CASCADE,
    place_name TEXT NOT NULL,
    place_id TEXT, -- Naver Place ID for deep linking
    lat DOUBLE PRECISION NOT NULL,
    lng DOUBLE PRECISION NOT NULL,
    type place_type NOT NULL,
    order_index INTEGER NOT NULL DEFAULT 0,
    estimated_cost INTEGER DEFAULT 0,
    duration_minutes INTEGER DEFAULT 60,
    arrival_time TIMESTAMPTZ,
    address TEXT,
    image_url TEXT,
    description TEXT,
    is_selected BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Index for faster queries
CREATE INDEX idx_plan_items_plan_id ON plan_items(plan_id);
CREATE INDEX idx_plan_items_order ON plan_items(plan_id, order_index);

-- Enable Row Level Security
ALTER TABLE plan_items ENABLE ROW LEVEL SECURITY;

-- Users can view items of accessible plans
CREATE POLICY "Users can view accessible plan items"
    ON plan_items FOR SELECT
    USING (
        plan_id IN (
            SELECT id FROM plans
            WHERE created_by = auth.uid() OR id IN (
                SELECT plan_id FROM participants
                WHERE user_id = auth.uid() AND status = 'accepted'
            )
        )
    );

-- Users can manage items of their plans
CREATE POLICY "Users can manage own plan items"
    ON plan_items FOR ALL
    USING (
        plan_id IN (SELECT id FROM plans WHERE created_by = auth.uid())
    );

-- ============================================
-- PARTICIPANTS TABLE (N:M 관계)
-- ============================================
CREATE TYPE participant_status AS ENUM ('pending', 'accepted', 'declined');

CREATE TABLE IF NOT EXISTS participants (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    plan_id UUID NOT NULL REFERENCES plans(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    status participant_status DEFAULT 'pending',
    invited_by UUID REFERENCES users(id),
    invited_at TIMESTAMPTZ DEFAULT NOW(),
    responded_at TIMESTAMPTZ,

    UNIQUE(plan_id, user_id)
);

-- Index for faster queries
CREATE INDEX idx_participants_plan ON participants(plan_id);
CREATE INDEX idx_participants_user ON participants(user_id);

-- Enable Row Level Security
ALTER TABLE participants ENABLE ROW LEVEL SECURITY;

-- Users can see their own invitations
CREATE POLICY "Users can view own participations"
    ON participants FOR SELECT
    USING (user_id = auth.uid() OR invited_by = auth.uid());

-- Plan creators can invite
CREATE POLICY "Plan owners can invite"
    ON participants FOR INSERT
    WITH CHECK (
        plan_id IN (SELECT id FROM plans WHERE created_by = auth.uid())
    );

-- Users can update their own participation (accept/decline)
CREATE POLICY "Users can update own participation"
    ON participants FOR UPDATE
    USING (user_id = auth.uid());

-- ============================================
-- POSTS TABLE (커뮤니티)
-- ============================================
CREATE TABLE IF NOT EXISTS posts (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    plan_id UUID REFERENCES plans(id) ON DELETE SET NULL,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    content TEXT,
    images JSONB DEFAULT '[]',
    likes_count INTEGER DEFAULT 0,
    comments_count INTEGER DEFAULT 0,
    is_public BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Index
CREATE INDEX idx_posts_user ON posts(user_id);
CREATE INDEX idx_posts_created ON posts(created_at DESC);

-- Enable Row Level Security
ALTER TABLE posts ENABLE ROW LEVEL SECURITY;

-- Public posts are visible to all authenticated users
CREATE POLICY "Public posts are viewable"
    ON posts FOR SELECT
    USING (is_public = TRUE OR user_id = auth.uid());

-- Users can create posts
CREATE POLICY "Users can create posts"
    ON posts FOR INSERT
    WITH CHECK (user_id = auth.uid());

-- Users can update/delete own posts
CREATE POLICY "Users can manage own posts"
    ON posts FOR UPDATE
    USING (user_id = auth.uid());

-- ============================================
-- LIKES TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS likes (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    post_id UUID NOT NULL REFERENCES posts(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    created_at TIMESTAMPTZ DEFAULT NOW(),

    UNIQUE(post_id, user_id)
);

CREATE INDEX idx_likes_post ON likes(post_id);

-- ============================================
-- COMMENTS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS comments (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    post_id UUID NOT NULL REFERENCES posts(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    content TEXT NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_comments_post ON comments(post_id);

-- ============================================
-- FUNCTIONS & TRIGGERS
-- ============================================

-- Auto-update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Apply triggers
CREATE TRIGGER update_users_updated_at
    BEFORE UPDATE ON users
    FOR EACH ROW EXECUTE FUNCTION update_updated_at();

CREATE TRIGGER update_plans_updated_at
    BEFORE UPDATE ON plans
    FOR EACH ROW EXECUTE FUNCTION update_updated_at();

CREATE TRIGGER update_plan_items_updated_at
    BEFORE UPDATE ON plan_items
    FOR EACH ROW EXECUTE FUNCTION update_updated_at();

CREATE TRIGGER update_posts_updated_at
    BEFORE UPDATE ON posts
    FOR EACH ROW EXECUTE FUNCTION update_updated_at();

-- Function to update likes_count
CREATE OR REPLACE FUNCTION update_likes_count()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        UPDATE posts SET likes_count = likes_count + 1 WHERE id = NEW.post_id;
    ELSIF TG_OP = 'DELETE' THEN
        UPDATE posts SET likes_count = likes_count - 1 WHERE id = OLD.post_id;
    END IF;
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_post_likes_count
    AFTER INSERT OR DELETE ON likes
    FOR EACH ROW EXECUTE FUNCTION update_likes_count();

-- Function to update comments_count
CREATE OR REPLACE FUNCTION update_comments_count()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        UPDATE posts SET comments_count = comments_count + 1 WHERE id = NEW.post_id;
    ELSIF TG_OP = 'DELETE' THEN
        UPDATE posts SET comments_count = comments_count - 1 WHERE id = OLD.post_id;
    END IF;
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_post_comments_count
    AFTER INSERT OR DELETE ON comments
    FOR EACH ROW EXECUTE FUNCTION update_comments_count();

-- ============================================
-- REALTIME SUBSCRIPTIONS
-- ============================================
-- Enable realtime for collaborative editing
ALTER PUBLICATION supabase_realtime ADD TABLE plans;
ALTER PUBLICATION supabase_realtime ADD TABLE plan_items;
ALTER PUBLICATION supabase_realtime ADD TABLE participants;
