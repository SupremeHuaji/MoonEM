/// MoonEM - MoonBit Electromagnetism Library
/// Main calculation functions based on electromagnetism principles
/// Provides functions for electrostatics, magnetostatics, circuits, electromagnetic induction, etc.

// ============================================================================
// Electrostatics - Coulomb's Law and Electric Forces
// ============================================================================

///|
/// Coulomb's law: calculate electric force between two point charges
/// q1: charge 1 (C)
/// q2: charge 2 (C)
/// r: distance between charges (m)
/// k: Coulomb constant (N·m²/C²), default uses vacuum value
pub fn coulomb_force(
  q1 : Double,
  q2 : Double,
  r : Double,
  k : Double,
) -> Double {
  if r > 0.0 {
    k * q1 * q2 / (r * r)
  } else {
    0.0
  }
}

///|
/// Coulomb's law: force magnitude (using vacuum permittivity)
/// q1: charge 1 (C)
/// q2: charge 2 (C)
/// r: distance between charges (m)
/// epsilon_0: vacuum permittivity (F/m)
pub fn coulomb_force_vacuum(
  q1 : Double,
  q2 : Double,
  r : Double,
  epsilon_0 : Double,
) -> Double {
  if r > 0.0 && epsilon_0 > 0.0 {
    q1 * q2 / (4.0 * 3.141592653589793 * epsilon_0 * r * r)
  } else {
    0.0
  }
}

///|
/// Coulomb's law: force in medium with relative permittivity
/// q1: charge 1 (C)
/// q2: charge 2 (C)
/// r: distance between charges (m)
/// epsilon_r: relative permittivity (dimensionless)
/// epsilon_0: vacuum permittivity (F/m)
pub fn coulomb_force_medium(
  q1 : Double,
  q2 : Double,
  r : Double,
  epsilon_r : Double,
  epsilon_0 : Double,
) -> Double {
  if r > 0.0 && epsilon_r > 0.0 && epsilon_0 > 0.0 {
    q1 * q2 / (4.0 * 3.141592653589793 * epsilon_r * epsilon_0 * r * r)
  } else {
    0.0
  }
}

// ============================================================================
// Electric Field
// ============================================================================

///|
/// Electric field due to point charge
/// q: charge (C)
/// r: distance from charge (m)
/// k: Coulomb constant (N·m²/C²)
pub fn electric_field_point_charge(
  q : Double,
  r : Double,
  k : Double,
) -> Double {
  if r > 0.0 {
    k * q / (r * r)
  } else {
    0.0
  }
}

///|
/// Electric field due to point charge (using vacuum permittivity)
/// q: charge (C)
/// r: distance from charge (m)
/// epsilon_0: vacuum permittivity (F/m)
pub fn electric_field_point_charge_vacuum(
  q : Double,
  r : Double,
  epsilon_0 : Double,
) -> Double {
  if r > 0.0 && epsilon_0 > 0.0 {
    q / (4.0 * 3.141592653589793 * epsilon_0 * r * r)
  } else {
    0.0
  }
}

///|
/// Electric field due to infinite line charge
/// lambda: linear charge density (C/m)
/// r: perpendicular distance from line (m)
/// epsilon_0: vacuum permittivity (F/m)
pub fn electric_field_line_charge(
  lambda : Double,
  r : Double,
  epsilon_0 : Double,
) -> Double {
  if r > 0.0 && epsilon_0 > 0.0 {
    lambda / (2.0 * 3.141592653589793 * epsilon_0 * r)
  } else {
    0.0
  }
}

///|
/// Electric field due to infinite plane charge
/// sigma: surface charge density (C/m²)
/// epsilon_0: vacuum permittivity (F/m)
pub fn electric_field_plane_charge(
  sigma : Double,
  epsilon_0 : Double,
) -> Double {
  if epsilon_0 > 0.0 {
    sigma / (2.0 * epsilon_0)
  } else {
    0.0
  }
}

///|
/// Electric field between parallel plates
/// sigma: surface charge density (C/m²)
/// epsilon_0: vacuum permittivity (F/m)
pub fn electric_field_parallel_plates(
  sigma : Double,
  epsilon_0 : Double,
) -> Double {
  if epsilon_0 > 0.0 {
    sigma / epsilon_0
  } else {
    0.0
  }
}

///|
/// Electric field due to uniformly charged sphere (outside)
/// q: total charge (C)
/// r: distance from center (m)
/// epsilon_0: vacuum permittivity (F/m)
pub fn electric_field_sphere_outside(
  q : Double,
  r : Double,
  epsilon_0 : Double,
) -> Double {
  if r > 0.0 && epsilon_0 > 0.0 {
    q / (4.0 * 3.141592653589793 * epsilon_0 * r * r)
  } else {
    0.0
  }
}

///|
/// Electric field due to uniformly charged sphere (inside, uniform charge density)
/// rho: volume charge density (C/m³)
/// r: distance from center (m)
/// epsilon_0: vacuum permittivity (F/m)
pub fn electric_field_sphere_inside(
  rho : Double,
  r : Double,
  epsilon_0 : Double,
) -> Double {
  if epsilon_0 > 0.0 {
    rho * r / (3.0 * epsilon_0)
  } else {
    0.0
  }
}

///|
/// Electric force on charge in electric field
/// q: charge (C)
/// e: electric field magnitude (N/C or V/m)
pub fn electric_force(q : Double, e : Double) -> Double {
  q * e
}

// ============================================================================
// Electric Potential and Potential Energy
// ============================================================================

///|
/// Electric potential due to point charge
/// q: charge (C)
/// r: distance from charge (m)
/// k: Coulomb constant (N·m²/C²)
pub fn electric_potential_point_charge(
  q : Double,
  r : Double,
  k : Double,
) -> Double {
  if r > 0.0 {
    k * q / r
  } else {
    0.0
  }
}

