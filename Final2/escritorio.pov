#version 3.7;

// Configuración global
global_settings {
  assumed_gamma 1.0
}

// Cámara para vista del escritorio completo
camera {
  location <-8, 6, -12>
  look_at <0, 3, 0>
  angle 50
}

// Luz principal de ventana
light_source {
  <-10, 10, -5>
  color rgb <1.0, 0.95, 0.85>
  area_light <3, 0, 0> <0, 3, 0> 4, 4
  adaptive 1
}

// Luz de lámpara de escritorio
light_source {
  <-2, 6, 2>
  color rgb <1.0, 0.8, 0.6>
  shadowless
}

// SUELO DE BIBLIOTECA
plane {
  y, 0
  texture {
    pigment {
      checker
      color rgb <0.8, 0.7, 0.5>  // Beige claro
      color rgb <0.7, 0.6, 0.4>  // Beige oscuro
      scale 2
    }
    finish {
      phong 0.2
      reflection 0.05
    }
  }
}

// PAREDES
// Pared trasera
plane {
  z, 8
  texture {
    pigment { color rgb <0.9, 0.88, 0.82> }  // Crema
    finish { phong 0.1 }
  }
}

// Pared lateral izquierda
plane {
  x, -12
  texture {
    pigment { color rgb <0.85, 0.83, 0.78> }  // Beige pared
    finish { phong 0.1 }
  }
}

// ESCRITORIO BASE - Mesa de madera con patas
union {
  // Superficie de la mesa
  box {
    <-6, 2.5, -3>, <6, 2.7, 3>  // Mesa rectangular elevada
    texture {
      pigment { 
        wood
        color_map {
          [0.0 color rgb <0.6, 0.4, 0.2>]  // Madera oscura
          [0.5 color rgb <0.8, 0.6, 0.3>]  // Madera clara
          [1.0 color rgb <0.7, 0.5, 0.25>] // Madera media
        }
        scale 0.5
        rotate y*30
      }
      finish {
        phong 0.3
        reflection 0.1
      }
    }
  }
  
  // Pata delantera izquierda
  box {
    <-5.5, 0, -2.5>, <-5, 2.5, -2>
    texture {
      pigment { 
        wood
        color_map {
          [0.0 color rgb <0.5, 0.3, 0.15>]  // Madera más oscura para patas
          [0.5 color rgb <0.7, 0.5, 0.25>]  
          [1.0 color rgb <0.6, 0.4, 0.2>] 
        }
        scale 0.3
        rotate y*45
      }
      finish {
        phong 0.4
        reflection 0.05
      }
    }
  }
  
  // Pata delantera derecha
  box {
    <5, 0, -2.5>, <5.5, 2.5, -2>
    texture {
      pigment { 
        wood
        color_map {
          [0.0 color rgb <0.5, 0.3, 0.15>]
          [0.5 color rgb <0.7, 0.5, 0.25>]  
          [1.0 color rgb <0.6, 0.4, 0.2>] 
        }
        scale 0.3
        rotate y*45
      }
      finish {
        phong 0.4
        reflection 0.05
      }
    }
  }
  
  // Pata trasera izquierda
  box {
    <-5.5, 0, 2>, <-5, 2.5, 2.5>
    texture {
      pigment { 
        wood
        color_map {
          [0.0 color rgb <0.5, 0.3, 0.15>]
          [0.5 color rgb <0.7, 0.5, 0.25>]  
          [1.0 color rgb <0.6, 0.4, 0.2>] 
        }
        scale 0.3
        rotate y*45
      }
      finish {
        phong 0.4
        reflection 0.05
      }
    }
  }
  
  // Pata trasera derecha
  box {
    <5, 0, 2>, <5.5, 2.5, 2.5>
    texture {
      pigment { 
        wood
        color_map {
          [0.0 color rgb <0.5, 0.3, 0.15>]
          [0.5 color rgb <0.7, 0.5, 0.25>]  
          [1.0 color rgb <0.6, 0.4, 0.2>] 
        }
        scale 0.3
        rotate y*45
      }
      finish {
        phong 0.4
        reflection 0.05
      }
    }
  }
}

// ESTANTERÍA DE LIBROS (pared izquierda)
union {
  // Estructura principal de la estantería
  box {
    <-11.8, 0, -2>, <-10.5, 8, 6>
    texture {
      pigment { color rgb <0.4, 0.25, 0.15> }  // Madera oscura
      finish { phong 0.3 }
    }
  }
  
