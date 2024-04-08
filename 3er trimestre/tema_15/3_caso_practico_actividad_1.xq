xquery version"1.0" encoding"UTF-8";
<html>
  <head>
  </head>
  <body>
    <h1>Precio total concesionarios: {sum(doc("concesionario_cordoba.xml")/concesionario/coche/precio)+sum(doc("concesionario_malaga.xml")/concesionario/coche/precio)}</h1>
    <h2>Precio concesionario Córdoba: {sum(doc("concesionario_cordoba.xml")/concesionario/coche/precio)}</h2>
    <h2>Precio concesionario Málaga: {sum(doc("concesionario_malaga.xml")/concesionario/coche/precio)}</h2>
    <hr/>
    <h2>Coches metalizados={count(doc("concesionario_cordoba.xml")/concesionario/coche/color[@metalizado="S"])+ count(doc("concesionario_malaga.xml")/concesionario/coche/color[@metalizado="S"])}</h2>
    <h2>Coches no metalizados= {count(doc("concesionario_cordoba.xml")/concesionario/coche/color[@metalizado="N"])+ count(doc("concesionario_malaga.xml")/concesionario/coche/color[@metalizado="N"])} </h2>
    <table>
      <tr>
        <th>Concesionario</th>
        <th>Marca</th>
        <th>Modelo</th>
        <th>Matricula</th>
        <th>Precio con IVA</th>
      </tr>
      {for $x in doc("concesionario_cordoba.xml")/concesionario/coche
      order by $x/precio descending
      return 
        <tr>
          <td>{"Córdoba"}</td>
          <td>{$x/marca/text()}</td>
          <td>{$x/marca/@modelo/data()}</td> 
          <td>{$x/@matricula/data()}</td>
          <td>{$x/precio*1.21}</td>
        </tr>
      }
      {for $x in doc("concesionario_malaga.xml")/concesionario/coche
      order by $x/precio descending
      return 
        <tr>
          <td>{"Málaga"}</td>
          <td>{$x/marca/text()}</td>
          <td>{$x/marca/@modelo/data()}</td> 
          <td>{$x/@matricula/data()}</td>
          <td>{$x/precio*1.21}</td>
        </tr>
      }
    </table>
  </body>
</html>