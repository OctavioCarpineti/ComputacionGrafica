#version 3.7;

// Configuración global
global_settings {
  assumed_gamma 1.0
}

// Cámara enfocada en los parlantes (vista frontal más alejada)
camera {
  location <0, 3, 12>  // Cambiado: más alejada para mejor vista
  look_at <0, 1, 0>
  angle 45
}

// Luz principal
light_source {
  <5, 8, -5>
  color rgb <1.0, 0.95, 0.9>
  area_light <2, 0, 0> <0, 2, 0> 3, 3
  adaptive 1
}

// Luz ambiental
light_source {
  <-3, 5, -3>
  color rgb <0.3, 0.35, 0.4>
  shadowless
}

// Fondo neutro
sky_sphere {
  pigment {
    color rgb <0.9, 0.9, 0.9>  // Gris claro
  }
}

// Plano base simple
plane {
  y, 0
  texture {
    pigment { color rgb <0.8, 0.8, 0.8> }
    finish { phong 0.2 reflection 0.1 }
  }
}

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
    <-0.55, 0.05, 0.35>, <0.55, 1.45, 0.42>
    texture {
      pigment { color rgb <0.25, 0.25, 0.25> }
      finish { phong 0.4 }
    }
  }
  
  // WOOFER (altavoz grande) - Cono principal
  cylinder {
    <0, 0.6, 0.38>, <0, 0.6, 0.42>, 0.35
    texture {
      pigment { color rgb <0.05, 0.05, 0.05> }  // Marco negro
      finish { phong 0.2 }
    }
  }
  
  // Cono del woofer (parte cónica)
  cone {
    <0, 0.6, 0.42>, 0.3
    <0, 0.6, 0.46>, 0.1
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
    <0, 0.6, 0.46>, <0, 0.6, 0.48>, 0.08
    texture {
      pigment { color rgb <0.4, 0.35, 0.3> }
      finish { phong 0.3 }
    }
  }
  
  // Parrilla protectora del woofer
  difference {
    cylinder {
      <0, 0.6, 0.42>, <0, 0.6, 0.44>, 0.33
    }
    cylinder {
      <0, 0.6, 0.41>, <0, 0.6, 0.45>, 0.31
    }
    texture {
      pigment { color rgb <0.1, 0.1, 0.1> }
      finish { phong 0.6 metallic }
    }
  }
  
  // TWEETER (altavoz pequeño) - Cuerpo
  cylinder {
    <0, 1.2, 0.38>, <0, 1.2, 0.42>, 0.15
    texture {
      pigment { color rgb <0.05, 0.05, 0.05> }
      finish { phong 0.4 }
    }
  }
  
  // Domo del tweeter
  sphere {
    <0, 1.2, 0.43>, 0.08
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
      <0, 1.2, 0.42>, <0, 1.2, 0.44>, 0.12
    }
    cylinder {
      <0, 1.2, 0.41>, <0, 1.2, 0.45>, 0.1
    }
    texture {
      pigment { color rgb <0.2, 0.2, 0.2> }
      finish { phong 0.5 }
    }
  }
  
  // Puerto de bass reflex
  cylinder {
    <0, 0.4, 0.38>, <0, 0.4, 0.42>, 0.1
    texture {
      pigment { color rgb <0.05, 0.05, 0.05> }
      finish { phong 0.2 }
    }
  }
  
  // Interior del puerto (profundidad)
  cylinder {
    <0, 0.4, 0.35>, <0, 0.4, 0.38>, 0.09
    texture {
      pigment { color rgb <0.02, 0.02, 0.02> }
      finish { phong 0.1 }
    }
  }
  
  // Logo/marca simulada
  box {
    <-0.2, 0.1, 0.41>, <0.2, 0.25, 0.415>
    texture {
      pigment { color rgb <0.6, 0.6, 0.6> }
      finish { phong 0.7 }
    }
  }
  
  translate <-3, 0, 0>
}

// PARLANTE DERECHO (Monitor de estudio mejorado)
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
    <-0.55, 0.05, 0.35>, <0.55, 1.45, 0.42>
    texture {
      pigment { color rgb <0.25, 0.25, 0.25> }
      finish { phong 0.4 }
    }
  }
  
  // WOOFER (altavoz grande) - Cono principal
  cylinder {
    <0, 0.6, 0.38>, <0, 0.6, 0.42>, 0.35
    texture {
      pigment { color rgb <0.05, 0.05, 0.05> }  // Marco negro
      finish { phong 0.2 }
    }
  }
  
  // Cono del woofer (parte cónica)
  cone {
    <0, 0.6, 0.42>, 0.3
    <0, 0.6, 0.46>, 0.1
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
    <0, 0.6, 0.46>, <0, 0.6, 0.48>, 0.08
    texture {
      pigment { color rgb <0.4, 0.35, 0.3> }
      finish { phong 0.3 }
    }
  }
  
  // Parrilla protectora del woofer
  difference {
    cylinder {
      <0, 0.6, 0.42>, <0, 0.6, 0.44>, 0.33
    }
    cylinder {
      <0, 0.6, 0.41>, <0, 0.6, 0.45>, 0.31
    }
    texture {
      pigment { color rgb <0.1, 0.1, 0.1> }
      finish { phong 0.6 metallic }
    }
  }
  
  // TWEETER (altavoz pequeño) - Cuerpo
  cylinder {
    <0, 1.2, 0.38>, <0, 1.2, 0.42>, 0.15
    texture {
      pigment { color rgb <0.05, 0.05, 0.05> }
      finish { phong 0.4 }
    }
  }
  
  // Domo del tweeter
  sphere {
    <0, 1.2, 0.43>, 0.08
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
      <0, 1.2, 0.42>, <0, 1.2, 0.44>, 0.12
    }
    cylinder {
      <0, 1.2, 0.41>, <0, 1.2, 0.45>, 0.1
    }
    texture {
      pigment { color rgb <0.2, 0.2, 0.2> }
      finish { phong 0.5 }
    }
  }
  
  // Puerto de bass reflex
  cylinder {
    <0, 0.4, 0.38>, <0, 0.4, 0.42>, 0.1
    texture {
      pigment { color rgb <0.05, 0.05, 0.05> }
      finish { phong 0.2 }
    }
  }
  
  // Interior del puerto (profundidad)
  cylinder {
    <0, 0.4, 0.35>, <0, 0.4, 0.38>, 0.09
    texture {
      pigment { color rgb <0.02, 0.02, 0.02> }
      finish { phong 0.1 }
    }
  }
  
  // Logo/marca simulada
  box {
    <-0.2, 0.1, 0.41>, <0.2, 0.25, 0.415>
    texture {
      pigment { color rgb <0.6, 0.6, 0.6> }
      finish { phong 0.7 }
    }
  }
  
  translate <3, 0, 0>
}