<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ page import="immobilisation.*" %>
<%@ page import="user.UserEJB" %>
<%@ page import="affichage.PageConsulte" %>
<%
try {
    UserEJB u = (UserEJB) session.getValue("u");
    Immobilisation o = new Immobilisation();
    PageConsulte pc = new PageConsulte(o, request, u);
    Immobilisation im = (Immobilisation) pc.getBase();

    if (im == null || im.getDateAcquisition() == null || im.getDureeAmortissement() <= 0) {
        throw new Exception("Immobilisation non chargée. idImmobilisation reçu = "
            + request.getParameter("idImmobilisation") + " / id reçu = " + request.getParameter("id"));
    }

    Amortissement[] lignes = im.calculAmortissement();
%>
<div class="content-wrapper">
    <h1 align="center">Plan d'amortissement</h1>
    <h3>Immobilisation : <%= im.getDesignation() %></h3>

    <table class="table table-bordered">
        <thead>
            <tr><th>Année</th><th>Amortissement</th><th>Cumulé</th><th>VNC</th></tr>
        </thead>
        <tbody>
        <% 

        double total = 0;
        for (Amortissement a : lignes) { 
         total += a.getMontant();

        %>
            <tr>
                <td><%= a.getAnnee() %></td>
                <td><%= String.format("%.2f", a.getMontant()) %></td>
                <td><%= String.format("%.2f", a.getCumule()) %></td>
                <td><%= String.format("%.2f", a.getVnc()) %></td>
            

            </tr>
        <% } %>

        </tbody>
        <tfoot>
    <tr>
        <th>TOTAL</th>
        <th><%= String.format("%.2f", total) %></th>
        <th></th>
        <th></th>
    </tr>
</tfoot>
    </table>
</div>
<%
} catch (Exception e) {
    e.printStackTrace();
%>
<div class="content-wrapper">
    <h3 style="color:red">Erreur : <%= e.toString() %></h3>
</div>
<%
}
%>