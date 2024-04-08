"Pokemons de agua femeninos",

<pokemon_agua_femeninos>

{
  for $x in //pokemon
  where $x/@tipo="agua"
  where $x/genero="Femenino"
  return
  (
    element nombre
      {
        attribute numeroPokedex {$x/nombre/@numeroPokedex/data()},
        $x/nombre/text()
      },
    element estado
      {
        attribute vida {$x/estado/puntosVida/text()},
        $x/faseEvolucion/text()
      }
  )
}

</pokemon_agua_femeninos>