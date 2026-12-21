<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ page import="immobilisation.Immobilisation, bean.CGenUtil" %>
<%
    Object[] liste = CGenUtil.rechercher(new Immobilisation(), null, null,
        " and idImmobilisation in (select idcompose from composition_detail)");
%>
<div class="content-wrapper">
  <h1 align="center">Immobilisations composées</h1>
  <table class="table table-bordered">
    <tr><th>Désignation</th><th>Date</th><th>Valeur</th></tr>
    <% for (Object o : liste) { Immobilisation im = (Immobilisation) o; %>
    <tr>
      <td><a href="<%=session.getValue("lien")%>?but=immobilisation/composition-plan.jsp&id=<%=im.getIdImmobilisation()%>"><%=im.getDesignation()%></a></td>
      <td><%=im.getDateAcquisition()%></td>
      <td><%=String.format("%.2f", im.getValeurAcquisition())%></td>
    </tr>
    <% } %>
  </table>
</div>
