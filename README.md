# Revenue-Decline-Root-Cause-Analysis-SQL
End-to-end revenue decline investigation using T-SQL and AdventureWorksDW, featuring revenue attribution, product mix analysis, data quality assessment and evidence-based business recommendations.

Project Overview

This project demonstrates an end-to-end business investigation using SQL Server and the AdventureWorks Data Warehouse.

The objective was to investigate a significant quarterly revenue decline, identify its primary drivers, quantify the contribution of individual product categories and models, assess data quality, and provide actionable business recommendations.

Rather than relying solely on high-level performance indicators, the analysis follows a structured diagnostic approach, progressively drilling down from overall revenue performance to individual product models.

Business Problem

Management observed a decline in revenue and requested an investigation to determine:

Whether the reported decline represented a genuine business performance issue.

Which revenue drivers were responsible for the decline.

Which product categories, subcategories and models contributed most to the decline.

Whether changes in sales volume, pricing, discounts or product mix explained the decline.

What actions management should consider.

Tools and Technologies

Microsoft SQL Server

SQL Server Management Studio (SSMS)

T-SQL

AdventureWorks Data Warehouse

GitHub

Dataset

The analysis focuses on recorded internet sales using the following tables:

Table

Purpose

FactInternetSales

Sales transactions, revenue, order quantities and discounts

DimProduct

Product details, model information and lifecycle dates

DimProductSubcategory

Product subcategory classification

DimProductCategory

Product category classification

Analytical Methodology

Quarterly revenue performance analysis.

Reporting-period completeness assessment.

Revenue driver analysis using order volume, average order value, average selling price and units per order.

Product category revenue contribution analysis.

Product subcategory revenue decline attribution.

Product-level pricing and discount analysis.

Product model revenue decline attribution.

Product lifecycle and sales history investigation.

Product master data quality assessment.

Business recommendations.

Key Findings

Revenue declined by 32.50% between Q4 2011 and Q1 2012, representing a net revenue loss of approximately 662,344.

Despite an 11.21% increase in order volume, average order value declined by 39.30%.

Road Bikes accounted for 83.49% of the overall revenue decline, while Mountain Bikes accounted for the remaining 16.51%.

Product-level investigation identified two premium bike models, Road-150 and Mountain-100, that stopped recording internet sales on December 28, 2011.

Lower-priced models began recording sales the following day. Growth from the remaining models offset approximately 65.79% of the revenue lost from the two premium models but was insufficient to prevent the overall decline.

The primary identified revenue driver was therefore an unfavourable short-term shift in the product mix.

Data Quality Findings

An assessment of the product dimension identified:

606 total product records.

200 records with populated EndDate values.

406 records without EndDate values.

200 records where EndDate preceded StartDate.

33.00% of all product records contained invalid date sequences.

100% of records with populated EndDate values contained invalid date sequences.

These inconsistencies limit the reliability of the product dimension for validating historical product lifecycle transitions.

SQL Techniques Demonstrated

Common Table Expressions (CTEs)

INNER JOINs

Conditional aggregation

Window functions

LAG()

SUM() OVER()

PARTITION BY

DATEPART()

Date-range filtering

NULLIF()

COUNT(DISTINCT)

Revenue attribution

Data quality validation

Reconciliation of analytical results

Business Recommendations

Validate the reasons behind the observed product model transition.

Investigate historical product availability and potential supply constraints.

Evaluate the profitability of the changing product portfolio.

Monitor revenue concentration, average selling price and product mix.

Resolve product master data inconsistencies.

Implement reporting-period completeness checks.

Limitations

The investigation is limited to recorded internet sales and does not establish performance across all sales channels.

The absence of recorded sales does not independently confirm that a product was discontinued.

Inventory availability, supplier information, product strategy and profitability were not established within the scope of this investigation.

The latest quarter, Q1 2014, was excluded from direct full-quarter comparisons because its observed sales date range ended on January 28.

Conclusion

The investigation demonstrates how structured SQL analysis can move beyond identifying a revenue decline to quantifying its underlying commercial drivers.

The findings identify a product mix shift as the primary driver of the short-term revenue decline while highlighting the additional business information required to confirm its underlying cause.
