
With QurterlyRevenue as   --calculate quarterly revenue to see if there is an actual decline
	(
	Select Datepart(Year, OrderDate) AS OrderYear,
		Datepart(Quarter, OrderDate) AS OrderQuarter,
		Sum(SalesAmount) as TotalRevenue
	From FactInternetSales
	Group by Datepart(Year, OrderDate),
		Datepart(Quarter, OrderDate) 
	
		) ,
	ChangeinRevenuePerQurter as  --change in quarterly revenue to identify decline
	 (
	   Select *,
	   LAG(TotalRevenue) OVER (Order by OrderYear,OrderQuarter ) AS LastQurterRevenue
	   from QurterlyRevenue

	  )
	  Select OrderYear,
			 OrderQuarter,
			 TotalRevenue,
			 LastQurterRevenue,
			 ((TotalRevenue-LastQurterRevenue)*100.0/nullif(LastQurterRevenue,0)) as RevenueChange
		From ChangeinRevenuePerQurter
			Order by OrderYear,
					OrderQuarter


--###Consolidated quarterly performance analysis
WITH Quarterly_performance_analysis as
(
	SELECT DATEPART(YEAR, Cast(OrderDate as Date)) as OrderYear,
			DATEPART(QUARTER, Cast(OrderDate as Date)) as OrderQuarter,
			Count(Distinct SalesOrderNumber) as NumberOFSalesOrder,
			sum(OrderQuantity) as QuantitySold,
			sum(SalesAmount) as Revenue, 
			sum(SalesAmount)/nullif(sum(OrderQuantity),0) as AverageSellingPrice,
			sum(SalesAmount)/nullif (Count(Distinct SalesOrderNumber), 0) as AverageOrderValue,
			CAST(sum(OrderQuantity) AS Decimal(18,2))/NULLIF(Count(Distinct SalesOrderNumber), 0) as UnitsPerTransaction
	FROM FactInternetSales
	where DATEPART(YEAR, Cast(OrderDate as Date)) in ('2011', '2012', '2013' )  ---OR WHERE OrderDate >= '20110101' AND OrderDate < '20140101'
	GROUP BY DATEPART(YEAR, Cast(OrderDate as Date)),
			DATEPART(QUARTER, Cast(OrderDate as Date)) 
	--Order BY OrderYear,
		--	OrderQuarter;
), PreviousQuarterPerformance as
(
	SELECT *,
		LAG(QuantitySold) OVER (ORDER BY OrderYear,OrderQuarter) as Previous_QuantitySold,
		LAG(Revenue) OVER (ORDER BY OrderYear,OrderQuarter) as Previous_Revenue,
		LAG(AverageSellingPrice) OVER (ORDER BY OrderYear,OrderQuarter) as Previous_AverageSellingPrice,
		LAG(AverageOrderValue) OVER (ORDER BY OrderYear,OrderQuarter) as Previous_AverageOrderValue,
		LAG(NumberOFSalesOrder) OVER (ORDER BY OrderYear,OrderQuarter) as Previous_NumberOfSalesOrder,
		LAG(UnitsPerTransaction) OVER (ORDER BY OrderYear,OrderQuarter) as Previous_UnitsPerTransaction
	From Quarterly_performance_analysis
)
	SELECT OrderYear,
		OrderQuarter,
		NumberOFSalesOrder,
		Previous_NumberOfSalesOrder,
		(NumberOFSalesOrder - Previous_NumberOfSalesOrder) AS Change_in_NumberOfSales,
		(NumberOFSalesOrder - Previous_NumberOfSalesOrder)*100.0/nullif(Previous_NumberOfSalesOrder, 0)  AS PercentageChange_in_NumberOfSales,
		QuantitySold,
		Previous_QuantitySold,
		(QuantitySold - Previous_QuantitySold) AS Change_in_QuantitySold,
		(QuantitySold - Previous_QuantitySold)*100.0/nullif(Previous_QuantitySold, 0)  AS PercentageChange_in_QuantitySold,
		Revenue,
		Previous_Revenue,
		(Revenue - Previous_Revenue) AS Change_in_Revenue,
		(Revenue - Previous_Revenue)*100.0/nullif(Previous_Revenue, 0)  AS PercentageChange_in_Revenue,
		AverageSellingPrice,
		Previous_AverageSellingPrice,
		(AverageSellingPrice - Previous_AverageSellingPrice) AS Change_in_AverageSellingPrice,
		(AverageSellingPrice - Previous_AverageSellingPrice)*100.0/nullif(Previous_AverageSellingPrice, 0)  AS PercentageChange_in_AverageSellingPrice,
		AverageOrderValue,
		Previous_AverageOrderValue,
		(AverageOrderValue - Previous_AverageOrderValue) AS Change_in_AverageOrderValue,
		(AverageOrderValue - Previous_AverageOrderValue)*100.0/nullif(Previous_AverageOrderValue, 0)  AS PercentageChange_in_AverageOrderValue,
		UnitsPerTransaction,
		Previous_UnitsPerTransaction,
		(UnitsPerTransaction - Previous_UnitsPerTransaction) AS Change_in_UnitsPerTransaction,
		(UnitsPerTransaction - Previous_UnitsPerTransaction)*100.0/nullif(Previous_UnitsPerTransaction, 0)  AS PercentageChange_in_UnitsPerTransaction
	FROM PreviousQuarterPerformance
	Order By OrderYear,
			OrderQuarter;
