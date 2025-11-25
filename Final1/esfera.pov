#version 3.7;

// Configuración global
global_settings {
  assumed_gamma 1.0
}

// Cámara enfocada en la esfera
camera {
  location <-4, 3, -6>
  look_at <-2, 1, 0>
  angle 45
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

// ESFERA ROJA - Objeto principal
sphere {
  <-2, 1, 0>, 1  // Centro en x=-2, y=1 (radio), z=0
  texture {
    pigment { color rgb <0.9, 0.2, 0.1> }  // Rojo brillante
    finish {
      reflection 0.3  // Reflejo del 30%
      phong 1.0       // Brillo especular
      phong_size 100  // Tamaño del brillo
      specular 0.8    // Intensidad especular
    }
  }
}