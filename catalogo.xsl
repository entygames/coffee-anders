<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/>
  <xsl:template match="/catalogo">
    <div class="wrap catalog-body">
      <section aria-labelledby="cafes">
        <h2 id="cafes">Cafés en grano</h2>
        <div class="grid">
          <xsl:for-each select="cafe">
            <article class="card" id="{@id}">
              <p class="eyebrow"><xsl:value-of select="origen"/></p>
              <h3><xsl:value-of select="nombre"/></h3>
              <p>Tueste <xsl:value-of select="tueste"/> · <xsl:value-of select="notas"/></p>
              <p class="price">RD$ <xsl:value-of select="precio"/></p>
            </article>
          </xsl:for-each>
        </div>
      </section>
      <section aria-labelledby="comparar">
        <h2 id="comparar">Compara los cafés</h2>
        <div class="table-scroll" role="region" aria-labelledby="comparar" tabindex="0">
          <table>
            <caption>Origen, tueste, notas y precio por bolsa de 250 g</caption>
            <thead><tr>
              <th scope="col">Café</th>
              <th scope="col">Origen</th>
              <th scope="col">Tueste</th>
              <th scope="col">Notas</th>
              <th scope="col">Precio</th>
            </tr></thead>
            <tbody>
              <xsl:for-each select="cafe">
                <tr>
                  <th scope="row"><xsl:value-of select="nombre"/></th>
                  <td><xsl:value-of select="origen"/></td>
                  <td><xsl:value-of select="tueste"/></td>
                  <td><xsl:value-of select="notas"/></td>
                  <td>RD$ <xsl:value-of select="precio"/></td>
                </tr>
              </xsl:for-each>
            </tbody>
          </table>
        </div>
      </section>
    </div>
  </xsl:template>
</xsl:stylesheet>
