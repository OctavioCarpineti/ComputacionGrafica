#version 3.7;

// Configuración global
global_settings {
  assumed_gamma 1.0
}

// CÁMARAS - Diferentes perspectivas (descomenta la que quieras usar)

// Vista 1: Perspectiva diagonal (vista original)
// camera {
//   location <5, 4, -8>
//   look_at <0, 1, 0>
//   angle 45
// }

// Vista 2: Vista frontal - más directa
// camera {
//   location <0, 3, -10>
//   look_at <0, 1, 0>
//   angle 45
// }

// Vista 3: Vista lateral - desde el lado
// camera {
//   location <-8, 3, 2>
//   look_at <0, 1, 0>
//   angle 50
// }

// Vista 4: Vista desde arriba - planta (ACTIVA)
camera {
  location <0, 8, 0>
  look_at <0, 0, 0>
  angle 60
}

// Luz principal del sol
light_source {
  <10, 15, -5>
  color rgb <1.0, 0.9, 0.7>
  area_light <1, 0, 0> <0, 1, 0> 3, 3
  adaptive 1
}

// Luz de relleno suave
light_source {
  <-5, 8, -3>
  color rgb <0.4, 0.3, 0.2>
  shadowless
}

// Fondo de colores cálidos (atardecer)
sky_sphere {
  pigment {
    gradient y
    color_map {
      [0.0 color rgb <1.0, 0.4, 0.1>]  // Naranja intenso abajo
      [0.4 color rgb <1.0, 0.7, 0.3>]  // Amarillo naranja
      [0.7 color rgb <0.9, 0.8, 0.6>]  // Amarillo suave
      [1.0 color rgb <0.7, 0.9, 1.0>]  // Azul claro arriba
    }
    scale 2
    translate -1
  }
}

// PLANO BASE - Suelo reflectante
plane {
  y, 0
  texture {
    pigment { 
      color rgb <0.8, 0.8, 0.9>  // Gris claro
    }
    finish {
      reflection 0.4  // Reflejo moderado
      phong 0.8
      phong_size 60
      specular 0.5
    }
  }
}

// ESFERA ROJA - Posicionada sobre el plano
sphere {
  <-2, 1, 0>, 1  // Centro en x=-2, y=1 (radio), z=0
  texture {
    pigment { color rgb <0.9, 0.2, 0.1> }  // Rojo brillante
    finish {
      reflection 0.3
      phong 1.0
      phong_size 100
      specular 0.8
    }
  }
}

// CILINDRO VERDE - Posicionado sobre el plano
cylinder {
  <0, 0, 0>, <0, 2, 0>, 0.8  // Desde y=0 hasta y=2, radio=0.8
  texture {
    pigment { color rgb <0.1, 0.7, 0.2> }  // Verde brillante
    finish {
      reflection 0.3
      phong 1.0
      phong_size 100
      specular 0.8
    }
  }
}

// CONO AZUL - Posicionado sobre el plano
cone {
  <2, 0, 0>, 1.0    // Base en y=0 con radio=1.0
  <2, 2.5, 0>, 0.0  // Punta en y=2.5 con radio=0.0
  texture {
    pigment { color rgb <0.1, 0.3, 0.9> }  // Azul brillante
    finish {
      reflection 0.3
      phong 1.0
      phong_size 100
      specular 0.8
    }
  }
}