///|
/// Electric potential due to point charge (using vacuum permittivity)
/// q: charge (C)
/// r: distance from charge (m)
/// epsilon_0: vacuum permittivity (F/m)
pub fn electric_potential_point_charge_vacuum(
  q : Double,
  r : Double,
  epsilon_0 : Double,
) -> Double {
  if r > 0.0 && epsilon_0 > 0.0 {
    q / (4.0 * 3.141592653589793 * epsilon_0 * r)
  } else {
    0.0
  }
}

///|
/// Electric potential energy of two point charges
/// q1: charge 1 (C)
/// q2: charge 2 (C)
/// r: distance between charges (m)
/// k: Coulomb constant (N·m²/C²)
pub fn electric_potential_energy(
  q1 : Double,
  q2 : Double,
  r : Double,
  k : Double,
) -> Double {
  if r > 0.0 {
    k * q1 * q2 / r
  } else {
    0.0
  }
}

///|
/// Electric potential energy of charge in electric potential
/// q: charge (C)
/// v: electric potential (V)
pub fn electric_potential_energy_from_potential(
  q : Double,
  v : Double,
) -> Double {
  q * v
}

///|
/// Potential difference from electric field and distance
/// e: electric field magnitude (V/m)
/// d: distance along field direction (m)
pub fn potential_difference(e : Double, d : Double) -> Double {
  e * d
}

///|
/// Electric field from potential difference
/// delta_v: potential difference (V)
/// d: distance (m)
pub fn electric_field_from_potential(delta_v : Double, d : Double) -> Double {
  if d > 0.0 {
    delta_v / d
  } else {
    0.0
  }
}

// ============================================================================
// Capacitance
// ============================================================================

///|
/// Capacitance of parallel plate capacitor
/// epsilon: permittivity (F/m)
/// a: plate area (m²)
/// d: plate separation (m)
pub fn capacitance_parallel_plate(
  epsilon : Double,
  a : Double,
  d : Double,
) -> Double {
  if d > 0.0 {
    epsilon * a / d
  } else {
    0.0
  }
}

///|
/// Capacitance of parallel plate capacitor (with relative permittivity)
/// epsilon_r: relative permittivity (dimensionless)
/// epsilon_0: vacuum permittivity (F/m)
/// a: plate area (m²)
/// d: plate separation (m)
pub fn capacitance_parallel_plate_medium(
  epsilon_r : Double,
  epsilon_0 : Double,
  a : Double,
  d : Double,
) -> Double {
  if d > 0.0 {
    epsilon_r * epsilon_0 * a / d
  } else {
    0.0
  }
}

///|
/// Capacitance of spherical capacitor
/// epsilon: permittivity (F/m)
/// r1: inner radius (m)
/// r2: outer radius (m)
pub fn capacitance_spherical(
  epsilon : Double,
  r1 : Double,
  r2 : Double,
) -> Double {
  if r1 > 0.0 && r2 > r1 {
    4.0 * 3.141592653589793 * epsilon * r1 * r2 / (r2 - r1)
  } else {
    0.0
  }
}

///|
/// Capacitance of cylindrical capacitor
/// epsilon: permittivity (F/m)
/// l: length (m)
/// r1: inner radius (m)
/// r2: outer radius (m)
pub fn capacitance_cylindrical(
  epsilon : Double,
  l : Double,
  r1 : Double,
  r2 : Double,
) -> Double {
  if r1 > 0.0 && r2 > r1 {
    2.0 * 3.141592653589793 * epsilon * l / @math.ln(r2 / r1)
  } else {
    0.0
  }
}

///|
/// Capacitance of isolated sphere
/// epsilon: permittivity (F/m)
/// r: radius (m)
pub fn capacitance_sphere_isolated(epsilon : Double, r : Double) -> Double {
  if r > 0.0 {
    4.0 * 3.141592653589793 * epsilon * r
  } else {
    0.0
  }
}

///|
/// Energy stored in capacitor
/// c: capacitance (F)
/// v: voltage (V)
pub fn capacitor_energy(c : Double, v : Double) -> Double {
  0.5 * c * v * v
}

///|
/// Energy stored in capacitor (using charge)
/// q: charge (C)
/// c: capacitance (F)
pub fn capacitor_energy_from_charge(q : Double, c : Double) -> Double {
  if c > 0.0 {
    0.5 * q * q / c
  } else {
    0.0
  }
}

///|
/// Charge on capacitor
/// c: capacitance (F)
/// v: voltage (V)
pub fn capacitor_charge(c : Double, v : Double) -> Double {
  c * v
}

///|
/// Voltage across capacitor
/// q: charge (C)
/// c: capacitance (F)
pub fn capacitor_voltage(q : Double, c : Double) -> Double {
  if c > 0.0 {
    q / c
  } else {
    0.0
  }
}

///|
/// Equivalent capacitance of capacitors in series
/// capacitances: array of capacitances (F)
pub fn capacitance_series(capacitances : Array[Double]) -> Double {
  if capacitances.length() == 0 {
    0.0
  } else {
    let mut sum_inv = 0.0
    for i = 0; i < capacitances.length(); i = i + 1 {
      if capacitances[i] > 0.0 {
        sum_inv = sum_inv + 1.0 / capacitances[i]
      }
    }
    if sum_inv > 0.0 {
      1.0 / sum_inv
    } else {
      0.0
    }
  }
}

///|
/// Equivalent capacitance of capacitors in parallel
/// capacitances: array of capacitances (F)
pub fn capacitance_parallel(capacitances : Array[Double]) -> Double {
  let mut sum = 0.0
  for i = 0; i < capacitances.length(); i = i + 1 {
    sum = sum + capacitances[i]
  }
  sum
}

// ============================================================================
// Current and Resistance
// ============================================================================

