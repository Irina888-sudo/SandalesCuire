<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%
    String lien = (String) session.getValue("lien");
    if (lien == null) lien = "module.jsp";
%>
<div class="content-wrapper">
    <h1 align="center">Composition</h1>
    <form class="container" action="<%=lien%>?but=immobilisation/composition.jsp" method="post">
        <% for (int k = 0; k < 3; k++) { %>
            <h4>Bien <%= k + 1 %></h4>
            <input type="text"   name="designation" placeholder="Désignation" class="form-control">
            <input type="date"   name="date" class="form-control">
            <input type="number" step="any" name="acquisition" placeholder="Acquisition" class="form-control">
            <input type="number" step="any" name="residuelle" placeholder="Résiduelle" class="form-control">
            <input type="number" name="duree" placeholder="Durée" class="form-control">
        <% } %>
        <button type="submit" class="btn btn-success">Calculer</button>
    </form>
</div>