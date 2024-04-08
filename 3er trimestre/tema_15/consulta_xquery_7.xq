xquery version"1.0" encoding"UTF-8";
"Coches azules de cordoba",
<azules>  {doc("concesionario_cordoba.xml")/concesionario/coche[color="Azul"]/marca/data()}
</azules>