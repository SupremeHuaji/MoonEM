# MoonEM - Electromagnetism Calculation Library

**MoonEM** is a comprehensive electromagnetism calculation library written in **MoonBit**. It provides functions for electrostatics, magnetostatics, electric circuits, electromagnetic induction, electromagnetic waves, and more.

---

## Features

### Electrostatics

* **Coulomb's Law**: Electric force between point charges in vacuum and various media
* **Electric Field**: Electric field calculations for point charges, line charges, plane charges, parallel plates, and charged spheres
* **Electric Potential**: Potential due to point charges, line charges, and charged spheres
* **Potential Energy**: Electrostatic potential energy for charge configurations
* **Capacitance**: Parallel plate capacitors, spherical capacitors, cylindrical capacitors, and capacitor combinations (series, parallel)
* **Energy Storage**: Energy stored in capacitors and electric fields
* **Charge Distribution**: Surface charge density, volume charge density, linear charge density calculations

---

### Magnetostatics

* **Magnetic Field**: Magnetic field due to current-carrying wires (straight, circular loop, solenoid, toroid)
* **Magnetic Force**: Force on moving charges and current-carrying wires in magnetic fields
* **Lorentz Force**: Combined electric and magnetic forces on charged particles
* **Magnetic Moment**: Magnetic dipole moment calculations
* **Torque**: Torque on magnetic dipoles in magnetic fields
* **Biot-Savart Law**: Magnetic field calculations using Biot-Savart law
* **Ampère's Law**: Magnetic field calculations using Ampère's circuital law

---

### Electric Circuits

* **Resistance**: Resistance calculations using resistivity, length, and cross-sectional area
* **Ohm's Law**: Voltage, current, and resistance relationships
* **Power**: Electrical power calculations (P = IV, P = I²R, P = V²/R)
* **Series Circuits**: Total resistance, voltage division, current in series circuits
* **Parallel Circuits**: Total resistance, current division, voltage in parallel circuits
* **RC Circuits**: Time constant, charging and discharging behavior
* **RL Circuits**: Inductive time constant, current growth and decay
* **RLC Circuits**: Impedance, resonance frequency, quality factor
* **AC Circuits**: RMS voltage and current, impedance, phase relationships

---

### Electromagnetic Induction

* **Faraday's Law**: Induced EMF from changing magnetic flux
* **Lenz's Law**: Direction of induced current
* **Self-Inductance**: Self-inductance calculations for solenoids and toroids
* **Mutual Inductance**: Mutual inductance between coils
* **Magnetic Flux**: Magnetic flux calculations for various geometries
* **Induced EMF**: EMF from moving conductors and changing magnetic fields
* **Energy Storage**: Energy stored in magnetic fields and inductors

---

### Electromagnetic Waves

* **Wave Properties**: Wavelength, frequency, wave speed relationships (c = fλ)
* **Wave Equation**: Electric and magnetic field relationships in electromagnetic waves
* **Poynting Vector**: Energy flux in electromagnetic waves
* **Intensity**: Wave intensity calculations
* **Reflection and Refraction**: Snell's law, critical angle, Brewster's angle
* **Polarization**: Polarization angle calculations
* **Doppler Effect**: Frequency shifts for electromagnetic waves

---

### Physical Constants

* **Fundamental Constants**: Vacuum permittivity (ε₀), vacuum permeability (μ₀), speed of light (c), elementary charge (e)
* **Derived Constants**: Coulomb constant (k), impedance of free space (Z₀), fine structure constant (α)
* **Particle Properties**: Electron mass, proton mass, neutron mass
* **Quantum Constants**: Planck constant, reduced Planck constant, Bohr radius, Bohr magneton
* **Material Properties**: Relative permittivity and permeability for common materials

---

### Unit Conversions

* **Charge**: Coulombs ↔ elementary charge units
* **Voltage**: Volts ↔ kilovolts, millivolts, microvolts
* **Current**: Amperes ↔ milliamperes, microamperes
* **Resistance**: Ohms ↔ kilohms, megohms
* **Capacitance**: Farads ↔ microfarads, nanofarads, picofarads
* **Inductance**: Henries ↔ millihenries, microhenries
* **Magnetic Field**: Teslas ↔ gauss, milliteslas
* **Magnetic Flux**: Webers ↔ maxwells
* **Energy**: Joules ↔ electronvolts, kilowatt-hours
* **Power**: Watts ↔ kilowatts, megawatts, horsepower

---

### Utility Functions

