CREATE DATABASE IF NOT EXISTS quantification CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE quantification;

CREATE TABLE IF NOT EXISTS stocks (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    symbol VARCHAR(16) NOT NULL UNIQUE,
    exchange VARCHAR(16) NOT NULL,
    name VARCHAR(128) NOT NULL,
    list_date DATE NULL,
    status TINYINT NOT NULL DEFAULT 1,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS sectors (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    sector_code VARCHAR(32) NOT NULL UNIQUE,
    sector_name VARCHAR(128) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS stock_sector_map (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    stock_id BIGINT NOT NULL,
    sector_id BIGINT NOT NULL,
    weight DECIMAL(8,4) NOT NULL DEFAULT 1.0000,
    UNIQUE KEY uk_stock_sector (stock_id, sector_id),
    CONSTRAINT fk_ssm_stock FOREIGN KEY (stock_id) REFERENCES stocks(id),
    CONSTRAINT fk_ssm_sector FOREIGN KEY (sector_id) REFERENCES sectors(id)
);

CREATE TABLE IF NOT EXISTS price_daily (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    stock_id BIGINT NOT NULL,
    trade_date DATE NOT NULL,
    open DECIMAL(18,4) NOT NULL,
    high DECIMAL(18,4) NOT NULL,
    low DECIMAL(18,4) NOT NULL,
    close DECIMAL(18,4) NOT NULL,
    volume BIGINT NOT NULL,
    turnover DECIMAL(22,4) NULL,
    adj_factor DECIMAL(18,8) NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uk_stock_date (stock_id, trade_date),
    KEY idx_trade_date (trade_date),
    CONSTRAINT fk_price_stock FOREIGN KEY (stock_id) REFERENCES stocks(id)
);

CREATE TABLE IF NOT EXISTS tech_indicator_daily (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    stock_id BIGINT NOT NULL,
    trade_date DATE NOT NULL,
    ma5 DECIMAL(18,6) NULL,
    ma10 DECIMAL(18,6) NULL,
    ma20 DECIMAL(18,6) NULL,
    ma60 DECIMAL(18,6) NULL,
    macd DECIMAL(18,6) NULL,
    macd_signal DECIMAL(18,6) NULL,
    macd_hist DECIMAL(18,6) NULL,
    rsi14 DECIMAL(18,6) NULL,
    atr14 DECIMAL(18,6) NULL,
    boll_up DECIMAL(18,6) NULL,
    boll_mid DECIMAL(18,6) NULL,
    boll_low DECIMAL(18,6) NULL,
    support_level DECIMAL(18,6) NULL,
    resistance_level DECIMAL(18,6) NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uk_indicator_stock_date (stock_id, trade_date),
    KEY idx_indicator_trade_date (trade_date),
    CONSTRAINT fk_indicator_stock FOREIGN KEY (stock_id) REFERENCES stocks(id)
);

CREATE TABLE IF NOT EXISTS signal_daily (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    stock_id BIGINT NOT NULL,
    trade_date DATE NOT NULL,
    signal_type ENUM('BUY', 'SELL', 'HOLD') NOT NULL,
    signal_strength DECIMAL(6,3) NOT NULL,
    reason JSON NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uk_signal_stock_date (stock_id, trade_date),
    KEY idx_signal_type_date (signal_type, trade_date),
    CONSTRAINT fk_signal_stock FOREIGN KEY (stock_id) REFERENCES stocks(id)
);

CREATE TABLE IF NOT EXISTS news_item (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    source VARCHAR(64) NOT NULL,
    title VARCHAR(512) NOT NULL,
    content MEDIUMTEXT NULL,
    published_at DATETIME NOT NULL,
    related_type ENUM('STOCK', 'SECTOR', 'MARKET') NOT NULL,
    sentiment_score DECIMAL(6,3) NULL,
    url VARCHAR(1024) NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    KEY idx_news_pub (published_at),
    KEY idx_news_related_type (related_type)
);

CREATE TABLE IF NOT EXISTS stock_news_map (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    stock_id BIGINT NOT NULL,
    news_id BIGINT NOT NULL,
    relevance_score DECIMAL(6,3) NOT NULL DEFAULT 0.000,
    UNIQUE KEY uk_stock_news (stock_id, news_id),
    CONSTRAINT fk_snm_stock FOREIGN KEY (stock_id) REFERENCES stocks(id),
    CONSTRAINT fk_snm_news FOREIGN KEY (news_id) REFERENCES news_item(id)
);

CREATE TABLE IF NOT EXISTS risk_score_daily (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    stock_id BIGINT NOT NULL,
    trade_date DATE NOT NULL,
    total_score DECIMAL(6,3) NOT NULL,
    market_risk DECIMAL(6,3) NOT NULL,
    technical_risk DECIMAL(6,3) NOT NULL,
    sentiment_risk DECIMAL(6,3) NOT NULL,
    liquidity_risk DECIMAL(6,3) NOT NULL,
    confidence DECIMAL(6,3) NOT NULL DEFAULT 0.500,
    reason JSON NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uk_risk_stock_date (stock_id, trade_date),
    KEY idx_risk_trade_date (trade_date),
    CONSTRAINT fk_risk_stock FOREIGN KEY (stock_id) REFERENCES stocks(id)
);

CREATE TABLE IF NOT EXISTS task_run_log (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    task_name VARCHAR(128) NOT NULL,
    run_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status ENUM('SUCCESS', 'FAILED') NOT NULL,
    detail TEXT NULL,
    duration_ms BIGINT NULL,
    KEY idx_task_run (task_name, run_at)
);
