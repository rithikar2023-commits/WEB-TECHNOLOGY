<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" indent="yes" encoding="UTF-8"/>

    <xsl:template match="/">
        <html>
            <head>
                <title>Employee Information System</title>
                <style>
                    body {
                        font-family: Arial, sans-serif;
                        background-color: #f5f5f5;
                        margin: 20px;
                    }
                    h1 {
                        color: #333;
                        text-align: center;
                        border-bottom: 3px solid #4CAF50;
                        padding-bottom: 15px;
                    }
                    .subtitle {
                        text-align: center;
                        color: #666;
                        margin-bottom: 30px;
                    }
                    .table-title {
                        text-align: center;
                        color: #333;
                        margin: 30px auto 15px auto;
                        padding: 10px;
                        max-width: 600px;
                        border-radius: 5px;
                    }
                    .title-high {
                        background-color: #c8e6c9;
                        border-left: 5px solid #4CAF50;
                    }
                    .title-low {
                        background-color: #ffcdd2;
                        border-left: 5px solid #f44336;
                    }
                    table {
                        width: 100%;
                        max-width: 900px;
                        margin: 0 auto 20px auto;
                        border-collapse: collapse;
                        background-color: white;
                        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
                    }
                    th {
                        padding: 15px;
                        text-align: left;
                        font-weight: bold;
                    }
                    .table-high th {
                        background-color: #4CAF50;
                        color: white;
                    }
                    .table-low th {
                        background-color: #f44336;
                        color: white;
                    }
                    td {
                        padding: 12px 15px;
                        border-bottom: 1px solid #ddd;
                    }
                    tr:hover {
                        background-color: #f5f5f5;
                    }
                    .salary {
                        font-weight: bold;
                    }
                    .table-high .salary {
                        color: #2E7D32;
                    }
                    .table-low .salary {
                        color: #c62828;
                    }
                    .summary {
                        text-align: center;
                        background: white;
                        padding: 20px;
                        max-width: 600px;
                        margin: 40px auto;
                        border-radius: 8px;
                        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
                    }
                </style>
            </head>
            <body>
                <h1>Employee Information System</h1>
                <p class="subtitle">Employee Details by Salary Range</p>

                <!-- Table 1: Salary >= 100000 -->
                <h2 class="table-title title-high">Employees Earning Above or Equal to Rs. 1,00,000 per Month</h2>
                <table class="table-high">
                    <thead>
                        <tr>
                            <th>Employee ID</th>
                            <th>Name</th>
                            <th>Department</th>
                            <th>Designation</th>
                            <th>Salary (Rs.)</th>
                            <th>Email</th>
                        </tr>
                    </thead>
                    <tbody>
                        <xsl:for-each select="employees/employee[salary &gt;= 100000]">
                            <xsl:sort select="salary" data-type="number" order="descending"/>
                            <tr>
                                <td><xsl:value-of select="emp_id"/></td>
                                <td><xsl:value-of select="name"/></td>
                                <td><xsl:value-of select="department"/></td>
                                <td><xsl:value-of select="designation"/></td>
                                <td class="salary"><xsl:value-of select="format-number(salary, '#,##0')"/></td>
                                <td><xsl:value-of select="email"/></td>
                            </tr>
                        </xsl:for-each>
                    </tbody>
                </table>

                <!-- Table 2: Salary < 100000 -->
                <h2 class="table-title title-low">Employees Earning Below Rs. 1,00,000 per Month</h2>
                <table class="table-low">
                    <thead>
                        <tr>
                            <th>Employee ID</th>
                            <th>Name</th>
                            <th>Department</th>
                            <th>Designation</th>
                            <th>Salary (Rs.)</th>
                            <th>Email</th>
                        </tr>
                    </thead>
                    <tbody>
                        <xsl:for-each select="employees/employee[salary &lt; 100000]">
                            <xsl:sort select="salary" data-type="number" order="descending"/>
                            <tr>
                                <td><xsl:value-of select="emp_id"/></td>
                                <td><xsl:value-of select="name"/></td>
                                <td><xsl:value-of select="department"/></td>
                                <td><xsl:value-of select="designation"/></td>
                                <td class="salary"><xsl:value-of select="format-number(salary, '#,##0')"/></td>
                                <td><xsl:value-of select="email"/></td>
                            </tr>
                        </xsl:for-each>
                    </tbody>
                </table>

                <!-- Summary -->
                <div class="summary">
                    <h3>Summary</h3>
                    <p><strong>Total Employees:</strong> <xsl:value-of select="count(employees/employee)"/></p>
                    <p><strong>Employees with Salary >= Rs. 1,00,000:</strong> <xsl:value-of select="count(employees/employee[salary &gt;= 100000])"/></p>
                    <p><strong>Employees with Salary &lt; Rs. 1,00,000:</strong> <xsl:value-of select="count(employees/employee[salary &lt; 100000])"/></p>
                </div>
            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>
