/// Utility functions module
/// Provides auxiliary functions for vector operations, unit conversions, numerical calculations, etc.

///|
/// 3D vector structure
pub struct Vec3 {
  x : Double
  y : Double
  z : Double
}

///|
/// Create a 3D vector
pub fn vec3(x : Double, y : Double, z : Double) -> Vec3 {
  Vec3::{ x, y, z }
}

///|
/// Zero vector
pub fn vec3_zero() -> Vec3 {
  Vec3::{ x: 0.0, y: 0.0, z: 0.0 }
}

///|
/// Unit vector (x direction)
pub fn vec3_unit_x() -> Vec3 {
  Vec3::{ x: 1.0, y: 0.0, z: 0.0 }
}

///|
/// Unit vector (y direction)
pub fn vec3_unit_y() -> Vec3 {
  Vec3::{ x: 0.0, y: 1.0, z: 0.0 }
}

///|
/// Unit vector (z direction)
pub fn vec3_unit_z() -> Vec3 {
  Vec3::{ x: 0.0, y: 0.0, z: 1.0 }
}

///|
/// Vector addition
pub fn vec3_add(a : Vec3, b : Vec3) -> Vec3 {
  Vec3::{ x: a.x + b.x, y: a.y + b.y, z: a.z + b.z }
}

///|
/// Vector subtraction
pub fn vec3_sub(a : Vec3, b : Vec3) -> Vec3 {
  Vec3::{ x: a.x - b.x, y: a.y - b.y, z: a.z - b.z }
}

///|
/// Vector scalar multiplication
pub fn vec3_scale(v : Vec3, s : Double) -> Vec3 {
  Vec3::{ x: v.x * s, y: v.y * s, z: v.z * s }
}

///|
/// Vector dot product (inner product)
pub fn vec3_dot(a : Vec3, b : Vec3) -> Double {
  a.x * b.x + a.y * b.y + a.z * b.z
}

///|
/// Vector cross product (outer product)
pub fn vec3_cross(a : Vec3, b : Vec3) -> Vec3 {
  Vec3::{
    x: a.y * b.z - a.z * b.y,
    y: a.z * b.x - a.x * b.z,
    z: a.x * b.y - a.y * b.x,
  }
}

///|
/// Vector magnitude (length)
pub fn vec3_magnitude(v : Vec3) -> Double {
  Double::sqrt(v.x * v.x + v.y * v.y + v.z * v.z)
}

///|
/// Square of vector magnitude (avoids square root operation)
pub fn vec3_magnitude_sq(v : Vec3) -> Double {
  v.x * v.x + v.y * v.y + v.z * v.z
}

///|
/// Vector normalization (unit vector)
pub fn vec3_normalize(v : Vec3) -> Vec3 {
  let mag = vec3_magnitude(v)
  if mag > 0.0 {
    Vec3::{ x: v.x / mag, y: v.y / mag, z: v.z / mag }
  } else {
    vec3_zero()
  }
}

///|
/// Angle between vectors (radians)
pub fn vec3_angle(a : Vec3, b : Vec3) -> Double {
  let dot = vec3_dot(a, b)
  let mag_a = vec3_magnitude(a)
  let mag_b = vec3_magnitude(b)
  if mag_a > 0.0 && mag_b > 0.0 {
    let cos_angle = dot / (mag_a * mag_b)
    // Clamp to [-1, 1] range to avoid numerical errors
    let clamped = if cos_angle > 1.0 {
      1.0
    } else if cos_angle < -1.0 {
      -1.0
    } else {
      cos_angle
    }
    @math.acos(clamped)
  } else {
    0.0
  }
}

///|
/// Convert degrees to radians
pub fn deg_to_rad(degrees : Double) -> Double {
  degrees * 3.141592653589793 / 180.0
}

///|
/// Convert radians to degrees
pub fn rad_to_deg(radians : Double) -> Double {
  radians * 180.0 / 3.141592653589793
}

///|
/// Convert meters to centimeters
pub fn m_to_cm(meters : Double) -> Double {
  meters * 100.0
}

///|
/// Convert centimeters to meters
pub fn cm_to_m(centimeters : Double) -> Double {
  centimeters / 100.0
}

///|
/// Convert meters to millimeters
pub fn m_to_mm(meters : Double) -> Double {
  meters * 1000.0
}

///|
/// Convert millimeters to meters
pub fn mm_to_m(millimeters : Double) -> Double {
  millimeters / 1000.0
}

