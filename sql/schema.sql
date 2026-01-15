CREATE DATABASE saas_churn_db;
USE saas_churn_db;

CREATE OR REPLACE VIEW v_saas_churn_master AS
SELECT 
    a.account_id,
    a.account_name,
    a.industry,
    a.country,
    a.plan_tier AS account_plan,
    a.seats AS account_seats,
    a.is_trial AS account_is_trial,
    
    -- Μετατροπή ημερομηνίας εγγραφής
    STR_TO_DATE(a.signup_date, '%Y-%m-%d') AS signup_date,
    
    -- tenure, how many months since signup
    TIMESTAMPDIFF(MONTH, STR_TO_DATE(a.signup_date, '%Y-%m-%d'), CURRENT_DATE()) AS tenure_months,
    
    s.subscription_id,
    s.mrr_amount,
    s.arr_amount,
    s.billing_frequency,
    s.auto_renew_flag,
    s.upgrade_flag,
    s.downgrade_flag,
    
    -- churn flag 1-0 for py
    CASE 
        WHEN a.churn_flag = 'true' OR a.churn_flag = '1' OR s.churn_flag = 'true' OR s.churn_flag = '1' THEN 1
        ELSE 0 
    END AS churn_status

FROM accounts a
LEFT JOIN subscriptions s ON a.account_id = s.account_id;


CREATE OR REPLACE VIEW v_b2b_customer_segments AS
SELECT 
    account_id,
    account_name,
    industry,
    mrr_amount,
    tenure_months,
    churn_status,
    
    CASE 
        -- 1.  Already Lost
        WHEN churn_status = 1 THEN 'Lost Client'
        
        -- 2. Champions: big MRR, many seats, annual contract,  auto-renew, no downgrade
        WHEN churn_status = 0 
             AND billing_frequency = 'annual' 
             AND account_seats >= 10 
             AND downgrade_flag = 'false' THEN 'Champions (Good Customers)'
             
        -- 3. High Risk: monthly contract,  downgrade , no auto-renew
        WHEN churn_status = 0 
             AND (billing_frequency = 'monthly' AND (downgrade_flag = 'true' OR auto_renew_flag = 'false')) THEN 'High Risk to Churn'
             
        -- 4. Uncertain: new contracts ( under 3 months) or trial accounts
        WHEN churn_status = 0 
             AND (tenure_months <= 3 OR account_is_trial = 'true') THEN 'Uncertain (New/Trial)'
             
        -- 5. all stable accounts
        ELSE 'Stable Accounts'
    END AS business_segment_status

FROM v_saas_churn_master;


SELECT business_segment_status, COUNT(*), SUM(mrr_amount) as total_mrr
FROM v_b2b_customer_segments
GROUP BY business_segment_status;