* **Vector Operations**: 3D vector creation, addition, subtraction, dot product, cross product, magnitude, normalization, projection, reflection
* **Numerical Tools**: Maximum/minimum, interpolation, range mapping, range checking, averaging, RMS
* **Physical Validation**: Range validation, unit consistency checks

---

## Usage

### Basic Electrostatics

```moonbit
test "basic electrostatics" {
  // Coulomb's law: force between two charges
  let q1 = 1.0e-6  // C (1 μC)
  let q2 = 2.0e-6  // C (2 μC)
  let r = 0.1  // m (10 cm)
  let k = 8.9875517923e9  // N·m²/C²
  let force = coulomb_force(q1, q2, r, k)
  assert_eq(force > 0.0, true)

  // Electric field due to point charge
  let e_field = electric_field_point_charge(q1, r, k)
  assert_eq(e_field > 0.0, true)

  // Electric potential
  let potential = electric_potential_point_charge(q1, r, k)
  assert_eq(potential > 0.0, true)
}
```

---

### Capacitance and Energy

```moonbit
test "capacitance and energy" {
  // Parallel plate capacitor
  let epsilon_0 = 8.8541878128e-12  // F/m
  let area = 0.01  // m²
  let distance = 0.001  // m (1 mm)
  let capacitance = capacitance_parallel_plate(epsilon_0, area, distance)
  assert_eq(capacitance > 0.0, true)

  // Energy stored in capacitor
  let voltage = 100.0  // V
  let energy = capacitor_energy(capacitance, voltage)
  assert_eq(energy > 0.0, true)

  // Capacitors in series
  let c1 = 1.0e-6  // F (1 μF)
  let c2 = 2.0e-6  // F (2 μF)
  let capacitances_series = [c1, c2]
  let c_series = capacitance_series(capacitances_series)
  assert_eq(c_series > 0.0, true)

  // Capacitors in parallel
  let capacitances_parallel = [c1, c2]
  let c_parallel = capacitance_parallel(capacitances_parallel)
  assert_eq(c_parallel, 3.0e-6)
}
```

---

### Magnetostatics

```moonbit
test "magnetostatics" {
  // Magnetic field due to straight wire
  let current = 5.0  // A
  let distance = 0.05  // m (5 cm)
  let mu_0 = 1.25663706212e-6  // H/m
  let b_field = magnetic_field_wire(current, distance, mu_0)
  assert_eq(b_field > 0.0, true)

  // Magnetic field at center of circular loop
  let radius = 0.1  // m
  let b_loop = magnetic_field_loop_center(current, radius, mu_0)
  assert_eq(b_loop > 0.0, true)

  // Force on current-carrying wire
  let length = 0.5  // m
  let angle = 3.14159 / 2.0  // 90 degrees
  let force = magnetic_force_wire(current, length, b_field, angle)
  assert_eq(force > 0.0, true)
}
```

---

### Electric Circuits

```moonbit
test "electric circuits" {
  // Ohm's law
  let voltage = 12.0  // V
  let resistance = 4.0  // Ω
  let current = ohm_current(voltage, resistance)
  assert_eq(current, 3.0)

  // Power calculations
  let power = electrical_power(voltage, current)
  assert_eq(power, 36.0)
  let power_resistance = electrical_power_current_resistance(current, resistance)
  assert_eq(power_resistance, 36.0)

  // Resistors in series
  let r1 = 10.0  // Ω
  let r2 = 20.0  // Ω
  let resistances_series = [r1, r2]
  let r_series = resistance_series(resistances_series)
  assert_eq(r_series, 30.0)

  // Resistors in parallel
  let resistances_parallel = [r1, r2]
  let r_parallel = resistance_parallel(resistances_parallel)
  assert_eq((r_parallel - 6.6667).abs() < 0.1, true)

  // RC circuit time constant (tau = R * C)
  let capacitance = 1.0e-6  // F (1 μF)
  let tau = resistance * capacitance
  assert_eq(tau > 0.0, true)
}
```

---

### Electromagnetic Induction

```moonbit
test "electromagnetic induction" {
  // Faraday's law: induced EMF
  let flux_change = 0.01  // Wb
  let time = 0.1  // s
  let emf = faraday_emf(flux_change, time)
  assert_eq((emf - -0.1).abs() < 0.01, true)  // Note: negative sign from Lenz's law

  // Self-inductance of solenoid
  let mu_0 = 1.25663706212e-6  // H/m
  let n_turns = 1000.0
  let area = 0.001  // m²
  let length = 0.1  // m
  let inductance = inductance_solenoid(mu_0, n_turns, area, length)
  assert_eq(inductance > 0.0, true)

  // Energy stored in inductor
  let current = 2.0  // A
  let energy = inductor_energy(inductance, current)
  assert_eq(energy > 0.0, true)

  // RL circuit time constant (tau = L / R)
  let resistance = 10.0  // Ω
  let tau = inductance / resistance
  assert_eq(tau > 0.0, true)
}
```

