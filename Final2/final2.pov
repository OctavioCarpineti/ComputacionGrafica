#version 3.7;

// Configuración global
global_settings {
  assumed_gamma 1.0
}

// Configuración de cámara - MÚLTIPLES PERSPECTIVAS DISPONIBLES
// ================================================================
// Descomenta la cámara que desees usar:

// VISTA GENERAL (activa) - Vista panorámica del setup completo
/*
camera {
  location <0, 8, -23> // Más alejada y ligeramente más alta
  look_at <0, 3, 0>    // Mirada ajustada para incluir escritorio y estanterías
  angle 55             // Ángulo más amplio para cubrir mayor campo visual
}
*/

// VISTA FRONTAL - Perspectiva de usuario frente al escritorio
/*
camera {
  location <0, 6, -12>   // Posición frontal, altura de usuario sentado
  look_at <0, 3.5, 0>   // Mirando directamente al monitor
  angle 50              // Ángulo natural de visión
}
*/

// VISTA LATERAL IZQUIERDA - Perfil del setup

/*
camera {
  location <-3, 6, 0>  // 20 unidades a la izquierda, altura 6, centrada en Z
  look_at <0, 2, 0>     // Mira hacia el centro de la escena
  angle 60
}
*/


// VISTA LATERAL DERECHA - Perfil opuesto

camera {
  location <8, 6, -12>    // Desplazada 8 unidades a la derecha
  look_at <0, 3.5, 0>     // Mira al centro de la escena
  angle 50
}

// VISTA DESDE ARRIBA - Planta del escritorio
/*
camera {
  location <0, 15, 0>   // Directamente arriba
  look_at <0, 2.7, 0>   // Mirando la superficie del escritorio
  angle 70              // Ángulo amplio para ver todo desde arriba
}
*/

// VISTA DIAGONAL SUPERIOR - Perspectiva arquitectónica
/*
camera {
  location <8, 8, -12>  // Diagonal superior derecha
  look_at <0, 2, 0>     // Mirando al centro del setup
  angle 55              // Ángulo equilibrado
}
*/

// VISTA DE DETALLE - Enfoque en monitor y teclado
/*
camera {
  location <0, 4, -5>   // Más cerca del monitor
  look_at <0, 4.5, 0>   // Mirando directamente al monitor
  angle 40              // Ángulo más cerrado para detalle
}
*/

// Luz principal de ventana
light_source {
  <-10, 12, -5>
  color rgb <1.0, 0.95, 0.85>
  area_light <3, 0, 0> <0, 3, 0> 4, 4
  adaptive 1
}

// Luz de lámpara de escritorio
light_source {
  <-2, 7.5, 2>
  color rgb <1.0, 0.8, 0.6>
  shadowless
}

// Luz ambiental suave
light_source {
  <5, 8, -8>
  color rgb <0.3, 0.35, 0.4>
  shadowless
}


// ==================== TEXTURAS DE LIBROS Y MADERA ====================
#declare MaderaColor = texture {
  pigment { color rgb <0.55, 0.27, 0.07> }
  finish { phong 0.3 }
};

#declare LibroRojo = texture {
  pigment { color rgb <0.8, 0.2, 0.2> }
  finish { phong 0.5 }
};

#declare LibroAzul = texture {
  pigment { color rgb <0.2, 0.2, 0.8> }
  finish { phong 0.5 }
};

#declare LibroVerde = texture {
  pigment { color rgb <0.2, 0.8, 0.2> }
  finish { phong 0.5 }
};

#declare LibroAmarillo = texture {
  pigment { color rgb <0.9, 0.9, 0.2> }
  finish { phong 0.5 }
};