///|
/// Current from charge and time
/// q: charge (C)
/// t: time (s)
pub fn current_from_charge(q : Double, t : Double) -> Double {
  if t > 0.0 {
    q / t
  } else {
    0.0
  }
}

///|
/// Charge from current and time
/// i: current (A)
/// t: time (s)
pub fn charge_from_current(i : Double, t : Double) -> Double {
  i * t
}

///|
/// Current density
/// i: current (A)
/// a: cross-sectional area (m²)
pub fn current_density(i : Double, a : Double) -> Double {
  if a > 0.0 {
    i / a
  } else {
    0.0
  }
}

///|
/// Current from current density
/// j: current density (A/m²)
/// a: cross-sectional area (m²)
pub fn current_from_density(j : Double, a : Double) -> Double {
  j * a
}

///|
/// Drift velocity of charge carriers
/// j: current density (A/m²)
/// n: charge carrier density (1/m³)
/// q: charge per carrier (C)
pub fn drift_velocity(j : Double, n : Double, q : Double) -> Double {
  if n > 0.0 && q != 0.0 {
    j / (n * q)
  } else {
    0.0
  }
}

///|
/// Resistance from resistivity
/// rho: resistivity (Ω·m)
/// l: length (m)
/// a: cross-sectional area (m²)
pub fn resistance_from_resistivity(
  rho : Double,
  l : Double,
  a : Double,
) -> Double {
  if a > 0.0 {
    rho * l / a
  } else {
    0.0
  }
}

///|
/// Resistivity from resistance
/// r: resistance (Ω)
/// l: length (m)
/// a: cross-sectional area (m²)
pub fn resistivity_from_resistance(
  r : Double,
  l : Double,
  a : Double,
) -> Double {
  if l > 0.0 {
    r * a / l
  } else {
    0.0
  }
}

///|
/// Conductivity from resistivity
/// rho: resistivity (Ω·m)
pub fn conductivity_from_resistivity(rho : Double) -> Double {
  if rho > 0.0 {
    1.0 / rho
  } else {
    0.0
  }
}

///|
/// Resistivity from conductivity
/// sigma: conductivity (S/m)
pub fn resistivity_from_conductivity(sigma : Double) -> Double {
  if sigma > 0.0 {
    1.0 / sigma
  } else {
    0.0
  }
}

///|
/// Resistance with temperature dependence
/// r0: resistance at reference temperature (Ω)
/// alpha: temperature coefficient (1/K)
/// t0: reference temperature (K)
/// t: current temperature (K)
pub fn resistance_temperature(
  r0 : Double,
  alpha : Double,
  t0 : Double,
  t : Double,
) -> Double {
  r0 * (1.0 + alpha * (t - t0))
}

///|
/// Equivalent resistance of resistors in series
/// resistances: array of resistances (Ω)
pub fn resistance_series(resistances : Array[Double]) -> Double {
  let mut sum = 0.0
  for i = 0; i < resistances.length(); i = i + 1 {
    sum = sum + resistances[i]
  }
  sum
}

///|
/// Equivalent resistance of resistors in parallel
/// resistances: array of resistances (Ω)
pub fn resistance_parallel(resistances : Array[Double]) -> Double {
  if resistances.length() == 0 {
    0.0
  } else {
    let mut sum_inv = 0.0
    for i = 0; i < resistances.length(); i = i + 1 {
      if resistances[i] > 0.0 {
        sum_inv = sum_inv + 1.0 / resistances[i]
      }
    }
    if sum_inv > 0.0 {
      1.0 / sum_inv
    } else {
      0.0
    }
  }
}

// ============================================================================
// Ohm's Law and Power
// ============================================================================

///|
/// Ohm's law: voltage from current and resistance
/// i: current (A)
/// r: resistance (Ω)
pub fn ohm_voltage(i : Double, r : Double) -> Double {
  i * r
}

///|
/// Ohm's law: current from voltage and resistance
/// v: voltage (V)
/// r: resistance (Ω)
pub fn ohm_current(v : Double, r : Double) -> Double {
  if r > 0.0 {
    v / r
  } else {
    0.0
  }
}

///|
/// Ohm's law: resistance from voltage and current
/// v: voltage (V)
/// i: current (A)
pub fn ohm_resistance(v : Double, i : Double) -> Double {
  if i != 0.0 {
    v / i
  } else {
    0.0
  }
}

///|
/// Electrical power from voltage and current
/// v: voltage (V)
/// i: current (A)
pub fn electrical_power(v : Double, i : Double) -> Double {
  v * i
}

///|
/// Electrical power from current and resistance
/// i: current (A)
/// r: resistance (Ω)
pub fn electrical_power_current_resistance(i : Double, r : Double) -> Double {
  i * i * r
}

///|
/// Electrical power from voltage and resistance
/// v: voltage (V)
/// r: resistance (Ω)
pub fn electrical_power_voltage_resistance(v : Double, r : Double) -> Double {
  if r > 0.0 {
    v * v / r
  } else {
    0.0
  }
}

///|
/// Energy from power and time
/// p: power (W)
/// t: time (s)
pub fn electrical_energy(p : Double, t : Double) -> Double {
  p * t
}

///|
/// Energy from voltage, current, and time
/// v: voltage (V)
/// i: current (A)
/// t: time (s)
pub fn electrical_energy_vit(v : Double, i : Double, t : Double) -> Double {
  v * i * t
}

// ============================================================================
// Magnetostatics - Magnetic Field and Forces
// ============================================================================

///|
/// Magnetic field due to long straight wire
/// i: current (A)
/// r: perpendicular distance from wire (m)
/// mu_0: vacuum permeability (H/m)
pub fn magnetic_field_wire(i : Double, r : Double, mu_0 : Double) -> Double {
  if r > 0.0 {
    mu_0 * i / (2.0 * 3.141592653589793 * r)
  } else {
    0.0
  }
}

