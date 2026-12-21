<%@page import="affichage.*" %>
<%@page import="user.*" %>
<%@page import="immobilisation.Immobilisation" %>
<%
    try {
        UserEJB user = (UserEJB) session.getValue("u");
        String lien = (String) session.getValue("lien");
        Immobilisation immo = new Immobilisation();
        PageInsert pageInsert = new PageInsert(immo, request, user);
        pageInsert.setLien(lien);

        
        pageInsert.getFormu().getChamp("designation").setLibelle("D&eacute;signation");
        pageInsert.getFormu().getChamp("dateAcquisition").setLibelle("Date d'acquisition");
        pageInsert.getFormu().getChamp("valeurAcquisition").setLibelle("valeur Acquisition");
        pageInsert.getFormu().getChamp("valeurResiduelle").setLibelle("valeur Residuelle");
        pageInsert.getFormu().getChamp("dureeAmortissement").setLibelle("duree Amortissement");
        pageInsert.getFormu().getChamp("modeAmortissement").setLibelle("mode Amortissement");
        pageInsert.getFormu().getChamp("modeAmortissement").setDefaut("Lineaire");
    




        String classe = "immobilisation.Immobilisation";
        String nomTable = "immobilisation";
        String butApresPost = "immobilisation/immobilisation-saisie.jsp";

        pageInsert.preparerDataFormu();

        pageInsert.getFormu().makeHtmlInsertTabIndex();

        Immobilisation immoListe = new Immobilisation();
        String[] intervalles = {};
        String[] criteres = {"designation"};
        String[] libEntete = {"idImmobilisation", "designation", "dateAcquisition", "valeurAcquisition", "dureeAmortissement"};
        String[] libEnteteAffiche = {"ID", "D&eacute;signation", "date Acquisition", "valeur Acquisition", "dureeAmortissement"};

        PageRecherche pr = new PageRecherche(immoListe, request, criteres, intervalles, 3, libEntete, libEntete.length);
        pr.setTitre("Liste");
        pr.setUtilisateur(user);
        pr.setLien(lien);
        pr.setApres("immobilisation/immobilisation-saisie.jsp");
        pr.getFormu().getChamp("designation").setLibelle("designation");
        pr.setAWhere(" and idImmobilisation not in (select idcomposant from composition_detail)");
        pr.creerObjetPage(libEntete, new String[0]);
        System.out.println("C");

        pr.getTableau().setLien(new String[]{lien + "?but=immobilisation/PlanAmmortissement.jsp"});
        pr.getTableau().setColonneLien(new String[]{"idImmobilisation"});
        pr.getTableau().setLibelleAffiche(libEnteteAffiche);
        pr.getTableau().setAttLien(new String[]{"idImmobilisation"});


     
%>
<div class="content-wrapper">
    <h1 align="center">Saisie immobilisation</h1>
    <form class="container" action="<%=pageInsert.getLien()%>?but=apresTarif.jsp" method="post">
        <% out.println(pageInsert.getFormu().getHtmlInsert()); %>
        <input name="acte" type="hidden" value="insert">
        <input name="bute" type="hidden" value="<%= butApresPost %>">
        <input name="classe" type="hidden" value="<%= classe %>">
        <input name="nomtable" type="hidden" value="<%= nomTable %>">
    </form>

     <section class="content-header">
        <h1><%= pr.getTitre() %></h1>
    </section>
    <section class="content">
        <form action="<%=pr.getLien()%>?but=<%= pr.getApres() %>" method="post">
            <%
                out.println(pr.getFormu().getHtmlEnsemble());
            %>
        </form>
        <%
            out.println(pr.getTableauRecap().getHtml());
        %>
        <br>
        <%
            out.println(pr.getTableau().getHtml());
            out.println(pr.getBasPage());
        %>
    </section>


</div>
<% } catch (Exception e) {
  e.printStackTrace();
%>
<script language="JavaScript"> alert('<%=e.getMessage()%>');
    history.back();
</script>
<% }

System.out.println("D");

%>