///|
/// Convert meters to kilometers
pub fn m_to_km(meters : Double) -> Double {
  meters / 1000.0
}

///|
/// Convert kilometers to meters
pub fn km_to_m(kilometers : Double) -> Double {
  kilometers * 1000.0
}

///|
/// Convert Coulombs to microcoulombs
pub fn c_to_uc(coulombs : Double) -> Double {
  coulombs * 1.0e6
}

///|
/// Convert microcoulombs to Coulombs
pub fn uc_to_c(microcoulombs : Double) -> Double {
  microcoulombs / 1.0e6
}

///|
/// Convert Coulombs to nanocoulombs
pub fn c_to_nc(coulombs : Double) -> Double {
  coulombs * 1.0e9
}

///|
/// Convert nanocoulombs to Coulombs
pub fn nc_to_c(nanocoulombs : Double) -> Double {
  nanocoulombs / 1.0e9
}

///|
/// Convert Volts to kilovolts
pub fn v_to_kv(volts : Double) -> Double {
  volts / 1000.0
}

///|
/// Convert kilovolts to Volts
pub fn kv_to_v(kilovolts : Double) -> Double {
  kilovolts * 1000.0
}

///|
/// Convert Volts to millivolts
pub fn v_to_mv(volts : Double) -> Double {
  volts * 1000.0
}

///|
/// Convert millivolts to Volts
pub fn mv_to_v(millivolts : Double) -> Double {
  millivolts / 1000.0
}

///|
/// Convert Amperes to milliamperes
pub fn a_to_ma(amperes : Double) -> Double {
  amperes * 1000.0
}

///|
/// Convert milliamperes to Amperes
pub fn ma_to_a(milliamperes : Double) -> Double {
  milliamperes / 1000.0
}

///|
/// Convert Amperes to microamperes
pub fn a_to_ua(amperes : Double) -> Double {
  amperes * 1.0e6
}

///|
/// Convert microamperes to Amperes
pub fn ua_to_a(microamperes : Double) -> Double {
  microamperes / 1.0e6
}

///|
/// Convert Ohms to kiloohms
pub fn ohm_to_kohm(ohms : Double) -> Double {
  ohms / 1000.0
}

///|
/// Convert kiloohms to Ohms
pub fn kohm_to_ohm(kiloohms : Double) -> Double {
  kiloohms * 1000.0
}

///|
/// Convert Ohms to megaohms
pub fn ohm_to_mohm(ohms : Double) -> Double {
  ohms / 1.0e6
}

///|
/// Convert megaohms to Ohms
pub fn mohm_to_ohm(megaohms : Double) -> Double {
  megaohms * 1.0e6
}

///|
/// Convert Farads to microfarads
pub fn f_to_uf(farads : Double) -> Double {
  farads * 1.0e6
}

///|
/// Convert microfarads to Farads
pub fn uf_to_f(microfarads : Double) -> Double {
  microfarads / 1.0e6
}

///|
/// Convert Farads to picofarads
pub fn f_to_pf(farads : Double) -> Double {
  farads * 1.0e12
}

///|
/// Convert picofarads to Farads
pub fn pf_to_f(picofarads : Double) -> Double {
  picofarads / 1.0e12
}

///|
/// Convert Henries to millihenries
pub fn h_to_mh(henries : Double) -> Double {
  henries * 1000.0
}

///|
/// Convert millihenries to Henries
pub fn mh_to_h(millihenries : Double) -> Double {
  millihenries / 1000.0
}

///|
/// Convert Teslas to Gauss
pub fn t_to_g(teslas : Double) -> Double {
  teslas * 10000.0
}

///|
/// Convert Gauss to Teslas
pub fn g_to_t(gauss : Double) -> Double {
  gauss / 10000.0
}

///|
/// Convert Joules to electron-volts
pub fn j_to_ev(joules : Double) -> Double {
  joules / 1.602176634e-19
}

///|
/// Convert electron-volts to Joules
pub fn ev_to_j(electron_volts : Double) -> Double {
  electron_volts * 1.602176634e-19
}

///|
/// Convert Watts to kilowatts
pub fn w_to_kw(watts : Double) -> Double {
  watts / 1000.0
}

///|
/// Convert kilowatts to Watts
pub fn kw_to_w(kilowatts : Double) -> Double {
  kilowatts * 1000.0
}

///|
/// Convert Celsius to Kelvin
pub fn celsius_to_kelvin(celsius : Double) -> Double {
  celsius + 273.15
}