// ==================== MACRO ESTANTERÍA ====================
#macro Estanteria(posX)
  union {
    // Paneles laterales
    box { <posX-0.8, 0, -0.8>, <posX-0.7, 6, 0.8> texture { MaderaColor } }
    box { <posX+0.7, 0, -0.8>, <posX+0.8, 6, 0.8> texture { MaderaColor } }
    
    // Panel trasero
    box { <posX-0.8, 0, 0.7>, <posX+0.8, 6, 0.8> texture { MaderaColor } }
    
    // Estantes horizontales (3 niveles)
    #declare yNivel = 0.5;
    #while (yNivel < 6)
      box { <posX-0.8, yNivel, -0.8>, <posX+0.8, yNivel+0.1, 0.8> texture { MaderaColor } }
      #declare yNivel = yNivel + 2.0;
    #end

    // ====================
    // Libros en cada estante
    // ====================
    #declare alturasEstante = array[3] {0.6, 2.6, 4.6}; // alturas base para libros

    #declare i = 0;
    #while (i < 3)
      #declare yBase = alturasEstante[i];
      // 4 libros por estante
      box { <posX-0.7, yBase, -0.7>, <posX-0.5, yBase+1.4, -0.3> texture { LibroRojo } }
      box { <posX-0.5, yBase, -0.7>, <posX-0.3, yBase+1.2, -0.3> texture { LibroAzul } }
      box { <posX-0.3, yBase, -0.7>, <posX-0.1, yBase+1.3, -0.3> texture { LibroVerde } }
      box { <posX-0.1, yBase, -0.7>, <posX+0.1, yBase+1.1, -0.3> texture { LibroAmarillo } }
      #declare i = i + 1;
    #end
  }
#end


// ==================== AMBIENTE Y MOBILIARIO ====================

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

// ==================== ESTANTERÍAS ====================
Estanteria(-7)
Estanteria(7)


// ========================
// LÁMPARA DE ESCRITORIO
union {
  // Base de la lámpara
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

// VENTANA (simulada)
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

// ==========================
// SILLA DE OFICINA (mejorada)
union {
  // Asiento
  cylinder {
    <-1, 2, -4>, <-1, 2.3, -4>, 1.2
    texture {
      pigment { color rgb <0.2, 0.15, 0.1> }  // Cuero oscuro
      finish { phong 0.4 }
    }
  }
  
  // Respaldo mejorado con curvatura (movido más hacia atrás)
  union {
    // Parte principal del respaldo
    box {
      <-1.8, 2.3, -4.6>, <-0.2, 4.2, -4.2>
      texture {
        pigment { color rgb <0.2, 0.15, 0.1> }
        finish { phong 0.4 }
      }
    }
    
    // Acolchado superior del respaldo
    cylinder {
      <-1.8, 3.8, -4.4>, <-0.2, 3.8, -4.4>, 0.15
      texture {
        pigment { color rgb <0.25, 0.2, 0.15> }
        finish { phong 0.3 }
      }
    }
    
    // Soporte lumbar
    cylinder {
      <-1.6, 3.2, -4.4>, <-0.4, 3.2, -4.4>, 0.12
      texture {
        pigment { color rgb <0.25, 0.2, 0.15> }
        finish { phong 0.3 }
      }
    }
  }
  
  // Base con ruedas
  cylinder {
    <-1, 0.2, -4>, <-1, 1.8, -4>, 0.15
    texture {
      pigment { color rgb <0.3, 0.3, 0.3> }
      finish { phong 0.7 }
    }
  }
  
  // Ruedas
  union {
    cylinder { <-1.5, 0.1, -3.5>, <-1.5, 0.2, -3.5>, 0.1 }
    cylinder { <-0.5, 0.1, -3.5>, <-0.5, 0.2, -3.5>, 0.1 }
    cylinder { <-1.5, 0.1, -4.5>, <-1.5, 0.2, -4.5>, 0.1 }
    cylinder { <-0.5, 0.1, -4.5>, <-0.5, 0.2, -4.5>, 0.1 }
    cylinder { <-1, 0.1, -3.3>, <-1, 0.2, -3.3>, 0.1 }  // Rueda central delantera
    texture {
      pigment { color rgb <0.1, 0.1, 0.1> }
      finish { phong 0.5 }
    }
  }
  