///|
/// Magnetic field at center of circular loop
/// i: current (A)
/// r: radius of loop (m)
/// mu_0: vacuum permeability (H/m)
pub fn magnetic_field_loop_center(
  i : Double,
  r : Double,
  mu_0 : Double,
) -> Double {
  if r > 0.0 {
    mu_0 * i / (2.0 * r)
  } else {
    0.0
  }
}

///|
/// Magnetic field on axis of circular loop
/// i: current (A)
/// r: radius of loop (m)
/// z: distance along axis from center (m)
/// mu_0: vacuum permeability (H/m)
pub fn magnetic_field_loop_axis(
  i : Double,
  r : Double,
  z : Double,
  mu_0 : Double,
) -> Double {
  let r_sq = r * r
  let z_sq = z * z
  let denom = Double::pow(r_sq + z_sq, 1.5)
  if denom > 0.0 {
    mu_0 * i * r_sq / (2.0 * denom)
  } else {
    0.0
  }
}

///|
/// Magnetic field inside solenoid
/// n: number of turns per unit length (1/m)
/// i: current (A)
/// mu_0: vacuum permeability (H/m)
pub fn magnetic_field_solenoid(n : Double, i : Double, mu_0 : Double) -> Double {
  mu_0 * n * i
}

///|
/// Magnetic field inside toroid
/// n: total number of turns
/// i: current (A)
/// r: mean radius (m)
/// mu_0: vacuum permeability (H/m)
pub fn magnetic_field_toroid(
  n : Double,
  i : Double,
  r : Double,
  mu_0 : Double,
) -> Double {
  if r > 0.0 {
    mu_0 * n * i / (2.0 * 3.141592653589793 * r)
  } else {
    0.0
  }
}

///|
/// Magnetic force on moving charge
/// q: charge (C)
/// v: velocity magnitude (m/s)
/// b: magnetic field magnitude (T)
/// theta: angle between velocity and field (radians)
pub fn magnetic_force_charge(
  q : Double,
  v : Double,
  b : Double,
  theta : Double,
) -> Double {
  q * v * b * @math.sin(theta)
}

///|
/// Magnetic force on current-carrying wire
/// i: current (A)
/// l: wire length (m)
/// b: magnetic field magnitude (T)
/// theta: angle between current and field (radians)
pub fn magnetic_force_wire(
  i : Double,
  l : Double,
  b : Double,
  theta : Double,
) -> Double {
  i * l * b * @math.sin(theta)
}

///|
/// Magnetic force between two parallel wires
/// i1: current in wire 1 (A)
/// i2: current in wire 2 (A)
/// d: distance between wires (m)
/// l: length of wires (m)
/// mu_0: vacuum permeability (H/m)
pub fn magnetic_force_parallel_wires(
  i1 : Double,
  i2 : Double,
  d : Double,
  l : Double,
  mu_0 : Double,
) -> Double {
  if d > 0.0 {
    mu_0 * i1 * i2 * l / (2.0 * 3.141592653589793 * d)
  } else {
    0.0
  }
}

///|
/// Magnetic force per unit length between parallel wires
/// i1: current in wire 1 (A)
/// i2: current in wire 2 (A)
/// d: distance between wires (m)
/// mu_0: vacuum permeability (H/m)
pub fn magnetic_force_per_length_parallel_wires(
  i1 : Double,
  i2 : Double,
  d : Double,
  mu_0 : Double,
) -> Double {
  if d > 0.0 {
    mu_0 * i1 * i2 / (2.0 * 3.141592653589793 * d)
  } else {
    0.0
  }
}

// ============================================================================
// Magnetic Moment and Torque
// ============================================================================

///|
/// Magnetic moment of current loop
/// i: current (A)
/// a: area of loop (m²)
pub fn magnetic_moment_loop(i : Double, a : Double) -> Double {
  i * a
}

///|
/// Magnetic moment of circular loop
/// i: current (A)
/// r: radius (m)
pub fn magnetic_moment_circular_loop(i : Double, r : Double) -> Double {
  i * 3.141592653589793 * r * r
}

///|
/// Torque on magnetic dipole in magnetic field
/// mu: magnetic moment (A·m²)
/// b: magnetic field magnitude (T)
/// theta: angle between moment and field (radians)
pub fn magnetic_torque(mu : Double, b : Double, theta : Double) -> Double {
  mu * b * @math.sin(theta)
}

///|
/// Potential energy of magnetic dipole in magnetic field
/// mu: magnetic moment (A·m²)
/// b: magnetic field magnitude (T)
/// theta: angle between moment and field (radians)
pub fn magnetic_potential_energy(
  mu : Double,
  b : Double,
  theta : Double,
) -> Double {
  -mu * b * @math.cos(theta)
}

// ============================================================================
// Inductance
// ============================================================================

///|
/// Self-inductance of solenoid
/// mu: permeability (H/m)
/// n: number of turns per unit length (1/m)
/// a: cross-sectional area (m²)
/// l: length (m)
pub fn inductance_solenoid(
  mu : Double,
  n : Double,
  a : Double,
  l : Double,
) -> Double {
  mu * n * n * a * l
}

///|
/// Self-inductance of toroid
/// mu: permeability (H/m)
/// n: total number of turns
/// a: cross-sectional area (m²)
/// r: mean radius (m)
pub fn inductance_toroid(
  mu : Double,
  n : Double,
  a : Double,
  r : Double,
) -> Double {
  if r > 0.0 {
    mu * n * n * a / (2.0 * 3.141592653589793 * r)
  } else {
    0.0
  }
}

///|
/// Energy stored in inductor
/// l: inductance (H)
/// i: current (A)
pub fn inductor_energy(l : Double, i : Double) -> Double {
  0.5 * l * i * i
}

///|
/// Voltage across inductor
/// l: inductance (H)
/// di_dt: rate of change of current (A/s)
pub fn inductor_voltage(l : Double, di_dt : Double) -> Double {
  l * di_dt
}