///|
/// Convert Kelvin to Celsius
pub fn kelvin_to_celsius(kelvin : Double) -> Double {
  kelvin - 273.15
}

///|
/// Convert Fahrenheit to Celsius
pub fn fahrenheit_to_celsius(fahrenheit : Double) -> Double {
  (fahrenheit - 32.0) * 5.0 / 9.0
}

///|
/// Convert Celsius to Fahrenheit
pub fn celsius_to_fahrenheit(celsius : Double) -> Double {
  celsius * 9.0 / 5.0 + 32.0
}

///|
/// Sign function
pub fn sign(x : Double) -> Int {
  if x > 0.0 {
    1
  } else if x < 0.0 {
    -1
  } else {
    0
  }
}

///|
/// Clamp value to [min, max] range
pub fn clamp(value : Double, min_val : Double, max_val : Double) -> Double {
  if value < min_val {
    min_val
  } else if value > max_val {
    max_val
  } else {
    value
  }
}

///|
/// Linear interpolation
pub fn lerp(a : Double, b : Double, t : Double) -> Double {
  a + (b - a) * t
}

///|
/// Check if two floating-point numbers are approximately equal (considering floating-point errors)
pub fn approx_eq(a : Double, b : Double, epsilon : Double) -> Bool {
  Double::abs(a - b) < epsilon
}

///|
/// Approximate equality check with default precision (epsilon = 1e-9)
pub fn approx_equal(a : Double, b : Double) -> Bool {
  approx_eq(a, b, 1.0e-9)
}

///|
/// Vector projection: project vector a onto vector b
pub fn vec3_project(a : Vec3, b : Vec3) -> Vec3 {
  let mag_b_sq = vec3_magnitude_sq(b)
  if mag_b_sq > 0.0 {
    let scale = vec3_dot(a, b) / mag_b_sq
    vec3_scale(b, scale)
  } else {
    vec3_zero()
  }
}

///|
/// Vector rejection: component of a perpendicular to b
pub fn vec3_reject(a : Vec3, b : Vec3) -> Vec3 {
  vec3_sub(a, vec3_project(a, b))
}

///|
/// Vector reflection: reflect vector a about normal n
pub fn vec3_reflect(a : Vec3, normal : Vec3) -> Vec3 {
  let n = vec3_normalize(normal)
  let dot = vec3_dot(a, n)
  vec3_sub(a, vec3_scale(n, 2.0 * dot))
}

///|
/// Distance between two points (3D)
pub fn vec3_distance(a : Vec3, b : Vec3) -> Double {
  vec3_magnitude(vec3_sub(b, a))
}

///|
/// Square of distance between two points (avoids square root)
pub fn vec3_distance_sq(a : Vec3, b : Vec3) -> Double {
  vec3_magnitude_sq(vec3_sub(b, a))
}

///|
/// Linear interpolation between two vectors
pub fn vec3_lerp(a : Vec3, b : Vec3, t : Double) -> Vec3 {
  Vec3::{ x: lerp(a.x, b.x, t), y: lerp(a.y, b.y, t), z: lerp(a.z, b.z, t) }
}

///|
/// Vector component along direction
pub fn vec3_component(v : Vec3, direction : Vec3) -> Double {
  let dir_norm = vec3_normalize(direction)
  vec3_dot(v, dir_norm)
}

///|
/// Check if value is within range [min, max]
pub fn in_range(value : Double, min_val : Double, max_val : Double) -> Bool {
  value >= min_val && value <= max_val
}

///|
/// Map value from one range to another
pub fn map_range(
  value : Double,
  from_min : Double,
  from_max : Double,
  to_min : Double,
  to_max : Double,
) -> Double {
  if from_max != from_min {
    let normalized = (value - from_min) / (from_max - from_min)
    to_min + normalized * (to_max - to_min)
  } else {
    to_min
  }
}

///|
/// Maximum value in array
pub fn max_value(values : Array[Double]) -> Double {
  if values.length() == 0 {
    0.0
  } else {
    let mut max_val = values[0]
    for i = 1; i < values.length(); i = i + 1 {
      if values[i] > max_val {
        max_val = values[i]
      }
    }
    max_val
  }
}

///|
/// Minimum value in array
pub fn min_value(values : Array[Double]) -> Double {
  if values.length() == 0 {
    0.0
  } else {
    let mut min_val = values[0]
    for i = 1; i < values.length(); i = i + 1 {
      if values[i] < min_val {
        min_val = values[i]
      }
    }
    min_val
  }
}
