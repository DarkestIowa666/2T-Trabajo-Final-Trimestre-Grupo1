"<?xml version='1.0' encoding='UTF-8'>",

<concesionario_unico>

{
  for $x in //coche
  return
  (
    element coche
      {
        attribute matricula {$x/@matricula},
        element marca {$x/marca/text()},
        element modelo {$x/marca/@modelo/data()},
        element precio_iva{
          attribute tipo {"21%"},
          $x/precio*1.21
        },
        $x/combustible
    }    
  )
}

</concesionario_unico>