///|
/// Rate of change of current in inductor
/// v: voltage (V)
/// l: inductance (H)
pub fn inductor_current_rate(v : Double, l : Double) -> Double {
  if l > 0.0 {
    v / l
  } else {
    0.0
  }
}

///|
/// Equivalent inductance of inductors in series
/// inductances: array of inductances (H)
pub fn inductance_series(inductances : Array[Double]) -> Double {
  let mut sum = 0.0
  for i = 0; i < inductances.length(); i = i + 1 {
    sum = sum + inductances[i]
  }
  sum
}

///|
/// Equivalent inductance of inductors in parallel
/// inductances: array of inductances (H)
pub fn inductance_parallel(inductances : Array[Double]) -> Double {
  if inductances.length() == 0 {
    0.0
  } else {
    let mut sum_inv = 0.0
    for i = 0; i < inductances.length(); i = i + 1 {
      if inductances[i] > 0.0 {
        sum_inv = sum_inv + 1.0 / inductances[i]
      }
    }
    if sum_inv > 0.0 {
      1.0 / sum_inv
    } else {
      0.0
    }
  }
}

// ============================================================================
// Electromagnetic Induction
// ============================================================================

///|
/// Faraday's law: induced EMF from magnetic flux change
/// delta_phi: change in magnetic flux (Wb)
/// delta_t: time interval (s)
pub fn faraday_emf(delta_phi : Double, delta_t : Double) -> Double {
  if delta_t > 0.0 {
    -delta_phi / delta_t
  } else {
    0.0
  }
}

///|
/// Magnetic flux
/// b: magnetic field magnitude (T)
/// a: area (m²)
/// theta: angle between field and normal to area (radians)
pub fn magnetic_flux(b : Double, a : Double, theta : Double) -> Double {
  b * a * @math.cos(theta)
}

///|
/// EMF from changing magnetic field
/// delta_b: change in magnetic field (T)
/// a: area (m²)
/// delta_t: time interval (s)
/// theta: angle between field and normal to area (radians)
pub fn emf_changing_field(
  delta_b : Double,
  a : Double,
  delta_t : Double,
  theta : Double,
) -> Double {
  if delta_t > 0.0 {
    -delta_b * a * @math.cos(theta) / delta_t
  } else {
    0.0
  }
}

///|
/// EMF from moving conductor in magnetic field
/// b: magnetic field magnitude (T)
/// l: length of conductor (m)
/// v: velocity (m/s)
/// theta: angle between velocity and field (radians)
pub fn emf_moving_conductor(
  b : Double,
  l : Double,
  v : Double,
  theta : Double,
) -> Double {
  b * l * v * @math.sin(theta)
}

///|
/// Motional EMF (conductor perpendicular to field)
/// b: magnetic field magnitude (T)
/// l: length of conductor (m)
/// v: velocity (m/s)
pub fn motional_emf(b : Double, l : Double, v : Double) -> Double {
  b * l * v
}

///|
/// Self-induced EMF
/// l: inductance (H)
/// di_dt: rate of change of current (A/s)
pub fn self_induced_emf(l : Double, di_dt : Double) -> Double {
  -l * di_dt
}

///|
/// Mutual inductance
/// n2: number of turns in secondary coil
/// delta_phi_21: change in flux through secondary due to primary (Wb)
/// delta_i1: change in current in primary (A)
pub fn mutual_inductance(
  n2 : Double,
  delta_phi_21 : Double,
  delta_i1 : Double,
) -> Double {
  if delta_i1 != 0.0 {
    -n2 * delta_phi_21 / delta_i1
  } else {
    0.0
  }
}

///|
/// EMF in secondary coil from mutual inductance
/// m: mutual inductance (H)
/// di_dt: rate of change of current in primary (A/s)
pub fn mutual_emf(m : Double, di_dt : Double) -> Double {
  -m * di_dt
}

// ============================================================================
// AC Circuits
// ============================================================================

///|
/// Angular frequency from frequency
/// f: frequency (Hz)
pub fn angular_frequency(f : Double) -> Double {
  2.0 * 3.141592653589793 * f
}

///|
/// Frequency from angular frequency
/// omega: angular frequency (rad/s)
pub fn frequency_from_angular(omega : Double) -> Double {
  omega / (2.0 * 3.141592653589793)
}

///|
/// Period from frequency
/// f: frequency (Hz)
pub fn period_from_frequency(f : Double) -> Double {
  if f > 0.0 {
    1.0 / f
  } else {
    0.0
  }
}

///|
/// Frequency from period
/// t: period (s)
pub fn frequency_from_period(t : Double) -> Double {
  if t > 0.0 {
    1.0 / t
  } else {
    0.0
  }
}

///|
/// Reactance of capacitor
/// c: capacitance (F)
/// omega: angular frequency (rad/s)
pub fn capacitive_reactance(c : Double, omega : Double) -> Double {
  if c > 0.0 && omega > 0.0 {
    1.0 / (omega * c)
  } else {
    0.0
  }
}

///|
/// Reactance of capacitor (from frequency)
/// c: capacitance (F)
/// f: frequency (Hz)
pub fn capacitive_reactance_frequency(c : Double, f : Double) -> Double {
  if c > 0.0 && f > 0.0 {
    1.0 / (2.0 * 3.141592653589793 * f * c)
  } else {
    0.0
  }
}

///|
/// Reactance of inductor
/// l: inductance (H)
/// omega: angular frequency (rad/s)
pub fn inductive_reactance(l : Double, omega : Double) -> Double {
  l * omega
}

///|
/// Reactance of inductor (from frequency)
/// l: inductance (H)
/// f: frequency (Hz)
pub fn inductive_reactance_frequency(l : Double, f : Double) -> Double {
  2.0 * 3.141592653589793 * f * l
}

