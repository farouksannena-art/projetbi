SELECT
    "ID" AS source_customer_id,

    COALESCE("MntWines", 0)
    + COALESCE("MntFruits", 0)
    + COALESCE("MntMeatProducts", 0)
    + COALESCE("MntFishProducts", 0)
    + COALESCE("MntSweetProducts", 0)
    + COALESCE("MntGoldProds", 0)
        AS total_customer_spending,

    COALESCE("NumDealsPurchases", 0)
    + COALESCE("NumWebPurchases", 0)
    + COALESCE("NumCatalogPurchases", 0)
    + COALESCE("NumStorePurchases", 0)
        AS total_purchases,

    CASE
        WHEN (
            COALESCE("NumDealsPurchases", 0)
            + COALESCE("NumWebPurchases", 0)
            + COALESCE("NumCatalogPurchases", 0)
            + COALESCE("NumStorePurchases", 0)
        ) = 0 THEN 0

        ELSE
            COALESCE("NumDealsPurchases", 0) * 100.0
            / (
                COALESCE("NumDealsPurchases", 0)
                + COALESCE("NumWebPurchases", 0)
                + COALESCE("NumCatalogPurchases", 0)
                + COALESCE("NumStorePurchases", 0)
            )
    END AS dsr

FROM cleaned.marketing_campaign_cleaned;