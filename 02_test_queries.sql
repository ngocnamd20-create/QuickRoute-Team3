USE quickroute_db;

-- Q1
SELECT p.Parcel_ID,p.Current_Status,d.Depot_Name FROM PARCEL p LEFT JOIN DEPOT d ON p.Current_Depot_ID=d.Depot_ID ORDER BY p.Parcel_ID;

-- Q2
SELECT t.Parcel_ID,a.Depot_Name AS From_Depot,b.Depot_Name AS To_Depot,t.Transfer_DateTime FROM DEPOT_TRANSFER t JOIN DEPOT a ON t.From_Depot_ID=a.Depot_ID JOIN DEPOT b ON t.To_Depot_ID=b.Depot_ID WHERE t.Parcel_ID=2 ORDER BY t.Transfer_DateTime,t.Transfer_ID;

-- Q3
SELECT p.Parcel_ID,COUNT(a.Attempt_ID) AS Attempts,SUM(CASE WHEN a.Result='FAILED' THEN 1 ELSE 0 END) AS Failures FROM PARCEL p LEFT JOIN DELIVERY_ATTEMPT a ON a.Parcel_ID=p.Parcel_ID GROUP BY p.Parcel_ID ORDER BY p.Parcel_ID;

-- Q4
SELECT Status,Changed_DateTime FROM PARCEL_STATUS_HISTORY WHERE Parcel_ID=1 ORDER BY Changed_DateTime,History_ID;

-- Q5
SELECT a.Assignment_ID,d.Driver_Name,v.License_Plate,r.Route_Name,a.Assignment_Date FROM ROUTE_ASSIGNMENT a JOIN DRIVER d ON a.Driver_ID=d.Driver_ID JOIN VAN v ON a.Van_ID=v.Van_ID JOIN ROUTE r ON a.Route_ID=r.Route_ID ORDER BY a.Assignment_ID;
