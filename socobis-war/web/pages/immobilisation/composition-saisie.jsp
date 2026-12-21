<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ page import="immobilisation.Immobilisation, bean.CGenUtil" %>
<%
    String lien = (String) session.getValue("lien");
    String date = request.getParameter("date");
    Object[] liste = new Object[0];
    if (date != null && !date.isEmpty()) {
        liste = CGenUtil.rechercher(new Immobilisation(), null, null,
            " and dateAcquisition = DATE '" + java.sql.Date.valueOf(date) + "'"
          + " and idImmobilisation not in (select idcomposant from composition_detail)"
          + " and idImmobilisation not in (select idcompose from composition_detail)");
    }
%>
<div class="content-wrapper">
  <h1 align="center">Composition</h1>
  <form class="container" action="<%=lien%>" method="get">
    <input type="hidden" name="but" value="immobilisation/composition-saisie.jsp">
    <label>Date d'acquisition</label>
    <input type="date" name="date" value="<%=date == null ? "" : date%>" class="form-control" required>
    <button type="submit" class="btn btn-primary">Chercher</button>
  </form>
  <% if (date != null) { %>
  <form class="container" action="<%=lien%>?but=immobilisation/composition.jsp" method="post">
    <input type="hidden" name="date" value="<%=date%>">
    <table class="table table-bordered">
      <tr><th></th><th>Désignation</th><th>Valeur</th><th>Durée</th></tr>
      <% for (Object o : liste) { Immobilisation im = (Immobilisation) o; %>
      <tr>
        <td><input type="checkbox" name="ids" value="<%=im.getIdImmobilisation()%>"></td>
        <td><%=im.getDesignation()%></td>
        <td><%=String.format("%.2f", im.getValeurAcquisition())%></td>
        <td><%=im.getDureeAmortissement()%></td>
      </tr>
      <% } %>
    </table>
    <label>Nom de l'immobilisation composée</label>
    <input type="text" name="designation" class="form-control" required>
    <button type="submit" class="btn btn-success">Composer</button>
  </form>
  <% } %>
</div>
