"Pokemons de agua femeninos",

<pokemon_agua_femeninos>

{
  for $x in //pokemon
  where $x/@tipo="agua"
  where $x/genero="Femenino"
  return
  (
    
  <nombre numeroPokedex="{$x/nombre/@numeroPokedex/data()}">{$x/nombre/text()}</nombre>
  
  <estado vida="{//estado/puntosVida/text()}">{$x/faseEvolucion/text()}</estado>

  )
}

</pokemon_agua_femeninos>