  // Brazos de la silla
  union {
    // Brazo izquierdo
    box {
      <-2.2, 2.3, -4.5>, <-1.8, 2.8, -3.5>
      texture {
        pigment { color rgb <0.2, 0.15, 0.1> }
        finish { phong 0.4 }
      }
    }
    
    // Brazo derecho
    box {
      <-0.2, 2.3, -4.5>, <0.2, 2.8, -3.5>
      texture {
        pigment { color rgb <0.2, 0.15, 0.1> }
        finish { phong 0.4 }
      }
    }
  }
}

// ========================================================================
// ============================== SETUP ===================================
// ========================================================================


// MONITOR PRINCIPAL - Monitor LCD (mejorado)
union {
  // Base del monitor (más pequeña)
  cylinder {
    <0, 2.7, 0>, <0, 3.2, 0>, 0.4
    texture {
      pigment { color rgb <0.1, 0.1, 0.1> }  // Negro
      finish { phong 0.6 reflection 0.2 }
    }
  }
  
  // Soporte del monitor
  cylinder {
    <0, 3.2, 0>, <0, 4.5, 0>, 0.15
    texture {
      pigment { color rgb <0.15, 0.15, 0.15> }
      finish { phong 0.5 }
    }
  }
  
  // Pantalla del monitor
  box {
    <-2.2, 4.0, -0.3>, <2.2, 6.2, -0.1>
    texture {
      pigment { color rgb <0.05, 0.05, 0.05> }  // Pantalla negra
      finish { phong 0.8 reflection 0.1 }
    }
  }
  
  // Marco del monitor
  difference {
    box { <-2.4, 3.8, -0.35>, <2.4, 6.4, -0.05> }
    box { <-2.2, 4.0, -0.4>, <2.2, 6.2, 0> }
    texture {
      pigment { color rgb <0.2, 0.2, 0.2> }
      finish { phong 0.7 }
    }
  }
  
  translate <0, 0, 1>
}

// TECLADO con teclas detalladas
union {
  // Base del teclado
  box {
    <-1.5, 2.7, -2>, <1.5, 2.85, -0.5>
    texture {
      pigment { color rgb <0.08, 0.08, 0.08> }
      finish { phong 0.4 reflection 0.1 }
    }
  }
  
  // Teclas del teclado (fila superior - números)
  #declare I = 0;
  #while (I < 10)
    box {
      <-1.2 + I*0.24, 2.85, -1.8>, <-1.05 + I*0.24, 2.95, -1.65>
      texture {
        pigment { color rgb <0.15, 0.15, 0.15> }
        finish { phong 0.6 }
      }
    }
    #declare I = I + 1;
  #end
  
  // Teclas del teclado (fila QWERTY)
  #declare I = 0;
  #while (I < 10)
    box {
      <-1.1 + I*0.22, 2.85, -1.5>, <-0.95 + I*0.22, 2.95, -1.35>
      texture {
        pigment { color rgb <0.15, 0.15, 0.15> }
        finish { phong 0.6 }
      }
    }
    #declare I = I + 1;
  #end
  
  // Teclas del teclado (fila ASDF)
  #declare I = 0;
  #while (I < 9)
    box {
      <-1.0 + I*0.22, 2.85, -1.2>, <-0.85 + I*0.22, 2.95, -1.05>
      texture {
        pigment { color rgb <0.15, 0.15, 0.15> }
        finish { phong 0.6 }
      }
    }
    #declare I = I + 1;
  #end
  
  // Teclas del teclado (fila ZXCV)
  #declare I = 0;
  #while (I < 8)
    box {
      <-0.9 + I*0.22, 2.85, -0.9>, <-0.75 + I*0.22, 2.95, -0.75>
      texture {
        pigment { color rgb <0.15, 0.15, 0.15> }
        finish { phong 0.6 }
      }
    }
    #declare I = I + 1;
  #end
  
