<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ page import="immobilisation.*" %>
<%@ page import="java.sql.Date" %>
<%
    
    String designation = request.getParameter("designation");
    Date date = Date.valueOf(request.getParameter("date"));
    double acquisition = Double.parseDouble(request.getParameter("acquisition"));
    double residuelle  = Double.parseDouble(request.getParameter("residuelle"));
    int duree          = Integer.parseInt(request.getParameter("duree"));
    String mode        = request.getParameter("mode");

    Immobilisation im = new Immobilisation(designation, date, acquisition, residuelle, duree, mode);
    Amortissement[] lignes = im.calculAmortissement();
%>

<div class="content-wrapper">
    <h1 align="center">Plan d'amortissement</h1>
    <h3>Immobilisation : <%= designation %></h3>

    <table class="table table-bordered">
        <thead>
            <tr>
                <th>Année</th><th>Amortissement</th><th>Cumulé</th><th>VNC</th>
            </tr>
        </thead>
        <tbody>
        <% for (Amortissement a : lignes) { %>
            <tr>
                <td><%= a.getAnnee() %></td>
                <td><%= a.getMontant() %></td>
                <td><%= a.getCumule() %></td>
                <td><%= a.getVnc() %></td>
            </tr>
        <% } %>
        </tbody>
    </table>
</div>