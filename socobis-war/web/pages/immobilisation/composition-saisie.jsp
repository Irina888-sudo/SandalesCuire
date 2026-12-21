<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%
    String lien = (String) session.getValue("lien");
    if (lien == null) lien = "module.jsp";

       String date = request.getParameter("___");
    Object[] liste = new Object[0];
    if (date != ___ && !date.isEmpty()) {
        liste = CGenUtil.rechercher(new ___(), null, null,
            " and dateAcquisition = DATE '" + java.sql.Date.valueOf(___) + "'"
          + " and idImmobilisation not in (select ___ from composition_detail)");
    }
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