  // Barra espaciadora
  box {
    <-0.6, 2.85, -0.6>, <0.6, 2.95, -0.55>
    texture {
      pigment { color rgb <0.15, 0.15, 0.15> }
      finish { phong 0.6 }
    }
  }
}

// MOUSE 
sphere {
  <2.5, 2.8, -1.2>, 0.25
  texture {
    pigment { color rgb <0.15, 0.15, 0.15> }
    finish { phong 0.5 }
  }
}

// PC TOWER (CPU) 
box {
  <3, 0, -1>, <4.5, 2.2, 1.5>
  texture {
    pigment { color rgb <0.05, 0.05, 0.05> }
    finish { phong 0.6 reflection 0.1 }
  }
}


// ========================================================================
// ==================== PARLANTES/MONITORES DE ESTUDIO ====================
// ========================================================================


// PARLANTE IZQUIERDO (Monitor de estudio mejorado)
union {
  // Cuerpo principal del gabinete
  box {
    <-0.6, 0, -0.4>, <0.6, 1.5, 0.4>
    texture {
      pigment { 
        color rgb <0.15, 0.15, 0.15>  // Gris más claro que negro puro
      }
      finish { 
        phong 0.3 
        reflection 0.05
      }
    }
  }
  
  // Bisel frontal
  box {
    <-0.55, 0.05, -0.42>, <0.55, 1.45, -0.35>
    texture {
      pigment { color rgb <0.25, 0.25, 0.25> }
      finish { phong 0.4 }
    }
  }
  
  // WOOFER (altavoz grande) - Cono principal (bajado y rotado)
  cylinder {
    <0, 0.6, -0.42>, <0, 0.6, -0.38>, 0.35
    texture {
      pigment { color rgb <0.05, 0.05, 0.05> }  // Marco negro
      finish { phong 0.2 }
    }
  }
  
  // Cono del woofer (parte cónica)
  cone {
    <0, 0.6, -0.42>, 0.3
    <0, 0.6, -0.46>, 0.1
    texture {
      pigment { 
        color rgb <0.3, 0.25, 0.2>  // Color papel/cartón
      }
      finish { 
        phong 0.1
        diffuse 0.8
      }
      normal {
        radial 0.3
        frequency 20
        scale 0.1
      }
    }
  }
  
  // Centro del woofer (dust cap)
  cylinder {
    <0, 0.6, -0.46>, <0, 0.6, -0.48>, 0.08
    texture {
      pigment { color rgb <0.4, 0.35, 0.3> }
      finish { phong 0.3 }
    }
  }
  
  // Parrilla protectora del woofer
  difference {
    cylinder {
      <0, 0.6, -0.42>, <0, 0.6, -0.44>, 0.33
    }
    cylinder {
      <0, 0.6, -0.41>, <0, 0.6, -0.45>, 0.31
    }
    texture {
      pigment { color rgb <0.1, 0.1, 0.1> }
      finish { phong 0.6 metallic }
    }
  }
  
  // TWEETER (altavoz pequeño) - Cuerpo
  cylinder {
    <0, 1.2, -0.42>, <0, 1.2, -0.38>, 0.15
    texture {
      pigment { color rgb <0.05, 0.05, 0.05> }
      finish { phong 0.4 }
    }
  }
  
  // Domo del tweeter
  sphere {
    <0, 1.2, -0.43>, 0.08
    texture {
      pigment { color rgb <0.9, 0.9, 0.85> }  // Domo metálico claro
      finish { 
        phong 0.8 
        reflection 0.3
        metallic
      }
    }
  }
  
  // Protector del tweeter
  difference {
    cylinder {
      <0, 1.2, -0.42>, <0, 1.2, -0.44>, 0.12
    }
    cylinder {
      <0, 1.2, -0.41>, <0, 1.2, -0.45>, 0.1
    }
    texture {
      pigment { color rgb <0.2, 0.2, 0.2> }
      finish { phong 0.5 }
    }
  }
  
