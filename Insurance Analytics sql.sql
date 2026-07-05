CREATE DATABASE  insurance_analytics;
USE insurance_analytics;
CREATE TABLE underwriting_portfolio (
    customer_id VARCHAR(50) PRIMARY KEY,
    state VARCHAR(50),
    coverage VARCHAR(20),
    employment_status VARCHAR(20),
    monthly_premium INT,
    total_claim DECIMAL(10,2),
    vehicle_class VARCHAR(30),
    vehicle_size VARCHAR(20),
    annual_loss_ratio DECIMAL(5,2)
);
INSERT INTO underwriting_portfolio VALUES
('BU79786', 'Washington', 'Basic', 'Employed', 69, 384.81, 'Four-Door Car', 'Medsize', 46.47),
('QZ44356', 'Arizona', 'Extended', 'Unemployed', 94, 1131.46, 'Four-Door Car', 'Medsize', 100.31),
('AI49188', 'Nevada', 'Premium', 'Employed', 108, 566.47, 'Two-Door Car', 'Medsize', 43.71),
('WW63253', 'California', 'Basic', 'Unemployed', 106, 529.88, 'SUV', 'Medsize', 41.66),
('HB64268', 'Washington', 'Basic', 'Employed', 73, 138.13, 'Four-Door Car', 'Medsize', 15.77);
SELECT 
    vehicle_class,
    COUNT(*) AS total_policies,
    ROUND(AVG(annual_loss_ratio), 2) AS avg_loss_ratio
FROM underwriting_portfolio
GROUP BY vehicle_class
ORDER BY avg_loss_ratio DESC;
TRUNCATE TABLE underwriting_portfolio;
INSERT INTO underwriting_portfolio (customer_id, state, coverage, employment_status, monthly_premium, total_claim, vehicle_class, vehicle_size, annual_loss_ratio) VALUES
('BU79786', 'Washington', 'Basic', 'Employed', 69, 384.81, 'Four-Door Car', 'Medsize', 37.27),
('QZ44356', 'Arizona', 'Extended', 'Unemployed', 94, 1131.46, 'Four-Door Car', 'Medsize', 44.56),
('AI49188', 'Nevada', 'Premium', 'Employed', 108, 566.47, 'Two-Door Car', 'Medsize', 38.10),
('WW63253', 'California', 'Basic', 'Unemployed', 106, 529.88, 'SUV', 'Medsize', 40.94),
('HB64268', 'Washington', 'Basic', 'Employed', 73, 138.13, 'Four-Door Car', 'Medsize', 35.21),
('SR12407', 'Arizona', 'Basic', 'Employed', 104, 499.20, 'Luxury Car', 'Medsize', 46.57),
('KA46890', 'California', 'Premium', 'Employed', 132, 633.60, 'Sports Car', 'Large', 60.00),
('RE76341', 'Nevada', 'Extended', 'Unemployed', 85, 408.00, 'SUV', 'Small', 33.66),
('EO52341', 'Oregon', 'Basic', 'Employed', 67, 321.60, 'Two-Door Car', 'Small', 46.44),
('TR88320', 'Washington', 'Extended', 'Employed', 115, 552.00, 'Luxury SUV', 'Medsize', 41.79);
SELECT 
    coverage,
    vehicle_class,
    COUNT(*) AS total_policies,
    ROUND(AVG(monthly_premium), 2) AS avg_premium,
    ROUND(AVG(total_claim), 2) AS avg_claim,
    ROUND(AVG(annual_loss_ratio), 2) AS portfolio_loss_ratio
FROM underwriting_portfolio
GROUP BY coverage, vehicle_class
ORDER BY portfolio_loss_ratio DESC;
SELECT 
    customer_id,
    vehicle_class,
    annual_loss_ratio,
    CASE 
        WHEN annual_loss_ratio > 50.00 THEN 'CRITICAL RISK'
        WHEN annual_loss_ratio BETWEEN 40.00 AND 50.00 THEN 'MONITOR'
        ELSE 'ACCEPTABLE'
    END AS risk_segment
FROM underwriting_portfolio
ORDER BY annual_loss_ratio DESC;
SELECT 
    vehicle_class,
    ROUND(AVG(annual_loss_ratio), 2) AS avg_loss_ratio
FROM underwriting_portfolio
GROUP BY vehicle_class
HAVING AVG(annual_loss_ratio) > 40.00;
SELECT 
    state,
    vehicle_class,
    total_claim,
    RANK() OVER (PARTITION BY state ORDER BY total_claim DESC) AS claim_rank
FROM underwriting_portfolio;