package com.electricity;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/electricity")
public class ElectricityServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        double units = Double.parseDouble(
                request.getParameter("units")
        );

        double slab1 = 0;
        double slab2 = 0;
        double slab3 = 0;
        double slab4 = 0;

        if (units <= 50) {

            slab1 = units * 3.50;

        } else if (units <= 150) {

            slab1 = 50 * 3.50;
            slab2 = (units - 50) * 4.00;

        } else if (units <= 250) {

            slab1 = 50 * 3.50;
            slab2 = 100 * 4.00;
            slab3 = (units - 150) * 5.20;

        } else {

            slab1 = 50 * 3.50;
            slab2 = 100 * 4.00;
            slab3 = 100 * 5.20;
            slab4 = (units - 250) * 6.50;
        }

        double totalBill = slab1 + slab2 + slab3 + slab4;

        String status;

        if (units <= 100) {
            status = "Low Consumption";
        } else if (units <= 250) {
            status = "Moderate Consumption";
        } else {
            status = "High Consumption";
        }

        request.setAttribute("units", units);
        request.setAttribute("slab1", slab1);
        request.setAttribute("slab2", slab2);
        request.setAttribute("slab3", slab3);
        request.setAttribute("slab4", slab4);
        request.setAttribute("totalBill", totalBill);
        request.setAttribute("status", status);

        request.getRequestDispatcher("/result.jsp")
               .forward(request, response);
    }
}