<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ page import="immobilisation.*" %>
<%@ page import="java.sql.Date" %>
<%@ page import="java.util.*" %>
<%
try {

    if (request.getParameterValues("designation") == null) throw new Exception("Passe par la page de saisie.");

    String[] designations = request.getParameterValues("designation");
    String[] dates        = request.getParameterValues("date");
    String[] acquisitions = request.getParameterValues("acquisition");
    String[] residuelles  = request.getParameterValues("residuelle");
    String[] durees       = request.getParameterValues("duree");

    Composition composition = new Composition();
    int nb = 0;

    for (int k = 0; k < designations.length; k++) {
        if (designations[k].trim().isEmpty() || dates[k].isEmpty()) continue;
        Immobilisation im = new Immobilisation(
            designations[k],
            Date.valueOf(dates[k]),
            Double.parseDouble(acquisitions[k]),
            Double.parseDouble(residuelles[k]),
            Integer.parseInt(durees[k]),
            "Linéaire");
        composition.ajouter(im);
        nb++;
    }
    if (nb == 0) throw new Exception("Remplis au moins un bien.");

    Map<Integer, Double> plan = new TreeMap<>(composition.planGlobal());
%>

<div class="content-wrapper">
    <h1 align="center">Plan global de la composition</h1>

    <table class="table table-bordered">
        <thead>
            <tr><th>Année</th><th>Total amortissement</th><th>Total Cumul</th><th>Total VNC</th></tr>
        </thead>
        <tbody>
<%
    double cumul = 0;
    double totalAcqu = composition.totalAcquisition();
    for (Map.Entry<Integer, Double> e : plan.entrySet()) {
        cumul += e.getValue();
        double totalVNC = totalAcqu - cumul;
%>
    <tr>
        <td><%= e.getKey() %></td>
        <td><%= String.format("%.2f", e.getValue()) %></td>
        <td><%= String.format("%.2f", cumul) %></td>
        <td><%= String.format("%.2f", totalVNC) %></td>
    </tr>
<% } %>
</tbody>
    </table>
</div>

<% } catch (Exception ex) { %>
<div class="content-wrapper">
    <h3 style="color:red">Erreur : <%= ex.getMessage() %></h3>
</div>
<% } %>


