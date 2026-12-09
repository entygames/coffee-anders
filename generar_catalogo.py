"""Valida los datos y genera catalog.html con XSLT."""
from pathlib import Path

from lxml import etree

root = Path(__file__).resolve().parent
parser = etree.XMLParser(resolve_entities=False, no_network=True)
data = etree.parse(root / 'datos.xml', parser)
schema = etree.XMLSchema(etree.parse(root / 'catalogo.xsd', parser))
schema.assertValid(data)
transform = etree.XSLT(etree.parse(root / 'catalogo.xsl', parser))
template = (root / 'catalog.template.html').read_text(encoding='utf-8')
placeholder = '<!-- CATALOGO_XSLT -->'
if template.count(placeholder) != 1:
    raise ValueError('La plantilla debe incluir un marcador CATALOGO_XSLT.')
html = template.replace(placeholder, str(transform(data)).strip())
(root / 'catalog.html').write_text(html, encoding='utf-8')