///|
/// Impedance of RLC series circuit
/// r: resistance (Ω)
/// x_l: inductive reactance (Ω)
/// x_c: capacitive reactance (Ω)
pub fn impedance_rlc_series(r : Double, x_l : Double, x_c : Double) -> Double {
  let x_diff = x_l - x_c
  Double::sqrt(r * r + x_diff * x_diff)
}

///|
/// Impedance of RC series circuit
/// r: resistance (Ω)
/// x_c: capacitive reactance (Ω)
pub fn impedance_rc_series(r : Double, x_c : Double) -> Double {
  Double::sqrt(r * r + x_c * x_c)
}

///|
/// Impedance of RL series circuit
/// r: resistance (Ω)
/// x_l: inductive reactance (Ω)
pub fn impedance_rl_series(r : Double, x_l : Double) -> Double {
  Double::sqrt(r * r + x_l * x_l)
}

///|
/// Phase angle in RLC series circuit
/// r: resistance (Ω)
/// x_l: inductive reactance (Ω)
/// x_c: capacitive reactance (Ω)
pub fn phase_angle_rlc(r : Double, x_l : Double, x_c : Double) -> Double {
  let x_diff = x_l - x_c
  if r > 0.0 {
    @math.atan(x_diff / r)
  } else if x_diff > 0.0 {
    3.141592653589793 / 2.0
  } else if x_diff < 0.0 {
    -3.141592653589793 / 2.0
  } else {
    0.0
  }
}

///|
/// Resonant frequency of LC circuit
/// l: inductance (H)
/// c: capacitance (F)
pub fn resonant_frequency_lc(l : Double, c : Double) -> Double {
  if l > 0.0 && c > 0.0 {
    1.0 / (2.0 * 3.141592653589793 * Double::sqrt(l * c))
  } else {
    0.0
  }
}

///|
/// Resonant angular frequency of LC circuit
/// l: inductance (H)
/// c: capacitance (F)
pub fn resonant_angular_frequency_lc(l : Double, c : Double) -> Double {
  if l > 0.0 && c > 0.0 {
    1.0 / Double::sqrt(l * c)
  } else {
    0.0
  }
}

///|
/// Quality factor of RLC circuit
/// l: inductance (H)
/// c: capacitance (F)
/// r: resistance (Ω)
pub fn quality_factor_rlc(l : Double, c : Double, r : Double) -> Double {
  if r > 0.0 && l > 0.0 && c > 0.0 {
    Double::sqrt(l / c) / r
  } else {
    0.0
  }
}

///|
/// RMS voltage from peak voltage
/// v_peak: peak voltage (V)
pub fn rms_voltage(v_peak : Double) -> Double {
  v_peak / Double::sqrt(2.0)
}

///|
/// Peak voltage from RMS voltage
/// v_rms: RMS voltage (V)
pub fn peak_voltage(v_rms : Double) -> Double {
  v_rms * Double::sqrt(2.0)
}

///|
/// RMS current from peak current
/// i_peak: peak current (A)
pub fn rms_current(i_peak : Double) -> Double {
  i_peak / Double::sqrt(2.0)
}

///|
/// Peak current from RMS current
/// i_rms: RMS current (A)
pub fn peak_current(i_rms : Double) -> Double {
  i_rms * Double::sqrt(2.0)
}

///|
/// Average power in AC circuit
/// v_rms: RMS voltage (V)
/// i_rms: RMS current (A)
/// phi: phase angle (radians)
pub fn ac_power_average(v_rms : Double, i_rms : Double, phi : Double) -> Double {
  v_rms * i_rms * @math.cos(phi)
}

///|
/// Power factor
/// phi: phase angle (radians)
pub fn power_factor(phi : Double) -> Double {
  @math.cos(phi)
}

// ============================================================================
// Electromagnetic Waves
// ============================================================================

///|
/// Speed of electromagnetic wave in vacuum
/// c: speed of light (m/s)
pub fn em_wave_speed_vacuum(c : Double) -> Double {
  c
}

///|
/// Speed of electromagnetic wave in medium
/// c: speed of light in vacuum (m/s)
/// epsilon_r: relative permittivity (dimensionless)
/// mu_r: relative permeability (dimensionless)
pub fn em_wave_speed_medium(
  c : Double,
  epsilon_r : Double,
  mu_r : Double,
) -> Double {
  if epsilon_r > 0.0 && mu_r > 0.0 {
    c / Double::sqrt(epsilon_r * mu_r)
  } else {
    0.0
  }
}

///|
/// Wavelength from frequency and speed
/// f: frequency (Hz)
/// v: wave speed (m/s)
pub fn wavelength_from_frequency(f : Double, v : Double) -> Double {
  if f > 0.0 {
    v / f
  } else {
    0.0
  }
}

///|
/// Frequency from wavelength and speed
/// lambda: wavelength (m)
/// v: wave speed (m/s)
pub fn frequency_from_wavelength(lambda : Double, v : Double) -> Double {
  if lambda > 0.0 {
    v / lambda
  } else {
    0.0
  }
}

///|
/// Wave number from wavelength
/// lambda: wavelength (m)
pub fn wave_number(lambda : Double) -> Double {
  if lambda > 0.0 {
    2.0 * 3.141592653589793 / lambda
  } else {
    0.0
  }
}

///|
/// Wavelength from wave number
/// k: wave number (rad/m)
pub fn wavelength_from_wave_number(k : Double) -> Double {
  if k > 0.0 {
    2.0 * 3.141592653589793 / k
  } else {
    0.0
  }
}

///|
/// Energy of photon
/// f: frequency (Hz)
/// h: Planck constant (J·s)
pub fn photon_energy(f : Double, h : Double) -> Double {
  h * f
}

///|
/// Energy of photon from wavelength
/// lambda: wavelength (m)
/// c: speed of light (m/s)
/// h: Planck constant (J·s)
pub fn photon_energy_wavelength(
  lambda : Double,
  c : Double,
  h : Double,
) -> Double {
  if lambda > 0.0 {
    h * c / lambda
  } else {
    0.0
  }
}

