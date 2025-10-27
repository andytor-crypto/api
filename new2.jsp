<%@ page import="java.io.*, java.net.*" %>
<%
    String pokemon = request.getParameter("pokemon");
    String resultado = "";

    if (pokemon != null && !pokemon.isEmpty()) {
        try {
            URL url = new URL("https://pokeapi.co/api/v2/pokemon/" + pokemon.toLowerCase());
            HttpURLConnection con = (HttpURLConnection) url.openConnection();
            con.setRequestMethod("GET");

            int status = con.getResponseCode();
            if (status == 200) {
                BufferedReader in = new BufferedReader(new InputStreamReader(con.getInputStream()));
                StringBuilder content = new StringBuilder();
                String inputLine;
                while ((inputLine = in.readLine()) != null) content.append(inputLine);
                in.close();
                con.disconnect();

                String json = content.toString();

                String name = json.split("\"name\":\"")[1].split("\"")[0];
                String id = json.split("\"id\":")[1].split(",")[0];
                String height = json.split("\"height\":")[1].split(",")[0];
                String weight = json.split("\"weight\":")[1].split(",")[0];

                String[] types = json.split("\"type\":\\{\"name\":\"");
                StringBuilder tipos = new StringBuilder();
                for (int i = 1; i < types.length; i++) {
                    tipos.append(types[i].split("\"")[0]);
                    if (i < types.length - 1) tipos.append(", ");
                }

                String sprite = json.split("\"front_default\":\"")[1].split("\"")[0];

                resultado = "<h2>" + name.toUpperCase() + " (ID: " + id + ")</h2>"
                          + "<img src='" + sprite + "' alt='" + name + "' style='width:150px;height:150px;'>"
                          + "<p><strong>Altura:</strong> " + height + "</p>"
                          + "<p><strong>Peso:</strong> " + weight + "</p>"
                          + "<p><strong>Tipo(s):</strong> " + tipos + "</p>";

            } else {
                resultado = "<p style='color:red'>Pokémon no encontrado.</p>";
            }

        } catch (Exception e) {
            resultado = "<p style='color:red'>Error: " + e.getMessage() + "</p>";
        }
    } else {
        resultado = "<p style='color:red'>No se ingresó ningún nombre.</p>";
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Resultado Pokémon</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f0f8ff; text-align: center; }
        .resultado { margin-top: 30px; padding: 20px; display: inline-block; background-color: #fff; border-radius: 10px; box-shadow: 0 0 10px rgba(0,0,0,0.2); }
        img { margin: 10px 0; }
        a { display: inline-block; margin-top: 15px; text-decoration: none; color: #0066cc; font-weight: bold; }
    </style>
</head>
<body>
    <div class="resultado">
        <%= resultado %>
        <br><a href="index.html">Volver</a>
    </div>
</body>
</html>
