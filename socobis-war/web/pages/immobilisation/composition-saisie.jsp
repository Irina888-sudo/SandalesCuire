<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%
    String lien = (String) session.getValue("lien");
    if (lien == null) lien = "module.jsp";

    String[] designations = {"Ordinateur", "Voiture", "Mobilier"};
    String[] dates = {"2025-01-01", "2025-03-01", "2025-06-01"};
    double[] acquisitions = {3000000, 15000000, 2000000};
    int[] durees = {3, 5, 4};
%>

<div class="content-wrapper">
    <h1 align="center">Composition</h1>

    <form class="container"
          action="<%=lien%>?but=immobilisation/composition.jsp"
          method="post">

        <% for (int k = 0; k < 3; k++) { %>
            <h4>Bien <%= k + 1 %></h4>

            <input type="text"
                   name="designation"
                   value="<%=designations[k]%>"
                   class="form-control">

            <input type="date"
                   name="date"
                   value="<%=dates[k]%>"
                   class="form-control">

            <input type="number"
                   step="any"
                   name="acquisition"
                   value="<%=acquisitions[k]%>"
                   class="form-control">

            <input type="hidden"
                   name="residuelle"
                   value="0">

            <input type="number"
                   name="duree"
                   value="<%=durees[k]%>"
                   class="form-control">
        <% } %>

        <button type="submit" class="btn btn-success">
            Calculer
        </button>
    </form>
</div>