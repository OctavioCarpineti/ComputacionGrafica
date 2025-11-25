#version 3.7;

// Configuración global
global_settings {
  assumed_gamma 1.0
}

// Cámara enfocada en el setup tecnológico (más alejada para mejor vista)
camera {
  location <0, 6, -15>
  look_at <0, 2, 0>
  angle 45
}

// Luz principal (luz de oficina)
light_source {
  <5, 10, -8>
  color rgb <1.0, 0.95, 0.9>
  area_light <2, 0, 0> <0, 2, 0> 3, 3
  adaptive 1
}

// Luz ambiental suave
light_source {
  <-3, 6, -5>
  color rgb <0.3, 0.35, 0.4>
  shadowless
}

// Fondo neutro
sky_sphere {
  pigment {
    color rgb <0.9, 0.85, 0.8>  // Beige cálido
  }
}

// Base simple para mostrar el setup
plane {
  y, 0
  texture {
    pigment { color rgb <0.8, 0.8, 0.8> }
    finish { phong 0.2 reflection 0.1 }
  }
}

// MONITOR PRINCIPAL - Monitor LCD
union {
  // Base del monitor (más chica)
  cylinder {
    <0, 0, 0>, <0, 0.8, 0>, 0.5
    texture {
      pigment { color rgb <0.1, 0.1, 0.1> }  // Negro
      finish { phong 0.6 reflection 0.2 }
    }
  }
  
  // Soporte del monitor
  cylinder {
    <0, 0.8, 0>, <0, 3.2, 0>, 0.2
    texture {
      pigment { color rgb <0.15, 0.15, 0.15> }
      finish { phong 0.5 }
    }
  }
  
  // Pantalla del monitor (más alta)
  box {
    <-2.5, 2.7, -0.3>, <2.5, 5.2, -0.1>
    texture {
      pigment { color rgb <0.05, 0.05, 0.05> }  // Pantalla negra
      finish { phong 0.8 reflection 0.1 }
    }
  }
  
  // Marco del monitor (más alto)
  difference {
    box { <-2.7, 2.5, -0.35>, <2.7, 5.4, -0.05> }
    box { <-2.5, 2.7, -0.4>, <2.5, 5.2, 0> }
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
    <-1.5, 0, -2>, <1.5, 0.15, -0.5>
    texture {
      pigment { color rgb <0.08, 0.08, 0.08> }
      finish { phong 0.4 reflection 0.1 }
    }
  }
  
  // Teclas del teclado (fila superior - números)
  #declare I = 0;
  #while (I < 10)
    box {
      <-1.2 + I*0.24, 0.15, -1.8>, <-1.05 + I*0.24, 0.25, -1.65>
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
      <-1.1 + I*0.22, 0.15, -1.5>, <-0.95 + I*0.22, 0.25, -1.35>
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
      <-1.0 + I*0.22, 0.15, -1.2>, <-0.85 + I*0.22, 0.25, -1.05>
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
      <-0.9 + I*0.22, 0.15, -0.9>, <-0.75 + I*0.22, 0.25, -0.75>
      texture {
        pigment { color rgb <0.15, 0.15, 0.15> }
        finish { phong 0.6 }
      }
    }
    #declare I = I + 1;
  #end
  
  // Barra espaciadora
  box {
    <-0.6, 0.15, -0.6>, <0.6, 0.25, -0.55>
    texture {
      pigment { color rgb <0.15, 0.15, 0.15> }
      finish { phong 0.6 }
    }
  }
}

// MOUSE (más grande)
sphere {
  <2.5, 0.1, -1.2>, 0.25
  texture {
    pigment { color rgb <0.15, 0.15, 0.15> }
    finish { phong 0.5 }
  }
}

// PC TOWER (CPU) - con mucha más profundidad
box {
  <4, 0, -2>, <5.5, 3.3, 1.5>
  texture {
    pigment { color rgb <0.05, 0.05, 0.05> }
    finish { phong 0.6 reflection 0.1 }
  }
}

// WEBCAM en el monitor (ajustada a la nueva altura)
cylinder {
  <0, 5.3, -0.2>, <0, 5.5, -0.2>, 0.1
  texture {
    pigment { color rgb <0.1, 0.1, 0.1> }
    finish { phong 0.5 }
  }
}

// CABLES (decorativos) - Solo cable del monitor (mouse inalámbrico), ajustado al PC más profundo
union {
  // Cable del monitor
  cylinder {
    <0, 0, 1>, <4.2, 0, 0.5>, 0.02
    texture {
      pigment { color rgb <0.1, 0.1, 0.1> }
    }
  }
}