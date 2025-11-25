#version 3.7;

global_settings { assumed_gamma 1.0 }

// ===================
// Cámara y luces
// ===================
camera {
  location <0, 3, -10>
  look_at <0, 3, 0>
}

light_source {
  <-10, 10, -10>
  color rgb <1,1,1>
}

light_source {
  <10, 10, -10>
  color rgb <0.8,0.8,0.8>
}

// ===================
// Texturas base
// ===================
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

// ===================
// Macro Estantería
// ===================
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

    // ===================
    // Libros en cada estante
    // ===================

    // Estante bajo (altura = 0.5 + 0.1 grosor)
    #declare yBase = 0.6; // piso + grosor + margen
    box { <posX-0.7, yBase, -0.7>, <posX-0.5, yBase+1.4, -0.3> texture { LibroRojo } }
    box { <posX-0.5, yBase, -0.7>, <posX-0.3, yBase+1.2, -0.3> texture { LibroAzul } }
    box { <posX-0.3, yBase, -0.7>, <posX-0.1, yBase+1.3, -0.3> texture { LibroVerde } }
    box { <posX-0.1, yBase, -0.7>, <posX+0.1, yBase+1.1, -0.3> texture { LibroAmarillo } }

    // Estante medio (altura = 0.5 + 2.0 + 0.1 grosor)
    #declare yBase = 2.6;
    box { <posX-0.7, yBase, -0.7>, <posX-0.5, yBase+1.4, -0.3> texture { LibroAzul } }
    box { <posX-0.5, yBase, -0.7>, <posX-0.3, yBase+1.2, -0.3> texture { LibroRojo } }
    box { <posX-0.3, yBase, -0.7>, <posX-0.1, yBase+1.3, -0.3> texture { LibroAmarillo } }
    box { <posX-0.1, yBase, -0.7>, <posX+0.1, yBase+1.1, -0.3> texture { LibroVerde } }

    // Estante alto (altura = 0.5 + 4.0 + 0.1 grosor)
    #declare yBase = 4.6;
    box { <posX-0.7, yBase, -0.7>, <posX-0.5, yBase+1.4, -0.3> texture { LibroVerde } }
    box { <posX-0.5, yBase, -0.7>, <posX-0.3, yBase+1.2, -0.3> texture { LibroAmarillo } }
    box { <posX-0.3, yBase, -0.7>, <posX-0.1, yBase+1.3, -0.3> texture { LibroAzul } }
    box { <posX-0.1, yBase, -0.7>, <posX+0.1, yBase+1.1, -0.3> texture { LibroRojo } }
  }
#end

// ===================
// Creación de la escena
// ===================
Estanteria(-5)
Estanteria(5)

// ===================
// Suelo
// ===================
plane {
  y, 0
  texture {
    pigment { color rgb <0.8, 0.8, 0.8> }
    finish { phong 0.2 }
  }
}