///|
/// Frequency from photon energy
/// e: energy (J)
/// h: Planck constant (J·s)
pub fn frequency_from_photon_energy(e : Double, h : Double) -> Double {
  if h > 0.0 {
    e / h
  } else {
    0.0
  }
}

///|
/// Wavelength from photon energy
/// e: energy (J)
/// c: speed of light (m/s)
/// h: Planck constant (J·s)
pub fn wavelength_from_photon_energy(
  e : Double,
  c : Double,
  h : Double,
) -> Double {
  if e > 0.0 && h > 0.0 {
    h * c / e
  } else {
    0.0
  }
}

///|
/// Poynting vector magnitude (energy flux)
/// e: electric field magnitude (V/m)
/// b: magnetic field magnitude (T)
/// mu_0: vacuum permeability (H/m)
pub fn poynting_vector_magnitude(
  e : Double,
  b : Double,
  mu_0 : Double,
) -> Double {
  if mu_0 > 0.0 {
    e * b / mu_0
  } else {
    0.0
  }
}

///|
/// Intensity of electromagnetic wave
/// e0: electric field amplitude (V/m)
/// c: speed of light (m/s)
/// epsilon_0: vacuum permittivity (F/m)
pub fn em_wave_intensity(e0 : Double, c : Double, epsilon_0 : Double) -> Double {
  0.5 * epsilon_0 * c * e0 * e0
}

// ============================================================================
// Maxwell's Equations (Simplified Forms)
// ============================================================================

///|
/// Displacement current density
/// epsilon_0: vacuum permittivity (F/m)
/// de_dt: rate of change of electric field (V/(m·s))
pub fn displacement_current_density(
  epsilon_0 : Double,
  de_dt : Double,
) -> Double {
  epsilon_0 * de_dt
}

///|
/// Displacement current
/// epsilon_0: vacuum permittivity (F/m)
/// a: area (m²)
/// de_dt: rate of change of electric field (V/(m·s))
pub fn displacement_current(
  epsilon_0 : Double,
  a : Double,
  de_dt : Double,
) -> Double {
  epsilon_0 * a * de_dt
}

///|
/// Relationship: c = 1/√(ε₀μ₀)
/// epsilon_0: vacuum permittivity (F/m)
/// mu_0: vacuum permeability (H/m)
pub fn speed_of_light_from_constants(
  epsilon_0 : Double,
  mu_0 : Double,
) -> Double {
  if epsilon_0 > 0.0 && mu_0 > 0.0 {
    1.0 / Double::sqrt(epsilon_0 * mu_0)
  } else {
    0.0
  }
}

///|
/// Relationship: ε₀μ₀ = 1/c²
/// c: speed of light (m/s)
pub fn epsilon_mu_product(c : Double) -> Double {
  if c > 0.0 {
    1.0 / (c * c)
  } else {
    0.0
  }
}

// ============================================================================
// Dielectric and Magnetic Materials
// ============================================================================

///|
/// Permittivity from relative permittivity
/// epsilon_r: relative permittivity (dimensionless)
/// epsilon_0: vacuum permittivity (F/m)
pub fn permittivity_from_relative(
  epsilon_r : Double,
  epsilon_0 : Double,
) -> Double {
  epsilon_r * epsilon_0
}

///|
/// Permeability from relative permeability
/// mu_r: relative permeability (dimensionless)
/// mu_0: vacuum permeability (H/m)
pub fn permeability_from_relative(mu_r : Double, mu_0 : Double) -> Double {
  mu_r * mu_0
}

///|
/// Electric displacement field
/// epsilon: permittivity (F/m)
/// e: electric field magnitude (V/m)
pub fn electric_displacement(epsilon : Double, e : Double) -> Double {
  epsilon * e
}

///|
/// Electric displacement field (with relative permittivity)
/// epsilon_r: relative permittivity (dimensionless)
/// epsilon_0: vacuum permittivity (F/m)
/// e: electric field magnitude (V/m)
pub fn electric_displacement_relative(
  epsilon_r : Double,
  epsilon_0 : Double,
  e : Double,
) -> Double {
  epsilon_r * epsilon_0 * e
}

///|
/// Magnetic field intensity H
/// b: magnetic flux density (T)
/// mu: permeability (H/m)
pub fn magnetic_field_intensity(b : Double, mu : Double) -> Double {
  if mu > 0.0 {
    b / mu
  } else {
    0.0
  }
}

///|
/// Magnetic flux density from field intensity
/// h: magnetic field intensity (A/m)
/// mu: permeability (H/m)
pub fn magnetic_flux_density(h : Double, mu : Double) -> Double {
  mu * h
}

// ============================================================================
// Charge Distribution and Density
// ============================================================================

///|
/// Linear charge density from total charge
/// q: total charge (C)
/// l: length (m)
pub fn linear_charge_density(q : Double, l : Double) -> Double {
  if l > 0.0 {
    q / l
  } else {
    0.0
  }
}

///|
/// Surface charge density from total charge
/// q: total charge (C)
/// a: area (m²)
pub fn surface_charge_density(q : Double, a : Double) -> Double {
  if a > 0.0 {
    q / a
  } else {
    0.0
  }
}

///|
/// Volume charge density from total charge
/// q: total charge (C)
/// v: volume (m³)
pub fn volume_charge_density(q : Double, v : Double) -> Double {
  if v > 0.0 {
    q / v
  } else {
    0.0
  }
}

///|
/// Total charge from linear density
/// lambda: linear charge density (C/m)
/// l: length (m)
pub fn charge_from_linear_density(lambda : Double, l : Double) -> Double {
  lambda * l
}

