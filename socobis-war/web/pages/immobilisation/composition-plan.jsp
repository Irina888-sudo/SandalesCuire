<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ page import="immobilisation.*, bean.CGenUtil, java.util.*" %>
<%
    String id = request.getParameter("id").replace("'", "''");
    Object[] liste = CGenUtil.rechercher(new Immobilisation(), null, null,
        " and idImmobilisation in (select idcomposant from composition_detail where idcompose = '" + id + "')");
    Composition composition = new Composition();
    for (Object o : liste) composition.ajouter((Immobilisation) o);
    double total = composition.totalAcquisition(), cumul = 0;
%>
<div class="content-wrapper">
  <h1 align="center">Plan de l'immobilisation composée</h1>
  <p>Composants :
    <% for (Object o : liste) { %> [<%=((Immobilisation) o).getDesignation()%>] <% } %>
  </p>
  <table class="table table-bordered">
    <tr><th>Année</th><th>Amortissement</th><th>Cumul</th><th>VNC</th></tr>
    <% for (Map.Entry<Integer, Double> e : new TreeMap<>(composition.planGlobal()).entrySet()) {
         cumul += e.getValue(); %>
    <tr>
      <td><%=e.getKey()%></td>
      <td><%=String.format("%.2f", e.getValue())%></td>
      <td><%=String.format("%.2f", cumul)%></td>
      <td><%=String.format("%.2f", total - cumul)%></td>
    </tr>
    <% } %>
  </table>
</div>
