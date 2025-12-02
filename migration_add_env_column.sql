-- 为项目表添加环境字段
ALTER TABLE t_project ADD COLUMN env VARCHAR(50) DEFAULT 'development' COMMENT '环境（development/test/production等）';

-- 为现有项目设置默认环境为development
UPDATE t_project SET env = 'development' WHERE env IS NULL OR env = '';

-- 创建索引以提高查询性能
CREATE INDEX idx_project_env ON t_project(env);