///|
/// Total charge from surface density
/// sigma: surface charge density (C/m²)
/// a: area (m²)
pub fn charge_from_surface_density(sigma : Double, a : Double) -> Double {
  sigma * a
}

///|
/// Total charge from volume density
/// rho: volume charge density (C/m³)
/// v: volume (m³)
pub fn charge_from_volume_density(rho : Double, v : Double) -> Double {
  rho * v
}

// ============================================================================
// Gauss's Law Applications
// ============================================================================

///|
/// Electric flux
/// e: electric field magnitude (V/m)
/// a: area (m²)
/// theta: angle between field and normal to area (radians)
pub fn electric_flux(e : Double, a : Double, theta : Double) -> Double {
  e * a * @math.cos(theta)
}

///|
/// Electric flux through closed surface (Gauss's law)
/// q_enclosed: enclosed charge (C)
/// epsilon_0: vacuum permittivity (F/m)
pub fn electric_flux_gauss(q_enclosed : Double, epsilon_0 : Double) -> Double {
  if epsilon_0 > 0.0 {
    q_enclosed / epsilon_0
  } else {
    0.0
  }
}

///|
/// Electric field from Gauss's law (spherical symmetry)
/// q_enclosed: enclosed charge (C)
/// r: distance from center (m)
/// epsilon_0: vacuum permittivity (F/m)
pub fn electric_field_gauss_sphere(
  q_enclosed : Double,
  r : Double,
  epsilon_0 : Double,
) -> Double {
  if r > 0.0 && epsilon_0 > 0.0 {
    q_enclosed / (4.0 * 3.141592653589793 * epsilon_0 * r * r)
  } else {
    0.0
  }
}

///|
/// Electric field from Gauss's law (cylindrical symmetry)
/// lambda: linear charge density (C/m)
/// r: perpendicular distance from axis (m)
/// epsilon_0: vacuum permittivity (F/m)
pub fn electric_field_gauss_cylinder(
  lambda : Double,
  r : Double,
  epsilon_0 : Double,
) -> Double {
  if r > 0.0 && epsilon_0 > 0.0 {
    lambda / (2.0 * 3.141592653589793 * epsilon_0 * r)
  } else {
    0.0
  }
}

///|
/// Electric field from Gauss's law (planar symmetry)
/// sigma: surface charge density (C/m²)
/// epsilon_0: vacuum permittivity (F/m)
pub fn electric_field_gauss_plane(sigma : Double, epsilon_0 : Double) -> Double {
  if epsilon_0 > 0.0 {
    sigma / (2.0 * epsilon_0)
  } else {
    0.0
  }
}

// ============================================================================
// Ampere's Law Applications
// ============================================================================

///|
/// Magnetic field from Ampere's law (long straight wire)
/// i_enclosed: enclosed current (A)
/// r: distance from wire (m)
/// mu_0: vacuum permeability (H/m)
pub fn magnetic_field_ampere_wire(
  i_enclosed : Double,
  r : Double,
  mu_0 : Double,
) -> Double {
  if r > 0.0 {
    mu_0 * i_enclosed / (2.0 * 3.141592653589793 * r)
  } else {
    0.0
  }
}

///|
/// Magnetic field from Ampere's law (solenoid)
/// n: number of turns per unit length (1/m)
/// i: current (A)
/// mu_0: vacuum permeability (H/m)
pub fn magnetic_field_ampere_solenoid(
  n : Double,
  i : Double,
  mu_0 : Double,
) -> Double {
  mu_0 * n * i
}

///|
/// Magnetic field from Ampere's law (toroid)
/// n: total number of turns
/// i: current (A)
/// r: mean radius (m)
/// mu_0: vacuum permeability (H/m)
pub fn magnetic_field_ampere_toroid(
  n : Double,
  i : Double,
  r : Double,
  mu_0 : Double,
) -> Double {
  if r > 0.0 {
    mu_0 * n * i / (2.0 * 3.141592653589793 * r)
  } else {
    0.0
  }
}

// ============================================================================
// Utility Functions: Unit Conversions (Electromagnetic Units)
// ============================================================================

///|
/// Convert Coulombs to elementary charge units
/// q: charge in Coulombs (C)
/// e: elementary charge (C)
pub fn coulombs_to_elementary_charges(q : Double, e : Double) -> Double {
  if e > 0.0 {
    q / e
  } else {
    0.0
  }
}

///|
/// Convert elementary charge units to Coulombs
/// n: number of elementary charges
/// e: elementary charge (C)
pub fn elementary_charges_to_coulombs(n : Double, e : Double) -> Double {
  n * e
}

///|
/// Convert Joules to electron-volts
/// e_j: energy in Joules (J)
/// e: elementary charge (C)
pub fn joules_to_ev(e_j : Double, e : Double) -> Double {
  if e > 0.0 {
    e_j / e
  } else {
    0.0
  }
}

///|
/// Convert electron-volts to Joules
/// e_ev: energy in electron-volts (eV)
/// e: elementary charge (C)
pub fn ev_to_joules(e_ev : Double, e : Double) -> Double {
  e_ev * e
}

///|
/// Convert Teslas to Gauss
/// b_t: magnetic field in Teslas (T)
pub fn teslas_to_gauss(b_t : Double) -> Double {
  b_t * 10000.0
}

///|
/// Convert Gauss to Teslas
/// b_g: magnetic field in Gauss (G)
pub fn gauss_to_teslas(b_g : Double) -> Double {
  b_g / 10000.0
}

///|
/// Convert Webers to Maxwells
/// phi_wb: magnetic flux in Webers (Wb)
pub fn webers_to_maxwells(phi_wb : Double) -> Double {
  phi_wb * 1.0e8
}

///|
/// Convert Maxwells to Webers
/// phi_mx: magnetic flux in Maxwells (Mx)
pub fn maxwells_to_webers(phi_mx : Double) -> Double {
  phi_mx / 1.0e8
}
