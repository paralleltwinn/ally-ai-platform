-- ALLY AI Platform Database Initialization
-- This script sets up the initial database schema

USE psrapp;

-- Create users table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    username VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    is_verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL,
    profile_image_url VARCHAR(500),
    role ENUM('user', 'admin', 'moderator') DEFAULT 'user',
    subscription_plan ENUM('free', 'pro', 'enterprise') DEFAULT 'free',
    subscription_expires_at TIMESTAMP NULL,
    INDEX idx_email (email),
    INDEX idx_username (username),
    INDEX idx_created_at (created_at)
);

-- Create chat_sessions table
CREATE TABLE IF NOT EXISTS chat_sessions (
    id VARCHAR(36) PRIMARY KEY,
    user_id INT NOT NULL,
    title VARCHAR(500) NOT NULL DEFAULT 'New Chat',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    is_archived BOOLEAN DEFAULT FALSE,
    settings JSON,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_created_at (created_at)
);

-- Create messages table
CREATE TABLE IF NOT EXISTS messages (
    id VARCHAR(36) PRIMARY KEY,
    session_id VARCHAR(36) NOT NULL,
    user_id INT NOT NULL,
    content TEXT NOT NULL,
    role ENUM('user', 'assistant', 'system') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    metadata JSON,
    token_count INT DEFAULT 0,
    model_used VARCHAR(100),
    processing_time_ms INT DEFAULT 0,
    FOREIGN KEY (session_id) REFERENCES chat_sessions(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_session_id (session_id),
    INDEX idx_user_id (user_id),
    INDEX idx_created_at (created_at),
    INDEX idx_role (role)
);

-- Create knowledge_base table
CREATE TABLE IF NOT EXISTS knowledge_base (
    id VARCHAR(36) PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    content TEXT NOT NULL,
    source_url VARCHAR(1000),
    source_type ENUM('web', 'document', 'manual') DEFAULT 'manual',
    category VARCHAR(100),
    tags JSON,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    created_by INT,
    is_active BOOLEAN DEFAULT TRUE,
    vector_id VARCHAR(100),
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_category (category),
    INDEX idx_created_at (created_at),
    INDEX idx_source_type (source_type),
    FULLTEXT idx_content (title, content)
);

-- Create api_keys table
CREATE TABLE IF NOT EXISTS api_keys (
    id VARCHAR(36) PRIMARY KEY,
    user_id INT NOT NULL,
    key_name VARCHAR(100) NOT NULL,
    key_hash VARCHAR(255) NOT NULL,
    key_prefix VARCHAR(20) NOT NULL,
    permissions JSON,
    is_active BOOLEAN DEFAULT TRUE,
    expires_at TIMESTAMP NULL,
    last_used_at TIMESTAMP NULL,
    usage_count INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_key_prefix (key_prefix),
    INDEX idx_created_at (created_at)
);

-- Create usage_analytics table
CREATE TABLE IF NOT EXISTS usage_analytics (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    session_id VARCHAR(36),
    action_type ENUM('chat', 'search', 'api_call', 'login', 'register') NOT NULL,
    metadata JSON,
    tokens_used INT DEFAULT 0,
    processing_time_ms INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    user_agent TEXT,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (session_id) REFERENCES chat_sessions(id) ON DELETE SET NULL,
    INDEX idx_user_id (user_id),
    INDEX idx_session_id (session_id),
    INDEX idx_action_type (action_type),
    INDEX idx_created_at (created_at)
);

-- Create system_settings table
CREATE TABLE IF NOT EXISTS system_settings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    setting_key VARCHAR(100) UNIQUE NOT NULL,
    setting_value TEXT,
    description TEXT,
    category VARCHAR(50) DEFAULT 'general',
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_setting_key (setting_key),
    INDEX idx_category (category)
);

-- Insert default system settings
INSERT INTO system_settings (setting_key, setting_value, description, category, is_public) VALUES
('app_name', 'ALLY AI Platform', 'Application name', 'branding', TRUE),
('app_description', 'Your AI Assistant Platform', 'Application description', 'branding', TRUE),
('primary_color', '#1976d2', 'Primary brand color', 'branding', TRUE),
('secondary_color', '#dc004e', 'Secondary brand color', 'branding', TRUE),
('logo_url', '/logo.png', 'Logo URL', 'branding', TRUE),
('favicon_url', '/favicon.ico', 'Favicon URL', 'branding', TRUE),
('support_email', 'support@ally-platform.com', 'Support email address', 'contact', TRUE),
('company_name', 'ALLY Technologies', 'Company name', 'contact', TRUE),
('max_tokens_per_request', '4096', 'Maximum tokens per AI request', 'ai', FALSE),
('rate_limit_requests', '100', 'Rate limit requests per minute', 'security', FALSE),
('session_timeout_minutes', '30', 'Session timeout in minutes', 'security', FALSE)
ON DUPLICATE KEY UPDATE updated_at = CURRENT_TIMESTAMP;

-- Create admin user (password: admin123)
INSERT INTO users (email, username, password_hash, first_name, last_name, role, is_verified) VALUES
('admin@ally-platform.com', 'admin', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj9I.4mxrN7W', 'Admin', 'User', 'admin', TRUE)
ON DUPLICATE KEY UPDATE updated_at = CURRENT_TIMESTAMP;

-- Create sample knowledge base entries
INSERT INTO knowledge_base (id, title, content, category, created_by) VALUES
(UUID(), 'Welcome to ALLY', 'ALLY is your comprehensive AI assistant platform. You can ask questions, get help with various tasks, and explore knowledge from our integrated database.', 'general', 1),
(UUID(), 'Getting Started', 'To get started with ALLY, simply type your question or request in the chat interface. The AI will provide helpful responses based on your input.', 'help', 1),
(UUID(), 'Features Overview', 'ALLY offers intelligent conversations, knowledge search, document analysis, and much more. The platform is designed to be your personal AI assistant.', 'features', 1)
ON DUPLICATE KEY UPDATE updated_at = CURRENT_TIMESTAMP;