---

### AC Circuits

```moonbit
test "ac circuits" {
  // RMS voltage from peak voltage
  let v_peak = 100.0  // V
  let v_rms = rms_voltage(v_peak)
  assert_eq((v_rms - 70.71).abs() < 0.1, true)

  // RMS current from peak current
  let i_peak = 5.0  // A
  let i_rms = rms_current(i_peak)
  assert_eq((i_rms - 3.536).abs() < 0.1, true)

  // Impedance in RLC series circuit
  let r = 10.0  // Ω
  let xl = 5.0  // Ω (inductive reactance)
  let xc = 3.0  // Ω (capacitive reactance)
  let z = impedance_rlc_series(r, xl, xc)
  assert_eq((z - 10.2).abs() < 0.1, true)

  // Resonant frequency of LC circuit
  let l = 0.001  // H (1 mH)
  let c = 1.0e-6  // F (1 μF)
  let f_resonant = resonant_frequency_lc(l, c)
  assert_eq(f_resonant > 0.0, true)
}
```

---

### Electromagnetic Waves

```moonbit
test "electromagnetic waves" {
  // Wave speed: c = fλ
  let frequency = 1.0e9  // Hz (1 GHz)
  let wavelength = 0.3  // m
  let speed = frequency * wavelength
  assert_eq((speed - 3.0e8).abs() < 1.0e6, true)

  // Wavelength from frequency
  let c = 299792458.0  // m/s
  let lambda = wavelength_from_frequency(frequency, c)
  assert_eq(lambda > 0.0, true)

  // Frequency from wavelength
  let f = frequency_from_wavelength(wavelength, c)
  assert_eq((f - frequency).abs() < 1.0e6, true)

  // Wave intensity (Poynting vector magnitude)
  let e_amplitude = 100.0  // V/m
  let epsilon_0 = 8.8541878128e-12  // F/m
  let intensity = em_wave_intensity(e_amplitude, c, epsilon_0)
  assert_eq(intensity > 0.0, true)
}
```

---

### Unit Conversions

```moonbit
test "unit conversions" {
  // Charge conversions
  let charge_c = 1.602176634e-19  // C (1 elementary charge)
  let e = 1.602176634e-19  // C
  let charge_e = coulombs_to_elementary_charges(charge_c, e)
  assert_eq((charge_e - 1.0).abs() < 0.0001, true)

  // Magnetic field conversions
  let b_tesla = 0.01  // T
  let b_gauss = teslas_to_gauss(b_tesla)
  assert_eq(b_gauss, 100.0)

  // Energy conversions
  let energy_j = 1.602176634e-19  // J (1 eV)
  let energy_ev = joules_to_ev(energy_j, e)
  assert_eq((energy_ev - 1.0).abs() < 0.0001, true)
}
```

---

### Vector Operations

```moonbit
test "vector operations" {
  // Create 3D vectors
  let v1 = vec3(1.0, 2.0, 3.0)
  let v2 = vec3(4.0, 5.0, 6.0)

  // Vector operations
  let dot_product = vec3_dot(v1, v2)
  let magnitude = vec3_magnitude(v1)
  
  assert_eq(magnitude > 0.0, true)
  assert_eq(dot_product > 0.0, true)
  
  // Normalize vector
  let normalized = vec3_normalize(v1)
  let mag_norm = vec3_magnitude(normalized)
  assert_eq((mag_norm - 1.0).abs() < 0.0001, true)

  // Cross product
  let cross = vec3_cross(v1, v2)
  assert_eq(vec3_magnitude(cross) > 0.0, true)
}
```

---

## Parameter Ranges

### Valid Input Ranges

* **Charge**: Any real number (typically 10⁻²⁰ to 10² C)
* **Distance**: Non-negative values (typically 10⁻¹⁵ to 10²⁶ m)
* **Electric Field**: Any real number (typically -10⁶ to 10⁶ V/m)
* **Voltage**: Any real number (typically -10⁶ to 10⁶ V)
* **Current**: Any real number (typically -10⁶ to 10⁶ A)
* **Resistance**: Positive values (typically 10⁻⁶ to 10¹² Ω)
* **Capacitance**: Positive values (typically 10⁻¹⁵ to 10 F)
* **Inductance**: Positive values (typically 10⁻⁹ to 10 H)
* **Magnetic Field**: Any real number (typically -10² to 10² T)
* **Frequency**: Positive values (typically 10⁻³ to 10²⁰ Hz)
* **Wavelength**: Positive values (typically 10⁻¹⁵ to 10²⁶ m)

