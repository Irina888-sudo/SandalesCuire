<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ page import="immobilisation.CompositionService, user.UserEJB" %>
<%
try {
    request.setCharacterEncoding("UTF-8");
    UserEJB u = (UserEJB) session.getValue("u");
    String id = CompositionService.composer(
        request.getParameter("designation"),
        java.sql.Date.valueOf(request.getParameter("date")),
        request.getParameterValues("ids"),
        u.getUser().getTuppleID());
%>
<script>
  location.replace("<%=session.getValue("lien")%>?but=immobilisation/composition-plan.jsp&id=<%=id%>");
</script>
<% } catch (Exception e) { e.printStackTrace(); %>
<div class="content-wrapper">
  <h3 style="color:red">Erreur : <%=e.getMessage()%></h3>
</div>
<% } %>
