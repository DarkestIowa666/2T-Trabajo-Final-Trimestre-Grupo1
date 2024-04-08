xquery version"1.0" encoding"UTF-8";
"Coches azules de cordoba, es la misma que la 5",
<azules>  {doc("concesionario_cordoba.xml")/concesionario/coche[color="Azul"]/marca/text()}
</azules>