---

### Typical Physical Values

* **Vacuum Permittivity (ε₀)**: 8.854×10⁻¹² F/m
* **Vacuum Permeability (μ₀)**: 1.257×10⁻⁶ H/m
* **Speed of Light (c)**: 2.998×10⁸ m/s
* **Elementary Charge (e)**: 1.602×10⁻¹⁹ C
* **Coulomb Constant (k)**: 8.988×10⁹ N·m²/C²
* **Impedance of Free Space (Z₀)**: 376.7 Ω
* **Electron Mass**: 9.109×10⁻³¹ kg
* **Proton Mass**: 1.673×10⁻²⁷ kg

---

## Testing

The project includes a comprehensive test suite covering all major functionalities:

```bash
moon test
```

### Test Coverage

* Electrostatics (Coulomb's law, electric fields, electric potential, capacitance)
* Magnetostatics (magnetic fields, magnetic forces, magnetic moments)
* Electric circuits (Ohm's law, power, series/parallel combinations, RC/RL/RLC circuits)
* Electromagnetic induction (Faraday's law, self-inductance, mutual inductance)
* AC circuits (RMS values, impedance, resonance)
* Electromagnetic waves (wave properties, intensity, Poynting vector)
* Charge distributions (Gauss's law applications)
* Unit conversions (charge, voltage, current, resistance, capacitance, inductance, magnetic field, energy)
* Vector operations (3D vector mathematics)
* Boundary conditions and edge cases
* Physical relationship verification

---

## Technical Details

### Standards and References

* **Electromagnetism Textbooks**: Griffiths, Jackson, Purcell & Morin
* **NIST Physical Constants Database**: Fundamental physical constants
* **Standard Physics Formulas**: Well-established formulas from physics literature
* **SI Units**: All calculations use International System of Units

---

### Mathematical Methods

* **Algebraic Calculations**: Direct formula applications
* **Trigonometric Functions**: For angles, vector operations, phase relationships
* **Exponential Functions**: For RC/RL circuit behavior, wave equations
* **Vector Mathematics**: 3D vector operations using standard vector algebra
* **Complex Numbers**: For AC circuit analysis (impedance calculations)

---

## Notes

1. **Units**: All calculations use SI units (meters, kilograms, seconds, Coulombs, Volts, Amperes, Ohms, Farads, Henries, Teslas, etc.)
2. **Precision**: Floating-point calculations may have numerical precision limitations
3. **Boundary Conditions**: Values outside typical physical ranges may yield unexpected results
4. **Angles**: All angles must be in radians (use `3.141592653589793` or convert from degrees)
5. **Classical Electromagnetism**: This library focuses on classical (non-quantum) electromagnetism. For quantum effects, specialized functions may be needed
6. **Coordinate Systems**: Most functions assume standard Cartesian coordinate systems
7. **Conservation Laws**: Functions verify conservation of energy where applicable
8. **Medium Properties**: Functions support calculations in vacuum and various media (specify relative permittivity/permeability)

---

## Application Scenarios

* Physics education and teaching
* Engineering calculations (electrical engineering, electronics, power systems)
* Circuit analysis and design
* Electromagnetic field simulations
* Antenna design and analysis
* Electromagnetic compatibility (EMC) calculations
* Research in electromagnetism
* Scientific computing and data analysis
* Electronics design (filters, oscillators, amplifiers)
* Power electronics (transformers, motors, generators)
* Telecommunications (signal propagation, wave analysis)
* Educational physics demonstrations and visualizations

---

## Version Information

The current version implements approximately **200+ electromagnetism functions**, covering:

* Electrostatics (Coulomb's law, electric fields, potential, capacitance)
* Magnetostatics (magnetic fields, forces, moments)
* Electric circuits (DC and AC analysis, RC/RL/RLC circuits)
* Electromagnetic induction (Faraday's law, inductance)
* Electromagnetic waves (wave properties, intensity, propagation)
* Physical constants (fundamental and derived constants)
* Unit conversions (comprehensive unit system conversions)
* Utility functions (vectors, numerical tools, validation)

The library is actively developed and aims to provide comprehensive coverage of classical electromagnetism while being optimized for MoonBit.
