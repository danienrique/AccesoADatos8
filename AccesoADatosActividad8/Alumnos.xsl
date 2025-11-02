<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
<xsl:output method="html" indent="yes"/>

<xsl:template match="/">
<html>
<head>
    <title>Listado de Alumnos</title>
    <meta charset="UTF-8"/>
    <style>
        table {
            border-collapse: collapse;
            width: 100%;
        }
        th, td {
            border: 1px solid #000;
            padding: 6px;
            text-align: left;
        }
        th {
            background-color: #ddd;
        }
    </style>
</head>

<body>
    <h2>Listado de Alumnos</h2>
    <table>
        <tr>
            <th>NIA</th>
            <th>Nombre</th>
            <th>Apellidos</th>
            <th>Género</th>
            <th>Fecha de Nacimiento</th>
            <th>Ciclo</th>
            <th>Curso</th>
            <th>Grupo</th>
        </tr>

        <xsl:for-each select="Alumnos/alumno">
        <tr>
            <td><xsl:value-of select="nia"/></td>
            <td><xsl:value-of select="Nombre"/></td>
            <td><xsl:value-of select="Apellidos"/></td>
            <td><xsl:value-of select="Genero"/></td>
            <td><xsl:value-of select="FechaNacimiento"/></td>
            <td><xsl:value-of select="Ciclo"/></td>
            <td><xsl:value-of select="Curso"/></td>
            <td><xsl:value-of select="Grupo"/></td>
        </tr>
        </xsl:for-each>

    </table>
</body>
</html>
</xsl:template>

</xsl:stylesheet>
