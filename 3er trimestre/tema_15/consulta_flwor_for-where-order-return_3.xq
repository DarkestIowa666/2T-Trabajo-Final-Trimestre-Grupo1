for $x in /concesionario/coche
where $x/precio>2000
order by $x/marca
return ($x/marca/text(), $x/marca/@modelo)
