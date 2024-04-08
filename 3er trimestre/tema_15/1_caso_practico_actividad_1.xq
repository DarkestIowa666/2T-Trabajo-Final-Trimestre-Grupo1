"<?xml version='1.0' encoding='UTF-8'>",

<concesionario_unico>

{
  for $x in //coche
  return
  (
  <coche matricula = "{$x/@matricula}">
  <marca>{$x/marca/text()}</marca>
  <modelo>{$x/marca/@modelo/data()}</modelo> 
  <precio_iva tipo="21%">{$x/precio*1.21}</precio_iva> 
  {$x/combustible}
  </coche>
  )
}

</concesionario_unico>