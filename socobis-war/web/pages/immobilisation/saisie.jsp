<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%
    String lien = (String) session.getValue("lien");
    if (lien == null) lien = "module.jsp";
%>
<div class="content-wrapper">
    <h1 align="center">Saisie immobilisation</h1>
    <form class="container" action="<%=lien%>?but=immobilisation/plan.jsp" method="post">
        <label>Désignation</label>
        <input type="text" name="designation" class="form-control">

        <label>Date d'acquisition</label>
        <input type="date" name="date" class="form-control">

        <label>Valeur d'acquisition</label>
        <input type="number" step="any" name="acquisition" class="form-control">

        <label>Valeur résiduelle</label>
        <input type="number" step="any" name="residuelle" class="form-control">

        <label>Durée (années)</label>
        <input type="number" name="duree" class="form-control">

        <label>Mode d'amortissement</label>
        <input type="text" name="mode" value="Linéaire" class="form-control">

        <button type="submit" class="btn btn-success">Enregistrer et calculer</button>
    </form>
</div>