  // Libros en estante superior
  union {
    box { <-11.7, 6, -1.5>, <-10.6, 6.8, -1> texture { pigment { color rgb <0.8, 0.2, 0.1> } } }
    box { <-11.7, 6, -1>, <-10.6, 6.8, -0.5> texture { pigment { color rgb <0.1, 0.4, 0.8> } } }
    box { <-11.7, 6, -0.5>, <-10.6, 6.8, 0> texture { pigment { color rgb <0.2, 0.7, 0.2> } } }
    box { <-11.7, 6, 0>, <-10.6, 6.8, 0.5> texture { pigment { color rgb <0.6, 0.3, 0.8> } } }
    box { <-11.7, 6, 0.5>, <-10.6, 6.8, 1> texture { pigment { color rgb <0.8, 0.6, 0.1> } } }
  }
  
  // Libros en estante medio
  union {
    box { <-11.7, 4, -1.5>, <-10.6, 4.8, -0.8> texture { pigment { color rgb <0.7, 0.5, 0.1> } } }
    box { <-11.7, 4, -0.8>, <-10.6, 4.8, -0.3> texture { pigment { color rgb <0.3, 0.1, 0.6> } } }
    box { <-11.7, 4, -0.3>, <-10.6, 4.8, 0.2> texture { pigment { color rgb <0.8, 0.1, 0.4> } } }
    box { <-11.7, 4, 0.2>, <-10.6, 4.8, 0.8> texture { pigment { color rgb <0.1, 0.6, 0.3> } } }
    box { <-11.7, 4, 0.8>, <-10.6, 4.8, 1.3> texture { pigment { color rgb <0.5, 0.2, 0.7> } } }
  }
  
  // Libros en estante inferior
  union {
    box { <-11.7, 2, -1.5>, <-10.6, 2.8, -0.9> texture { pigment { color rgb <0.5, 0.3, 0.1> } } }
    box { <-11.7, 2, -0.9>, <-10.6, 2.8, -0.4> texture { pigment { color rgb <0.2, 0.5, 0.8> } } }
    box { <-11.7, 2, -0.4>, <-10.6, 2.8, 0.1> texture { pigment { color rgb <0.7, 0.2, 0.5> } } }
    box { <-11.7, 2, 0.1>, <-10.6, 2.8, 0.7> texture { pigment { color rgb <0.4, 0.7, 0.2> } } }
    box { <-11.7, 2, 0.7>, <-10.6, 2.8, 1.2> texture { pigment { color rgb <0.6, 0.4, 0.8> } } }
  }
}

// LÁMPARA DE ESCRITORIO
union {
  // Base de la lámpara (ahora sobre el escritorio)
  cylinder {
    <-3, 2.7, 2>, <-3, 3.0, 2>, 0.4
    texture {
      pigment { color rgb <0.6, 0.6, 0.5> }  // Metal
      finish { phong 0.8 reflection 0.3 }
    }
  }
  
  // Brazo de la lámpara
  cylinder {
    <-3, 3.0, 2>, <-2, 6.5, 2>, 0.08
    texture {
      pigment { color rgb <0.3, 0.3, 0.3> }
      finish { phong 0.6 }
    }
  }
  
  // Pantalla de la lámpara
  cone {
    <-2, 6.5, 2>, 0.8
    <-2, 7.5, 2>, 0.4
    texture {
      pigment { color rgb <0.9, 0.9, 0.8> }  // Pantalla crema
      finish { phong 0.2 }
    }
  }
}

// VENTANA (simulada con luz)
box {
  <-11.9, 4, -4>, <-11.85, 7, -1>
  texture {
    pigment { 
      color rgbt <0.8, 0.9, 1.0, 0.7>  // Azul transparente
    }
    finish { 
      phong 0.9 
      reflection 0.1 
    }
  }
}

// SILLA DE OFICINA (movida más atrás)
union {
  // Asiento
  cylinder {
    <-1, 2, -6>, <-1, 2.3, -6>, 1.2
    texture {
      pigment { color rgb <0.2, 0.15, 0.1> }  // Cuero oscuro
      finish { phong 0.4 }
    }
  }
  
  // Respaldo (más separado del asiento)
  box {
    <-2, 2.3, -7.5>, <0, 4, -7>
    texture {
      pigment { color rgb <0.2, 0.15, 0.1> }
      finish { phong 0.4 }
    }
  }
  
  // Base con ruedas
  cylinder {
    <-1, 0.2, -6>, <-1, 1.8, -6>, 0.15
    texture {
      pigment { color rgb <0.3, 0.3, 0.3> }
      finish { phong 0.7 }
    }
  }
  
  // Ruedas
  union {
    cylinder { <-1.5, 0.1, -5.5>, <-1.5, 0.2, -5.5>, 0.1 }
    cylinder { <-0.5, 0.1, -5.5>, <-0.5, 0.2, -5.5>, 0.1 }
    cylinder { <-1.5, 0.1, -6.5>, <-1.5, 0.2, -6.5>, 0.1 }
    cylinder { <-0.5, 0.1, -6.5>, <-0.5, 0.2, -6.5>, 0.1 }
    texture {
      pigment { color rgb <0.1, 0.1, 0.1> }
      finish { phong 0.5 }
    }
  }
}