<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>VoltCalc | Electricity Bill Calculator</title>

    <!-- Bootstrap -->
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">

    <!-- Bootstrap Icons -->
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
            font-weight: 700;
            color: #17324d;
            letter-spacing: .2px;
        }

        .brand-icon {
            color: #1769aa;
            font-size: 20px;
        }

        .page-container {
            max-width: 1050px;
            margin: auto;
            padding: 55px 20px;
        }

        .page-heading {
            margin-bottom: 35px;
        }

        .page-heading h1 {
            font-size: 32px;
            font-weight: 700;
            color: #172b3a;
            margin-bottom: 8px;
        }

        .page-heading p {
            color: #6b7280;
            margin: 0;
            font-size: 16px;
        }

        .main-card {
            background: #ffffff;
            border: 1px solid #e1e5e9;
            border-radius: 10px;
            box-shadow: 0 3px 12px rgba(0,0,0,.05);
        }

        .card-section {
            padding: 32px;
        }

        .section-title {
            color: #17324d;
            font-size: 19px;
            font-weight: 650;
            margin-bottom: 7px;
        }

        .section-description {
            color: #737b83;
            font-size: 14px;
            margin-bottom: 25px;
        }

        .form-label {
            color: #374151;
            font-size: 14px;
            font-weight: 600;
        }

        .form-control {
            height: 48px;
            border: 1px solid #cfd5db;
            border-radius: 7px;
            color: #1f2933;
            background: #ffffff;
        }

        .form-control:focus {
            border-color: #1769aa;
            box-shadow: 0 0 0 3px rgba(23,105,170,.10);
        }

        .calculate-btn {
            height: 48px;
            background: #1769aa;
            border: none;
            border-radius: 7px;
            color: #ffffff;
            font-weight: 600;
            transition: .2s;
        }

        .calculate-btn:hover {
            background: #12578e;
        }

        .tariff-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 18px;
        }

        .tariff-header h2 {
            font-size: 19px;
            font-weight: 650;
            color: #17324d;
            margin: 0;
        }

        .tariff-table {
            margin-bottom: 0;
        }

        .tariff-table th {
            background: #f7f8fa;
            color: #56616c;
            font-size: 13px;
            font-weight: 600;
            padding: 12px 14px;
            border-bottom: 1px solid #e1e5e9;
        }

        .tariff-table td {
            padding: 13px 14px;
            color: #374151;
            font-size: 14px;
            border-color: #edf0f2;
        }

        .rate {
            font-weight: 600;
            color: #17324d;
        }

        .note {
            margin-top: 20px;
            padding: 13px 15px;
            background: #f4f8fb;
            border-left: 3px solid #1769aa;
            color: #59636e;
            font-size: 13px;
            line-height: 1.5;
        }

        .footer {
            text-align: center;
            color: #8a929a;
            font-size: 13px;
            margin-top: 30px;
        }

        .invalid-feedback {
            font-size: 13px;
        }

        @media (max-width: 767px) {

            .page-container {
                padding: 35px 15px;
            }

            .page-heading h1 {
                font-size: 27px;
            }

            .card-section {
                padding: 24px;
            }
        }

    </style>

</head>


<body>


<!-- NAVBAR -->

<nav class="navbar navbar-custom">

    <div class="container">

        <span class="navbar-brand brand">

            <i class="bi bi-lightning-charge-fill brand-icon me-2"></i>

            VoltCalc

        </span>

        <span class="text-muted small">
            Electricity Bill Calculator
        </span>

    </div>

</nav>


<!-- PAGE -->

<main class="page-container">


    <!-- HEADING -->

    <div class="page-heading">

        <h1>
            Electricity Bill Calculator
        </h1>

        <p>
            Enter your electricity consumption to calculate
            the applicable bill amount.
        </p>

    </div>


    <!-- MAIN CARD -->

    <div class="main-card">

        <div class="row g-0">


            <!-- CALCULATOR -->

            <div class="col-lg-5">

                <div class="card-section">

                    <div class="section-title">
                        Calculate Bill
                    </div>

                    <div class="section-description">

                        Enter the total number of units
                        consumed during the billing period.

                    </div>


                    <form
                        id="billForm"
                        action="electricity"
                        method="post"
                        novalidate
                    >

                        <div class="mb-4">

                            <label
                                for="units"
                                class="form-label"
                            >
                                Units Consumed
                            </label>

                            <input
                                type="number"
                                class="form-control mt-2"
                                id="units"
                                name="units"
                                min="0"
                                step="0.01"
                                placeholder="Enter units"
                                required
                            >

                            <div
                                id="errorMessage"
                                class="invalid-feedback"
                            >
                                Please enter a valid unit value.
                            </div>

                        </div>


                        <button
                            type="submit"
                            class="btn calculate-btn w-100"
                        >

                            Calculate Bill

                        </button>

                    </form>


                    <div class="note">

                        <strong>Note:</strong>

                        The calculation uses progressive
                        slab rates. Each range of units is
                        charged according to its applicable rate.

                    </div>

                </div>

            </div>


            <!-- TARIFF -->

            <div class="col-lg-7 border-start">

                <div class="card-section">

                    <div class="tariff-header">

                        <h2>
                            Applicable Tariff
                        </h2>

                        <span class="text-muted small">
                            ₹ / Unit
                        </span>

                    </div>


                    <div class="table-responsive">

                        <table class="table tariff-table">

                            <thead>

                                <tr>

                                    <th>
                                        Consumption Range
                                    </th>

                                    <th class="text-end">
                                        Rate
                                    </th>

                                </tr>

                            </thead>


                            <tbody>

                                <tr>

                                    <td>
                                        First 50 units
                                    </td>

                                    <td class="text-end rate">
                                        ₹3.50
                                    </td>

                                </tr>

                                <tr>

                                    <td>
                                        Next 100 units
                                    </td>

                                    <td class="text-end rate">
                                        ₹4.00
                                    </td>

                                </tr>

                                <tr>

                                    <td>
                                        Next 100 units
                                    </td>

                                    <td class="text-end rate">
                                        ₹5.20
                                    </td>

                                </tr>

                                <tr>

                                    <td>
                                        Above 250 units
                                    </td>

                                    <td class="text-end rate">
                                        ₹6.50
                                    </td>

                                </tr>

                            </tbody>

                        </table>

                    </div>


                    <div class="note">

                        The higher-rate slabs apply only to the
                        units falling within that range.

                    </div>

                </div>

            </div>

        </div>

    </div>


    <div class="footer">

        Web Technologies · Assignment 3

    </div>


</main>


<!-- jQuery -->

<script
    src="https://code.jquery.com/jquery-3.7.1.min.js">
</script>


<!-- Bootstrap -->

<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>


<script>

$(document).ready(function () {

    $("#billForm").on("submit", function (event) {

        const input = $("#units");

        const units = input.val();

        input.removeClass("is-invalid");


        if (
            units === "" ||
            isNaN(units) ||
            Number(units) < 0
        ) {

            event.preventDefault();

            input.addClass("is-invalid");

            return;
        }


        if (Number(units) > 100000) {

            event.preventDefault();

            input.addClass("is-invalid");

        }

    });


    $("#units").on("input", function () {

        $(this).removeClass("is-invalid");

    });

});

</script>


</body>

</html>