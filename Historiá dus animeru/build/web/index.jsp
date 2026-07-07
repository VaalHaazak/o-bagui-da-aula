<%-- 
    Document   : index
    Created on : 7 de jul. de 2026, 09:50:52
    Author     : QI
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.HashMap"%>
<%@page import="java.util.Map"%>

<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Universo Anime</title>
        <link rel="stylesheet" href="CSS/style.css">
    </head>
    <body>

        <%
            // 1. CRIANDO O ARRAYLIST PARA ARMAZENAR OS CARDS (ANIMES)
            ArrayList<Map<String, Object>> listaAnimes = new ArrayList<>();

            // ---- DADOS DE MUSHOKU TENSEI ----
            Map<String, Object> anime1 = new HashMap<>();
            anime1.put("titulo", "Mushoku Tensei: Jobless Reincarnation");
            anime1.put("autor", "Rifujin na Magonote");
            anime1.put("lancamento", "2021");
            anime1.put("imagem", "img/mushoku.jpg");
            anime1.put("icone", "img/rudeus.png"); 
            anime1.put("classeBg", "bg-mushoku");
            anime1.put("destaque", true);
            anime1.put("corAcento", "#00b894");
            anime1.put("corBordaHover", "rgba(0, 184, 148, 0.5)");
            anime1.put("sinopse", "A história acompanha um homem de 34 anos, desempregado e isolado da sociedade, que morre atropelado ao tentar salvar adolescentes. Ele reencarna em um mundo de fantasia e magia como o bebê <strong>Rudeus Greyrat</strong>. Mantendo as memórias e o intelecto de sua vida passada, ele se arrepende amargamente de seu antigo estilo de vida e jura fazer tudo diferente, esforçando-se para se tornar um mago poderoso, supercar seus traumas psicológicos e viver uma vida plena e sem arrependimentos.");
            anime1.put("personagens", new String[]{"Rudeus Greyrat", "Roxy Migurdia", "Sylphiette", "Eris Boreas Greyrat"});
            listaAnimes.add(anime1);

            // ---- DADOS DE ONE PIECE ----
            Map<String, Object> anime2 = new HashMap<>();
            anime2.put("titulo", "One Piece");
            anime2.put("autor", "Eiichiro Oda");
            anime2.put("lancamento", "1999");
            anime2.put("imagem", "img/one piece.png");
            anime2.put("icone", "img/luffy.png"); 
            anime2.put("classeBg", "bg-onepiece");
            anime2.put("destaque", false);
            anime2.put("corAcento", "#f1c40f");
            anime2.put("corBordaHover", "rgba(41, 128, 185, 0.6)");
            anime2.put("sinopse", "Monkey D. Luffy é um jovem que ganhou propriedades de borracha após comer uma Fruta do Diabo. Com sua carismática tripulação, os Piratas do Chapéu de Palha, Luffy navega pelos oceanos em busca do tesouro supremo, o \"One Piece\", para se consagrar como o Rei dos Piratas.");
            anime2.put("personagens", new String[]{"Monkey D. Luffy", "Roronoa Zoro", "Nami", "Vinsmoke Sanji"});
            listaAnimes.add(anime2);

            // ---- DADOS DE DEMON SLAYER ----
            Map<String, Object> anime3 = new HashMap<>();
            anime3.put("titulo", "Demon Slayer: Kimetsu no Yaiba");
            anime3.put("autor", "Koyoharu Gotouge");
            anime3.put("lancamento", "2019");
            anime3.put("imagem", "img/demonslayer.jpg");
            anime3.put("icone", "img/tanjiro.png"); 
            anime3.put("classeBg", "bg-demonslayer");
            anime3.put("destaque", false);
            anime3.put("corAcento", "#ff4757");
            anime3.put("corBordaHover", "rgba(149, 1, 1, 0.6)");
            anime3.put("sinopse", "Tanjirou Kamado é um garoto bondoso que vive nas montanhas e sustenta sua família vendendo carvão. Tudo muda drasticamente quando sua família é brutalmente assassinada por demônios (oni), e sua única irmã sobrevivente, Nezuko, é transformada em uma dessas criaturas. Para encontrar uma cura para Nezuko e vingar a morte de sua família, Tanjirou treina arduamente para se tornar um caçador de demônios.");
            anime3.put("personagens", new String[]{"Tanjirou Kamado", "Nezuko Kamado", "Zenitsu Agatsuma", "Inosuke Hashibira"});
            listaAnimes.add(anime3);

            // ---- DADOS DE FULLMETAL ALCHEMIST ----
            Map<String, Object> anime4 = new HashMap<>();
            anime4.put("titulo", "Fullmetal Alchemist: Brotherhood");
            anime4.put("autor", "Hiromu Arakawa");
            anime4.put("lancamento", "2009");
            anime4.put("imagem", "img/fma.jpg");
            anime4.put("icone", "img/fmab.png");
            anime4.put("classeBg", "bg-fma");
            anime4.put("destaque", false);
            anime4.put("corAcento", "#2e86de"); 
            anime4.put("corBordaHover", "rgba(46, 134, 222, 0.6)");
            anime4.put("sinopse", "Depois de perderem sua mãe, os irmãos Edward e Alphonse Elric tentam trazê-la de volta à vida usando a alquimia, quebrando o maior tabu dessa ciência. Como consequência, Edward perde uma perna e um braço, enquanto Alphonse perde todo o seu corpo, tendo sua alma fixada em uma armadura de metal. Juntos, eles partem em uma jornada para encontrar a lendária Pedra Filosofal para restaurar seus corpos.");
            anime4.put("personagens", new String[]{"Edward Elric", "Alphonse Elric", "Roy Mustang", "Winry Rockbell"});
            listaAnimes.add(anime4);
        %>

        <header>
            <h1>Universo <span>Anime</span></h1>
            <p>Explore as histórias, os autores e os personagens que marcaram gerações.</p>
        </header>

        <main class="container">

            <%
                for (Map<String, Object> anime : listaAnimes) {
                    boolean isDestaque = (boolean) anime.get("destaque");
                    String classeDestaque = isDestaque ? " card-destaque" : "";
            %>

            <article class="anime-card<%= classeDestaque%>" 
                     style="--anime-accent: <%= anime.get("corAcento")%>; --anime-hover-border: <%= anime.get("corBordaHover")%>;">

                <div class="anime-cover <%= anime.get("classeBg")%>">
                    <img src="<%= anime.get("imagem")%>" alt="Capa de <%= anime.get("titulo")%>">
                </div>
                <div class="anime-content">
                    <div class="anime-header">
                        <div class="title-container">
                            <img src="<%= anime.get("icone")%>" alt="Ícone <%= anime.get("titulo")%>" class="anime-icon">
                            <h2><%= anime.get("titulo")%></h2>
                        </div>

                        <div class="anime-meta">
                            <span>Autor: <strong><%= anime.get("autor")%></strong></span>
                            <span>Lançamento: <strong><%= anime.get("lancamento")%></strong></span>
                        </div>
                    </div>
                    <p class="anime-synopsis">
                        <%= anime.get("sinopse")%>
                    </p>
                    <div class="anime-characters">
                        <h3>Personagens Principais</h3>
                        <div class="char-tags">
                            <%
                                String[] personagens = (String[]) anime.get("personagens");
                                for (String personagem : personagens) {
                            %>
                            <span class="char-badge"><%= personagem%></span>
                            <%
                                }
                            %>
                        </div>
                    </div>
                </div>
            </article>

            <%
                }
            %>

        </main>

        <footer>
            <p>&copy; Universo Anime. Feito com estilo no NetBeans.</p>
        </footer>

    </body>
</html>