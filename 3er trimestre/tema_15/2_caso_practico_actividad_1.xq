declare variable $descuento := 20;
declare variable $tipo_iva := 21;
<oferta>
{
  for $x in doc("concesionario_malaga.xml")//coche
  where $x/marca="Mercedes" and $x/combustible="Electrico"
  return(
    <origen>Málaga</origen>
    <marca>{$x/marca/text()}</marca>
    <modelo>{$x/marca/@modelo/data()}</modelo>
    <precio_oferta_iva>{$x/precio*(1+$tipo_iva div 100)*(1-$descuento div 100)}</precio_oferta_iva>
    </coche> 
  )
}
{
  for $x in doc("concesionario_cordoba.xml")//coche
  where $x/color/@metalizado = "N"
  return (
    <coche>
    <origen>Córdoba</origen>
    <marca>{$x/marca/text()}</marca>
    <modelo>{$x/marca/@modelo/data()}</modelo>
    <precio_oferta_iva>{$x/precio*(1+$tipo_iva div 100)*(1-$descuento div 100)}</precio_oferta_iva>
    </coche>
  )
}


</oferta>