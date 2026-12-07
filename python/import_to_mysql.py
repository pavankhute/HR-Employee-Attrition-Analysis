import pandas as pd
import mysql.connector
from pathlib import Path
from getpass import getpass

# ---------------------------------------
# 1. READ THE CLEANED CSV FILE
# ---------------------------------------

project_folder = Path(__file__).resolve().parent.parent

csv_path = (
    project_folder
    / "dataset"
    / "HR_Employee_Attrition_Cleaned.csv"
)

df = pd.read_csv(csv_path)

print("CSV loaded successfully!")
print("Dataset shape:", df.shape)

# ---------------------------------------
# 2. CONNECT TO MYSQL SERVER
# ---------------------------------------

password = getpass("Enter your MySQL root password: ")

connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password=password
)

cursor = connection.cursor()

print("Connected to MySQL Server!")

# ---------------------------------------
# 3. CREATE DATABASE
# ---------------------------------------

cursor.execute(
    "CREATE DATABASE IF NOT EXISTS hr_analytics"
)

cursor.execute("USE hr_analytics")

# ---------------------------------------
# 4. CREATE TABLE
# ---------------------------------------

create_table_query = """
CREATE TABLE IF NOT EXISTS hr_employee_attrition (

    Age INT,
    Attrition VARCHAR(10),
    BusinessTravel VARCHAR(50),
    DailyRate INT,
    Department VARCHAR(100),
    DistanceFromHome INT,
    Education INT,
    EducationField VARCHAR(100),
    EmployeeNumber INT PRIMARY KEY,
    EnvironmentSatisfaction INT,
    Gender VARCHAR(20),
    HourlyRate INT,
    JobInvolvement INT,
    JobLevel INT,
    JobRole VARCHAR(100),
    JobSatisfaction INT,
    MaritalStatus VARCHAR(30),
    MonthlyIncome INT,
    MonthlyRate INT,
    NumCompaniesWorked INT,
    OverTime VARCHAR(10),
    PercentSalaryHike INT,
    PerformanceRating INT,
    RelationshipSatisfaction INT,
    StockOptionLevel INT,
    TotalWorkingYears INT,
    TrainingTimesLastYear INT,
    WorkLifeBalance INT,
    YearsAtCompany INT,
    YearsInCurrentRole INT,
    YearsSinceLastPromotion INT,
    YearsWithCurrManager INT,
    AgeGroup VARCHAR(20),
    TenureGroup VARCHAR(30),
    AttritionFlag TINYINT,
    IncomeGroup VARCHAR(30)

)
"""

cursor.execute(create_table_query)

print("Table created or already exists!")

# ---------------------------------------
# 5. PREPARE DATA FOR MYSQL
# ---------------------------------------

columns = list(df.columns)

column_names = ", ".join(
    f"`{column}`" for column in columns
)

placeholders = ", ".join(["%s"] * len(columns))

insert_query = f"""
INSERT INTO hr_employee_attrition
({column_names})
VALUES ({placeholders})
"""

# Convert pandas missing values and NumPy values
# into Python values accepted by MySQL.

records = []

for row in df.itertuples(index=False, name=None):
    clean_row = []

    for value in row:
        if pd.isna(value):
            clean_row.append(None)
        elif hasattr(value, "item"):
            clean_row.append(value.item())
        else:
            clean_row.append(value)

    records.append(tuple(clean_row))

# ---------------------------------------
# 6. IMPORT DATA INTO MYSQL
# ---------------------------------------

# Clear previous records so the script can be
# safely rerun for this dataset.

cursor.execute("DELETE FROM hr_employee_attrition")

batch_size = 500

for start in range(0, len(records), batch_size):
    batch = records[start:start + batch_size]
    cursor.executemany(insert_query, batch)

connection.commit()

print("Data imported successfully!")

# ---------------------------------------
# 7. VERIFY IMPORTED DATA
# ---------------------------------------

cursor.execute("""
    SELECT
        COUNT(*),
        SUM(AttritionFlag),
        ROUND(AVG(AttritionFlag) * 100, 2)
    FROM hr_employee_attrition
""")

result = cursor.fetchone()

print("\n----- IMPORT SUMMARY -----")
print("Total employees:", result[0])
print("Employees left:", result[1])
print("Attrition rate:", str(result[2]) + "%")

# ---------------------------------------
# 8. CLOSE CONNECTION
# ---------------------------------------

cursor.close()
connection.close()

print("\nMySQL connection closed.")
