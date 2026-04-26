## ⚙️ How to Run This Project

1. Download the dataset file (`bank_churn.csv`)

2. Open MySQL Workbench and create a new database:

   ```sql
   CREATE DATABASE bank_churn_db;
   USE bank_churn_db;
   ```

3. Import the dataset directly using the **Table Data Import Wizard**:

   * Right-click on the database
   * Select **Table Data Import Wizard**
   * Choose the dataset file
   * Follow the steps to import
4. Open the `analysis.sql` file
5. Run the queries to reproduce the analysis

📊 Key Insights
• Germany has the highest churn rate (~32%) compared to France and Spain (~16%)
• Senior customers (50+) show significantly higher churn rates
• Customers with only 1 product have the highest churn (~50%+)
• Customers with 2 products show the lowest churn (strong retention segment)
• Inactive customers churn at a much higher rate than active customers
• High balance alone does not ensure retention — inactive high-value customers are at risk
📈RECOMMENDATIONS
• Focus retention strategies on high-risk regions like Germany
• Target inactive customers with engagement campaigns and personalized offers
• Increase product adoption (cross-selling) to strengthen customer relationships
• Encourage customers to move from 1 product → 2 products (optimal retention zone)
• Design simplified and user-friendly services for senior customers
• Monitor high-value inactive customers closely to prevent revenue loss
