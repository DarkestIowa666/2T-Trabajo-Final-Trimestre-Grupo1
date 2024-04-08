"<?xml version='1.0' encoding='UTF-8'>",
<oferta_vehiculos>
{
  for $x in doc("concesionario_cordoba.xml")//coche
  where $x/color/@metalizado = "N"
  return(
    <coche>
    <origen>Córdoba</origen>
    <marca>{$x/marca/text()}</marca>
    <modelo>{$x/marca/@modelo/data()}</modelo>
    <precio_oferta_iva>{$x/precio*(1+21 div 100)*(1-20 div 100)}</precio_oferta_iva>
    </coche>)
}
{
  for $x in doc("concesionario_malaga.xml")//coche
  where $x/marca="Mercedes" and $x/combustible="Electrico"
  return(
    <coche>
    <origen>Malaga</origen>
    <marca>{$x/marca/text()}</marca>
    <modelo>{$x/marca/@modelo/data()}</modelo>
    <precio_oferta_iva>{$x/precio*(1+21 div 100)* (1-20 div 100)}</precio_oferta_iva>
    </coche>)}  
</oferta_vehiculos>