#!/bin/bash

# Student Portfolio System Installation Script
# Скрипт установки системы портфолио студента

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}====================================${NC}"
echo -e "${GREEN}Student Portfolio System Installer${NC}"
echo -e "${GREEN}Установка системы портфолио студента${NC}"
echo -e "${GREEN}====================================${NC}"
echo ""

# Check if PostgreSQL is installed
if ! command -v psql &> /dev/null; then
    echo -e "${RED}Error: PostgreSQL is not installed${NC}"
    echo -e "${RED}Ошибка: PostgreSQL не установлен${NC}"
    exit 1
fi

# Get database connection details
echo -e "${YELLOW}Enter database connection details:${NC}"
echo -e "${YELLOW}Введите данные для подключения к БД:${NC}"
echo ""

read -p "Database name (default: student_portfolio): " DB_NAME
DB_NAME=${DB_NAME:-student_portfolio}

read -p "Database user (default: postgres): " DB_USER
DB_USER=${DB_USER:-postgres}

read -p "Database host (default: localhost): " DB_HOST
DB_HOST=${DB_HOST:-localhost}

read -p "Database port (default: 5432): " DB_PORT
DB_PORT=${DB_PORT:-5432}

echo ""
echo -e "${YELLOW}Create new database? (y/n, default: y): ${NC}"
read -p "" CREATE_DB
CREATE_DB=${CREATE_DB:-y}

echo ""
echo -e "${YELLOW}Load sample data? (y/n, default: y): ${NC}"
read -p "" LOAD_SAMPLE
LOAD_SAMPLE=${LOAD_SAMPLE:-y}

echo ""
echo -e "${GREEN}Starting installation...${NC}"
echo -e "${GREEN}Начинаем установку...${NC}"
echo ""

# Create database if requested
if [ "$CREATE_DB" = "y" ] || [ "$CREATE_DB" = "Y" ]; then
    echo -e "${YELLOW}Creating database ${DB_NAME}...${NC}"
    psql -h $DB_HOST -p $DB_PORT -U $DB_USER -c "CREATE DATABASE ${DB_NAME};" 2>/dev/null || echo -e "${YELLOW}Database already exists, continuing...${NC}"
fi

# Install schema
echo -e "${YELLOW}Installing schema...${NC}"
echo -e "${YELLOW}Установка схемы БД...${NC}"
psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -f schema.sql

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Schema installed successfully${NC}"
    echo -e "${GREEN}✓ Схема установлена успешно${NC}"
else
    echo -e "${RED}✗ Schema installation failed${NC}"
    echo -e "${RED}✗ Ошибка установки схемы${NC}"
    exit 1
fi

# Load sample data if requested
if [ "$LOAD_SAMPLE" = "y" ] || [ "$LOAD_SAMPLE" = "Y" ]; then
    echo ""
    echo -e "${YELLOW}Loading sample data...${NC}"
    echo -e "${YELLOW}Загрузка примеров данных...${NC}"
    psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -f sample_data.sql

    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✓ Sample data loaded successfully${NC}"
        echo -e "${GREEN}✓ Примеры данных загружены успешно${NC}"
    else
        echo -e "${RED}✗ Sample data loading failed${NC}"
        echo -e "${RED}✗ Ошибка загрузки примеров${NC}"
        exit 1
    fi
fi

echo ""
echo -e "${GREEN}====================================${NC}"
echo -e "${GREEN}Installation completed successfully!${NC}"
echo -e "${GREEN}Установка завершена успешно!${NC}"
echo -e "${GREEN}====================================${NC}"
echo ""
echo -e "${YELLOW}Connection details:${NC}"
echo -e "  Database: ${DB_NAME}"
echo -e "  Host: ${DB_HOST}"
echo -e "  Port: ${DB_PORT}"
echo -e "  User: ${DB_USER}"
echo ""
echo -e "${YELLOW}Quick start:${NC}"
echo -e "  psql -h ${DB_HOST} -p ${DB_PORT} -U ${DB_USER} -d ${DB_NAME}"
echo ""
echo -e "${YELLOW}Try these queries:${NC}"
echo -e "  SELECT * FROM v_student_portfolio;"
echo -e "  SELECT get_student_profile('550e8400-e29b-41d4-a716-446655440001'::uuid);"
echo ""
echo -e "${GREEN}Happy coding! Удачи!${NC}"
