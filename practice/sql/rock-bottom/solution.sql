WITH service_min AS (
    SELECT
        svc_name,
        MIN(uptime) AS min_uptime
    FROM svc_health
    GROUP BY svc_name
),
threshold AS (
    SELECT min_uptime
    FROM service_min
    ORDER BY min_uptime ASC
    LIMIT 1 OFFSET 9
)
SELECT
    sm.svc_name,
    sm.min_uptime
FROM service_min sm
JOIN threshold th ON sm.min_uptime <= th.min_uptime
ORDER BY sm.min_uptime ASC;
