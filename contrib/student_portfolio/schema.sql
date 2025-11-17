-- Student Portfolio Database Schema
-- Система управления портфолио студента для поступления на работу
-- Created: 2025-11-17

-- Enable UUID extension for generating unique identifiers
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Table: students
-- Основная информация о студенте
CREATE TABLE students (
    student_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    middle_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    date_of_birth DATE,
    address TEXT,
    city VARCHAR(100),
    country VARCHAR(100),
    postal_code VARCHAR(20),
    profile_photo_url TEXT,
    linkedin_url TEXT,
    github_url TEXT,
    portfolio_url TEXT,
    summary TEXT,
    career_objective TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT valid_email CHECK (email ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$')
);

-- Table: education
-- Образование студента
CREATE TABLE education (
    education_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    student_id UUID NOT NULL REFERENCES students(student_id) ON DELETE CASCADE,
    institution_name VARCHAR(255) NOT NULL,
    degree VARCHAR(100) NOT NULL,
    field_of_study VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    is_current BOOLEAN DEFAULT FALSE,
    gpa DECIMAL(3, 2),
    max_gpa DECIMAL(3, 2),
    location VARCHAR(200),
    description TEXT,
    achievements TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT valid_dates CHECK (end_date IS NULL OR end_date >= start_date),
    CONSTRAINT valid_gpa CHECK (gpa IS NULL OR (gpa >= 0 AND gpa <= max_gpa))
);

-- Table: work_experience
-- Опыт работы студента
CREATE TABLE work_experience (
    experience_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    student_id UUID NOT NULL REFERENCES students(student_id) ON DELETE CASCADE,
    company_name VARCHAR(255) NOT NULL,
    position VARCHAR(200) NOT NULL,
    employment_type VARCHAR(50),
    location VARCHAR(200),
    start_date DATE NOT NULL,
    end_date DATE,
    is_current BOOLEAN DEFAULT FALSE,
    description TEXT,
    responsibilities TEXT[],
    achievements TEXT[],
    technologies_used TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT valid_dates CHECK (end_date IS NULL OR end_date >= start_date),
    CONSTRAINT valid_employment_type CHECK (
        employment_type IN ('Full-time', 'Part-time', 'Internship', 'Contract', 'Freelance', 'Volunteer')
    )
);

-- Table: projects
-- Портфолио проектов студента
CREATE TABLE projects (
    project_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    student_id UUID NOT NULL REFERENCES students(student_id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    project_type VARCHAR(100),
    start_date DATE,
    end_date DATE,
    is_ongoing BOOLEAN DEFAULT FALSE,
    project_url TEXT,
    github_url TEXT,
    demo_url TEXT,
    technologies TEXT[] NOT NULL,
    role VARCHAR(100),
    team_size INTEGER,
    key_features TEXT[],
    challenges_solved TEXT[],
    images_urls TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT valid_dates CHECK (end_date IS NULL OR end_date >= start_date),
    CONSTRAINT valid_team_size CHECK (team_size IS NULL OR team_size > 0)
);

-- Table: skills
-- Навыки студента
CREATE TABLE skills (
    skill_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    student_id UUID NOT NULL REFERENCES students(student_id) ON DELETE CASCADE,
    skill_name VARCHAR(100) NOT NULL,
    skill_category VARCHAR(100) NOT NULL,
    proficiency_level VARCHAR(50),
    years_of_experience DECIMAL(3, 1),
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_student_skill UNIQUE(student_id, skill_name),
    CONSTRAINT valid_proficiency CHECK (
        proficiency_level IN ('Beginner', 'Intermediate', 'Advanced', 'Expert')
    ),
    CONSTRAINT valid_years CHECK (years_of_experience IS NULL OR years_of_experience >= 0)
);

-- Table: certifications
-- Сертификаты и достижения
CREATE TABLE certifications (
    certification_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    student_id UUID NOT NULL REFERENCES students(student_id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    issuing_organization VARCHAR(255) NOT NULL,
    issue_date DATE NOT NULL,
    expiration_date DATE,
    credential_id VARCHAR(255),
    credential_url TEXT,
    description TEXT,
    skills_gained TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT valid_dates CHECK (expiration_date IS NULL OR expiration_date >= issue_date)
);

-- Table: languages
-- Языковые навыки
CREATE TABLE languages (
    language_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    student_id UUID NOT NULL REFERENCES students(student_id) ON DELETE CASCADE,
    language_name VARCHAR(100) NOT NULL,
    proficiency_level VARCHAR(50) NOT NULL,
    is_native BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_student_language UNIQUE(student_id, language_name),
    CONSTRAINT valid_proficiency CHECK (
        proficiency_level IN ('Elementary', 'Limited Working', 'Professional Working', 'Full Professional', 'Native')
    )
);

-- Table: references
-- Рекомендации
CREATE TABLE references (
    reference_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    student_id UUID NOT NULL REFERENCES students(student_id) ON DELETE CASCADE,
    name VARCHAR(200) NOT NULL,
    position VARCHAR(200),
    company VARCHAR(255),
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    relationship VARCHAR(200),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT valid_email CHECK (email ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$')
);

-- Create indexes for better query performance
CREATE INDEX idx_students_email ON students(email);
CREATE INDEX idx_students_created_at ON students(created_at);
CREATE INDEX idx_education_student_id ON education(student_id);
CREATE INDEX idx_education_dates ON education(start_date, end_date);
CREATE INDEX idx_work_experience_student_id ON work_experience(student_id);
CREATE INDEX idx_work_experience_dates ON work_experience(start_date, end_date);
CREATE INDEX idx_projects_student_id ON projects(student_id);
CREATE INDEX idx_projects_technologies ON projects USING GIN(technologies);
CREATE INDEX idx_skills_student_id ON skills(student_id);
CREATE INDEX idx_skills_category ON skills(skill_category);
CREATE INDEX idx_certifications_student_id ON certifications(student_id);
CREATE INDEX idx_languages_student_id ON languages(student_id);
CREATE INDEX idx_references_student_id ON references(student_id);

-- Function to automatically update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Create triggers for automatic timestamp updates
CREATE TRIGGER update_students_updated_at
    BEFORE UPDATE ON students
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_education_updated_at
    BEFORE UPDATE ON education
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_work_experience_updated_at
    BEFORE UPDATE ON work_experience
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_projects_updated_at
    BEFORE UPDATE ON projects
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_skills_updated_at
    BEFORE UPDATE ON skills
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_certifications_updated_at
    BEFORE UPDATE ON certifications
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- View: Complete student portfolio
-- Полное представление портфолио студента
CREATE OR REPLACE VIEW v_student_portfolio AS
SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    s.email,
    s.phone,
    s.summary,
    s.career_objective,
    s.linkedin_url,
    s.github_url,
    s.portfolio_url,
    (SELECT COUNT(*) FROM education WHERE student_id = s.student_id) as education_count,
    (SELECT COUNT(*) FROM work_experience WHERE student_id = s.student_id) as work_experience_count,
    (SELECT COUNT(*) FROM projects WHERE student_id = s.student_id) as projects_count,
    (SELECT COUNT(*) FROM skills WHERE student_id = s.student_id) as skills_count,
    (SELECT COUNT(*) FROM certifications WHERE student_id = s.student_id) as certifications_count,
    (SELECT COUNT(*) FROM languages WHERE student_id = s.student_id) as languages_count,
    s.created_at,
    s.updated_at
FROM students s;

-- Function to get student complete profile
-- Функция для получения полного профиля студента
CREATE OR REPLACE FUNCTION get_student_profile(p_student_id UUID)
RETURNS JSON AS $$
DECLARE
    result JSON;
BEGIN
    SELECT json_build_object(
        'student', (SELECT row_to_json(s.*) FROM students s WHERE s.student_id = p_student_id),
        'education', (SELECT json_agg(row_to_json(e.*)) FROM education e WHERE e.student_id = p_student_id ORDER BY e.start_date DESC),
        'work_experience', (SELECT json_agg(row_to_json(w.*)) FROM work_experience w WHERE w.student_id = p_student_id ORDER BY w.start_date DESC),
        'projects', (SELECT json_agg(row_to_json(p.*)) FROM projects p WHERE p.student_id = p_student_id ORDER BY p.start_date DESC),
        'skills', (SELECT json_agg(row_to_json(sk.*)) FROM skills sk WHERE sk.student_id = p_student_id ORDER BY sk.skill_category, sk.skill_name),
        'certifications', (SELECT json_agg(row_to_json(c.*)) FROM certifications c WHERE c.student_id = p_student_id ORDER BY c.issue_date DESC),
        'languages', (SELECT json_agg(row_to_json(l.*)) FROM languages l WHERE l.student_id = p_student_id ORDER BY l.is_native DESC, l.language_name),
        'references', (SELECT json_agg(row_to_json(r.*)) FROM references r WHERE r.student_id = p_student_id)
    ) INTO result;

    RETURN result;
END;
$$ LANGUAGE plpgsql;

COMMENT ON TABLE students IS 'Основная информация о студентах';
COMMENT ON TABLE education IS 'Образование студента';
COMMENT ON TABLE work_experience IS 'Опыт работы студента';
COMMENT ON TABLE projects IS 'Проекты студента для портфолио';
COMMENT ON TABLE skills IS 'Навыки студента';
COMMENT ON TABLE certifications IS 'Сертификаты и достижения';
COMMENT ON TABLE languages IS 'Языковые навыки';
COMMENT ON TABLE references IS 'Рекомендации';
