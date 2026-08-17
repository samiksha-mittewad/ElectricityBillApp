<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>VoltCalc | Bill Summary</title>

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">

    <link
        rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>

        body {
            background: #f4f6f8;
            color: #1f2933;
            font-family: "Segoe UI", Arial, sans-serif;
        }

        .navbar-custom {
            background: #ffffff;
            border-bottom: 1px solid #e2e6ea;
        }

        .brand {
            color: #17324d;
            font-weight: 700;
        }

        .brand-icon {
            color: #1769aa;
        }

        .page-container {
            max-width: 900px;
            margin: auto;
            padding: 50px 20px;
        }

        .page-heading {
            margin-bottom: 28px;
        }

        .page-heading h1 {
            color: #172b3a;
            font-size: 30px;
            font-weight: 700;
            margin-bottom: 7px;
        }

        .page-heading p {
            color: #6b7280;
            margin: 0;
        }

        .bill-card {
            background: #ffffff;
            border: 1px solid #e1e5e9;
            border-radius: 10px;
            box-shadow: 0 3px 12px rgba(0,0,0,.05);
            overflow: hidden;
        }

        .summary {
            padding: 28px 32px;
            background: #f8fafc;
            border-bottom: 1px solid #e5e7eb;
        }

        .summary-label {
            color: #6b7280;
            font-size: 13px;
            margin-bottom: 5px;
        }

        .summary-value {
            color: #17324d;
            font-size: 22px;
            font-weight: 700;
        }

        .status {
            display: inline-block;
            padding: 6px 11px;
            border-radius: 5px;
            background: #eef6ef;
            color: #28743a;
            font-size: 13px;
            font-weight: 600;
        }

        .bill-content {
            padding: 32px;
        }

        .section-title {
            color: #17324d;
            font-size: 18px;
            font-weight: 650;
            margin-bottom: 18px;
        }

        .bill-table {
            border: 1px solid #e1e5e9;
            margin-bottom: 0;
        }

        .bill-table th {
            background: #f7f8fa;
            color: #56616c;
            font-size: 13px;
            font-weight: 600;
            padding: 13px;
            border-color: #e1e5e9;
        }

        .bill-table td {
            color: #374151;
            font-size: 14px;
            padding: 14px 13px;
            border-color: #edf0f2;
        }

        .amount {
            font-weight: 600;
            color: #17324d;
        }

        .total-section {
            margin-top: 25px;
            padding: 20px 24px;
            background: #f4f8fb;
            border: 1px solid #dbe7ef;
            border-radius: 8px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .total-label {
            color: #52606d;
            font-size: 14px;
            font-weight: 600;
        }

        .total-value {
            color: #17324d;
            font-size: 28px;
            font-weight: 750;
        }

        .actions {
            display: flex;
            gap: 10px;
            margin-top: 25px;
        }

        .btn-main {
            background: #1769aa;
            color: white;
            border: none;
            border-radius: 6px;
            padding: 11px 18px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
        }

        .btn-main:hover {
            background: #12578e;
            color: white;
        }

        .btn-outline {
            background: white;
            color: #374151;
            border: 1px solid #cfd5db;
            border-radius: 6px;
            padding: 10px 18px;
            font-size: 14px;
            font-weight: 600;
        }

        .btn-outline:hover {
            background: #f7f8fa;
        }

        .footer {
            text-align: center;
            color: #8a929a;
            font-size: 13px;
            margin-top: 28px;
        }

        @media (max-width: 600px) {

            .page-container {
                padding: 30px 15px;
            }

            .summary,
            .bill-content {
                padding: 22px;
            }

            .total-section {
                flex-direction: column;
                align-items: flex-start;
                gap: 5px;
            }

            .actions {
                flex-direction: column;
            }

        }

        @media print {

            .navbar-custom,
            .actions,
            .footer {
                display: none;
            }

            body {
                background: white;
            }

            .bill-card {
                box-shadow: none;
                border: 1px solid #ccc;
            }

        }

    </style>

</head>


<body>


<nav class="navbar navbar-custom">

    <div class="container">

        <span class="navbar-brand brand">

            <i class="bi bi-lightning-charge-fill brand-icon me-2"></i>

            VoltCalc

        </span>

        <span class="text-muted small">
            Bill Summary
        </span>

    </div>

</nav>


<main class="page-container">


    <div class="page-heading">

        <h1>
            Electricity Bill Summary
        </h1>

        <p>
            Detailed calculation based on the applicable unit slabs.
        </p>

    </div>


    <div class="bill-card">


        <!-- SUMMARY -->

        <div class="summary">

            <div class="row g-4">

                <div class="col-md-6">

                    <div class="summary-label">
                        Units Consumed
                    </div>

                    <div class="summary-value">

                        ${units} Units

                    </div>

                </div>


                <div class="col-md-6">

                    <div class="summary-label">
                        Consumption Level
                    </div>

                    <span class="status">

                        ${status}

                    </span>

                </div>

            </div>

        </div>


        <!-- BILL CONTENT -->

        <div class="bill-content">

            <div class="section-title">

                Bill Calculation

            </div>


            <div class="table-responsive">

                <table class="table bill-table">

                    <thead>

                        <tr>

                            <th>
                                Consumption Slab
                            </th>

                            <th class="text-end">
                                Rate
                            </th>

                            <th class="text-end">
                                Amount
                            </th>

                        </tr>

                    </thead>


                    <tbody>


                        <% if ((Double)request.getAttribute("slab1") > 0) { %>

                        <tr>

                            <td>
                                First 50 Units
                            </td>

                            <td class="text-end">
                                ₹3.50 / Unit
                            </td>

                            <td class="text-end amount">
                                ₹<%= String.format(
                                    "%.2f",
                                    request.getAttribute("slab1")
                                ) %>
                            </td>

                        </tr>

                        <% } %>


                        <% if ((Double)request.getAttribute("slab2") > 0) { %>

                        <tr>

                            <td>
                                Next 100 Units
                            </td>

                            <td class="text-end">
                                ₹4.00 / Unit
                            </td>

                            <td class="text-end amount">
                                ₹<%= String.format(
                                    "%.2f",
                                    request.getAttribute("slab2")
                                ) %>
                            </td>

                        </tr>

                        <% } %>


                        <% if ((Double)request.getAttribute("slab3") > 0) { %>

                        <tr>

                            <td>
                                Next 100 Units
                            </td>

                            <td class="text-end">
                                ₹5.20 / Unit
                            </td>

                            <td class="text-end amount">
                                ₹<%= String.format(
                                    "%.2f",
                                    request.getAttribute("slab3")
                                ) %>
                            </td>

                        </tr>

                        <% } %>


                        <% if ((Double)request.getAttribute("slab4") > 0) { %>

                        <tr>

                            <td>
                                Above 250 Units
                            </td>

                            <td class="text-end">
                                ₹6.50 / Unit
                            </td>

                            <td class="text-end amount">
                                ₹<%= String.format(
                                    "%.2f",
                                    request.getAttribute("slab4")
                                ) %>
                            </td>

                        </tr>

                        <% } %>


                    </tbody>

                </table>

            </div>


            <!-- TOTAL -->

            <div class="total-section">

                <span class="total-label">
                    Total Electricity Bill
                </span>

                <span class="total-value">

                    ₹<%= String.format(
                        "%.2f",
                        request.getAttribute("totalBill")
                    ) %>

                </span>

            </div>


            <!-- ACTIONS -->

            <div class="actions">

                <a
                    href="index.jsp"
                    class="btn-main"
                >

                    Calculate Another Bill

                </a>


                <button
                    onclick="window.print()"
                    class="btn-outline"
                >

                    <i class="bi bi-printer me-1"></i>

                    Print

                </button>

            </div>

        </div>

    </div>


    <div class="footer">

        Web Technologies · Assignment 3

    </div>


</main>


<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>

</html>