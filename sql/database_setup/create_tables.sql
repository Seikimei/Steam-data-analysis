
-- =========================================
-- STEAM GAMES ANALYSIS
-- PostgreSQL - Database: steam_games
-- =========================================

-- 1. Genres
CREATE TABLE genres (
    genre_id INT NOT NULL,
    genre_name VARCHAR(255) NOT NULL,
    PRIMARY KEY (genre_id)
);


-- 2. Categories
CREATE TABLE categories (
    category_id INT NOT NULL,
    category_name VARCHAR(255) NOT NULL,
    PRIMARY KEY (category_id)
);


-- 3. Games
CREATE TABLE games (
    app_id BIGINT NOT NULL,
    name TEXT NOT NULL,
    release_date DATE,
    estimated_owners VARCHAR(21),
    peak_ccu BIGINT,
    required_age BIGINT,
    price DECIMAL(10,2),
    discount DECIMAL(5,2),
    dlc_count BIGINT,

    about_the_game TEXT,
    supported_languages TEXT,
    full_audio_languages TEXT,
    reviews TEXT,

    header_image VARCHAR(255),
    website VARCHAR(255),
    support_url TEXT,
    support_email VARCHAR(169),

    windows BOOLEAN,
    mac BOOLEAN,
    linux BOOLEAN,

    metacritic_score BIGINT,
    metacritic_url VARCHAR(255),
    user_score BIGINT,
    positive BIGINT,
    negative BIGINT,
    score_rank DOUBLE PRECISION,

    achievements BIGINT,
    recommendations BIGINT,
    notes TEXT,

    average_playtime_forever BIGINT,
    average_playtime_two_weeks BIGINT,
    median_playtime_forever BIGINT,
    median_playtime_two_weeks BIGINT,

    developers TEXT,
    publishers VARCHAR(164),
    categories TEXT,
    genres VARCHAR(236),
    tags TEXT,

    screenshots TEXT,
    movies TEXT,

    initial_price DECIMAL(10,2),
    discount_percent DECIMAL(5,2),
    content_descriptors VARCHAR(9),

    last_updated TIMESTAMP,
    uses_ai VARCHAR(5),
    ai_disclosure TEXT,

    total_reviews BIGINT NOT NULL,
    positive_rate DOUBLE PRECISION,
    is_free BOOLEAN NOT NULL,
    release_year INT NOT NULL,
    estimated_owners_midpoint DOUBLE PRECISION NOT NULL,

    PRIMARY KEY (app_id)
);


-- 4. Game - Genres
CREATE TABLE game_genres (
    app_id BIGINT NOT NULL,
    genre_id INT NOT NULL,

    PRIMARY KEY (app_id, genre_id),

    CONSTRAINT fk_game_genres_game
        FOREIGN KEY (app_id)
        REFERENCES games(app_id),

    CONSTRAINT fk_game_genres_genre
        FOREIGN KEY (genre_id)
        REFERENCES genres(genre_id)
);


-- 5. Game - Categories
CREATE TABLE game_categories (
    app_id BIGINT NOT NULL,
    category_id INT NOT NULL,

    PRIMARY KEY (app_id, category_id),

    CONSTRAINT fk_game_categories_game
        FOREIGN KEY (app_id)
        REFERENCES games(app_id),

    CONSTRAINT fk_game_categories_category
        FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
);


-- =========================================
-- INDEXES
-- =========================================

CREATE INDEX idx_release_year
    ON games(release_year);

CREATE INDEX idx_price
    ON games(price);

CREATE INDEX idx_metacritic_score
    ON games(metacritic_score);

CREATE INDEX idx_positive_rate
    ON games(positive_rate);

CREATE INDEX idx_genre_id
    ON game_genres(genre_id);

CREATE INDEX idx_category_id
    ON game_categories(category_id);
    