xquery version"1.0" encoding"UTF-8";
<html>
  <head>
  </head>
  <body>
    <h1>Informe Pokemons</h1>
    <h2>Estadísticas</h2>
    <div>
      <div>
      <p>Total</p>
      <p>{count(doc("pokedaw.xml")/pokeDAW/pokemon)}</p>
      </div>
      
      <div>
      <p>Fuerza media</p>
      <p>{avg(doc("pokedaw.xml")/pokeDAW/pokemon/fuerza)}</p>
      </div>
      
      <div>
      <p>Nivel máximo</p>
      <p></p>
      </div>
      
      <div>
      <p>Total puntos vida</p>
      <p>{sum(doc("pokedaw.xml")/pokeDAW/pokemon/estado/puntosVida)}</p>
      </div>
      
      <div>
      <p>Pokemon de mayor nivel</p>
      <p></p>
      </div>
      
    </div>
    
    <h2>Cantidad de Pokemon agrupoados por tipo</h2>
    
      <p>De planta hay: {count(doc("pokedaw.xml")/pokeDAW/pokemon/@tipo=plata)}</p>
            <p>De fuego hay: {count(doc("pokedaw.xml")/pokeDAW/pokemon[@tipo=fuego])}</p>
    
  </body>
</html>