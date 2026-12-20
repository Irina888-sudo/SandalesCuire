<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ page import="immobilisation.*" %>
<%@ page import="java.sql.Date" %>
<%@ page import="java.util.*" %>
<%
    String[] designations = request.getParameterValues("designation");
    String[] dates        = request.getParameterValues("date");
    String[] acquisitions = request.getParameterValues("acquisition");
    String[] residuelles  = request.getParameterValues("residuelle");
    String[] durees       = request.getParameterValues("duree");

    Composition composition = new Composition();

    for (int k = 0; k < designations.length; k++) {
        Immobilisation im = new Immobilisation(
            designations[k],
            Date.valueOf(dates[k]),
            Double.parseDouble(acquisitions[k]),
            Double.parseDouble(residuelles[k]),
            Integer.parseInt(durees[k]),
            "Linéaire");
        composition.ajouter(im);
    }

    Map<Integer, Double> plan = new TreeMap<>(composition.planGlobal());
%>

<div class="content-wrapper">
    <h1 align="center">Plan global de la composition</h1>

    <table class="table table-bordered">
        <thead>
            <tr><th>Année</th><th>Total amortissement</th></tr>
        </thead>
        <tbody>
        <% for (Map.Entry<Integer, Double> e : plan.entrySet()) { %>
            <tr>
                <td><%= e.getKey() %></td>
                <td><%= e.planGlobal() %></td>
            </tr>
        <% } %>
        </tbody>
    </table>
</div>