  // Puerto de bass reflex
  cylinder {
    <0, 0.4, -0.42>, <0, 0.4, -0.38>, 0.1
    texture {
      pigment { color rgb <0.05, 0.05, 0.05> }
      finish { phong 0.2 }
    }
  }
  
  // Interior del puerto (profundidad)
  cylinder {
    <0, 0.4, -0.35>, <0, 0.4, -0.38>, 0.09
    texture {
      pigment { color rgb <0.02, 0.02, 0.02> }
      finish { phong 0.1 }
    }
  }
  
  translate <-4, 2.7, 1.5>
}

// PARLANTE DERECHO 
union {
  // Cuerpo principal del gabinete
  box {
    <-0.6, 0, -0.4>, <0.6, 1.5, 0.4>
    texture {
      pigment { 
        color rgb <0.15, 0.15, 0.15>  // Gris más claro que negro puro
      }
      finish { 
        phong 0.3 
        reflection 0.05
      }
    }
  }
  
  // Bisel frontal
  box {
    <-0.55, 0.05, -0.42>, <0.55, 1.45, -0.35>
    texture {
      pigment { color rgb <0.25, 0.25, 0.25> }
      finish { phong 0.4 }
    }
  }
  
  // WOOFER (altavoz grande) - Cono principal (bajado y rotado)
  cylinder {
    <0, 0.6, -0.42>, <0, 0.6, -0.38>, 0.35
    texture {
      pigment { color rgb <0.05, 0.05, 0.05> }  // Marco negro
      finish { phong 0.2 }
    }
  }
  
  // Cono del woofer (parte cónica)
  cone {
    <0, 0.6, -0.42>, 0.3
    <0, 0.6, -0.46>, 0.1
    texture {
      pigment { 
        color rgb <0.3, 0.25, 0.2>  // Color papel/cartón
      }
      finish { 
        phong 0.1
        diffuse 0.8
      }
      normal {
        radial 0.3
        frequency 20
        scale 0.1
      }
    }
  }
  
  // Centro del woofer (dust cap)
  cylinder {
    <0, 0.6, -0.46>, <0, 0.6, -0.48>, 0.08
    texture {
      pigment { color rgb <0.4, 0.35, 0.3> }
      finish { phong 0.3 }
    }
  }
  
  
  // TWEETER (altavoz pequeño) - Cuerpo
  cylinder {
    <0, 1.2, -0.42>, <0, 1.2, -0.38>, 0.15
    texture {
      pigment { color rgb <0.05, 0.05, 0.05> }
      finish { phong 0.4 }
    }
  }
  
  // Domo del tweeter
  sphere {
    <0, 1.2, -0.43>, 0.08
    texture {
      pigment { color rgb <0.9, 0.9, 0.85> }  // Domo metálico claro
      finish { 
        phong 0.8 
        reflection 0.3
        metallic
      }
    }
  }
  
  // Protector del tweeter
  difference {
    cylinder {
      <0, 1.2, -0.42>, <0, 1.2, -0.44>, 0.12
    }
    cylinder {
      <0, 1.2, -0.41>, <0, 1.2, -0.45>, 0.1
    }
    texture {
      pigment { color rgb <0.2, 0.2, 0.2> }
      finish { phong 0.5 }
    }
  }
  
  // Puerto de bass reflex
  cylinder {
    <0, 0.4, -0.42>, <0, 0.4, -0.38>, 0.1
    texture {
      pigment { color rgb <0.05, 0.05, 0.05> }
      finish { phong 0.2 }
    }
  }
  
  // Interior del puerto (profundidad)
  cylinder {
    <0, 0.4, -0.35>, <0, 0.4, -0.38>, 0.09
    texture {
      pigment { color rgb <0.02, 0.02, 0.02> }
      finish { phong 0.1 }
    }
  }
  
  translate <4, 2.7, 1.5>
}

