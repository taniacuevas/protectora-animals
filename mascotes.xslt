<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html lang="ca">
            <head>
                <meta charset="UTF-8"/>
                <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
                <title>Fitxes Veterinàries - Protectora d'Animals</title>
                <!-- Font Lora de Google Fonts -->
                <link rel="preconnect" href="https://fonts.googleapis.com"/>
                <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous"/>
                <link href="https://fonts.googleapis.com/css2?family=Lora:ital,wght@0,400..700;1,400..700&amp;display=swap" rel="stylesheet"/>
                <link rel="stylesheet" href="css/estilos.css"/>
            </head>
            <body>
                <header>
                    <div class="contenidor-header">
                        <div class="marca">
                            <img src="img/logo.png" alt="Logo Protectora" class="logo"/>
                            <h1>Protectora d'Animals</h1>
                        </div>
                        <nav>
                            <div id="google_translate_element"></div>
                            <ul>
                                <li><a href="index.html">Inici</a></li>
                                <li><a href="adopta.html">Adopta</a></li>
                                <li><a href="histories.html">Històries d'èxit</a></li>
                                <li><a href="mascotes.xml" class="actiu">Fitxes veterinàries</a></li>
                            </ul>
                        </nav>
                    </div>
                </header>

                <main class="contenidor">
                    <section class="capcalera-seccio">
                        <h2>Registre Veterinari de les Mascotes</h2>
                        <p>Consulta l'historial mèdic, les vacunes i les revisions de tots els animals registrats al nostre centre.</p>
                    </section>

                    <div class="graella-fitxes">
                        <xsl:apply-templates select="registre_veterinari/mascotes/mascota"/>
                    </div>
                </main>

                <footer>
                    <p>© 2026 Protectora d'Animals · Tots els drets reservats</p>
                </footer>

                <script>
                    function googleTranslateElementInit() {
                        new google.translate.TranslateElement({
                            pageLanguage: 'ca',
                            includedLanguages: 'en,ca,es',
                            layout: google.translate.TranslateElement.InlineLayout.SIMPLE
                        }, 'google_translate_element');
                    }
                </script>
                <script src="https://translate.google.com/translate_a/element.js?cb=googleTranslateElementInit"></script>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="mascota">
        <xsl:variable name="id_actual" select="@id"/>

        <article class="fitxa-veterinaria">
            <div class="fitxa-capcalera">
                <img src="{foto}" alt="Foto de {nom}"/>
                <div class="fitxa-titol">
                    <span class="etiqueta-id"><xsl:value-of select="@id"/></span>
                    <h3><xsl:value-of select="nom"/></h3>
                    <p class="xip"><strong>Xip:</strong> <xsl:value-of select="xip"/></p>
                </div>
            </div>

            <div class="fitxa-dades">
                <h4>Dades generals</h4>
                <ul>
                    <li><strong>Sexe:</strong> <xsl:value-of select="@sexe"/></li>
                    <li><strong>Data de naixement:</strong> <xsl:value-of select="data_naixement"/></li>
                    <li><strong>Pes:</strong> <xsl:value-of select="pes_kg"/> kg</li>
                    <li><strong>Tipus de cabell:</strong> <xsl:value-of select="@tipus_cabell"/></li>
                    
                    <!-- Mostrem el color només si el té posat -->
                    <xsl:if test="color">
                        <li><strong>Color:</strong> <xsl:value-of select="color"/></li>
                    </xsl:if>

                    <li>
                        <strong>Pedigree:</strong> 
                        <xsl:choose>
                            <xsl:when test="pedigree = 'true'"> Sí</xsl:when>
                            <xsl:otherwise> No</xsl:otherwise>
                        </xsl:choose>
                    </li>
                    <li><strong>Responsable / Acollida:</strong> <xsl:value-of select="propietari/nom"/> <xsl:value-of select="propietari/cognom"/> (<xsl:value-of select="propietari/adreca/poblacio"/>)</li>
                </ul>
            </div>

            <div class="fitxa-vacunes">
                <h4>Historial de Vacunes</h4>
                <xsl:choose>
                    <xsl:when test="vacunes/vacuna">
                        <ul>
                            <xsl:for-each select="vacunes/vacuna">
                                <li>
                                    <strong><xsl:value-of select="nom"/></strong>
                                    <xsl:if test="@laboratori">
                                        <span> (<xsl:value-of select="@laboratori"/>)</span>
                                    </xsl:if>
                                    <br/>
                                    <small>Administrada: <xsl:value-of select="data_administracio"/> | Pròxima: <xsl:value-of select="data_propera"/></small>
                                </li>
                            </xsl:for-each>
                        </ul>
                    </xsl:when>
                    <xsl:otherwise>
                        <p class="sense-dades">Cap vacuna registrada actualment.</p>
                    </xsl:otherwise>
                </xsl:choose>
            </div>

            <div class="fitxa-visites">
                <h4>Visites Veterinàries</h4>

                <xsl:choose>
                    <xsl:when test="//visites/visita[@mascota_id = $id_actual]">
                        <xsl:for-each select="//visites/visita[@mascota_id = $id_actual]">
                            <div class="targeta-visita">
                                <div class="visita-top">
                                    <strong><xsl:value-of select="data_visita"/> — <xsl:value-of select="motiu"/></strong>
                                    <xsl:choose>
                                        <xsl:when test="alta = 'true'">
                                            <span class="estat-alta">Alta mèdica</span>
                                        </xsl:when>
                                        <xsl:otherwise>
                                            <span class="estat-seguiment">En seguiment</span>
                                        </xsl:otherwise>
                                    </xsl:choose>
                                </div>
                                <p><strong>Diagnòstic:</strong> <xsl:value-of select="diagnostic"/></p>
                                <p><strong>Tractament:</strong> <xsl:value-of select="tractament"/></p>
                            </div>
                        </xsl:for-each>
                    </xsl:when>
                    <xsl:otherwise>
                        <p class="sense-dades">Sense visites registrades.</p>
                    </xsl:otherwise>
                </xsl:choose>
            </div>
        </article>
    </xsl:template>
</xsl:stylesheet>