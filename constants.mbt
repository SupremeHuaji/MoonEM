/// Electromagnetism physical constants module
/// Provides commonly used physical constants in electromagnetism calculations

///|
/// Fundamental electromagnetic constants
/// Vacuum permittivity (electric constant) ε₀ (F/m)
pub let vacuum_permittivity : Double = 8.8541878128e-12

///|
/// Vacuum permeability (magnetic constant) μ₀ (H/m)
pub let vacuum_permeability : Double = 1.25663706212e-6

///|
/// Speed of light in vacuum c (m/s)
pub let speed_of_light : Double = 299792458.0

///|
/// Elementary charge e (C)
pub let elementary_charge : Double = 1.602176634e-19

///|
/// Coulomb constant k = 1/(4πε₀) (N·m²/C²)
pub let coulomb_constant : Double = 8.9875517923e9

///|
/// Common alias - vacuum permittivity
pub let epsilon_0 : Double = vacuum_permittivity

///|
/// Common alias - vacuum permeability
pub let mu_0 : Double = vacuum_permeability

///|
/// Common alias - speed of light
pub let c : Double = speed_of_light

///|
/// Common alias - elementary charge
pub let e : Double = elementary_charge

///|
/// Common alias - Coulomb constant
pub let k_e : Double = coulomb_constant

///|
/// Fine structure constant α
pub let fine_structure_constant : Double = 7.2973525693e-3

///|
/// Reduced Planck constant ħ = h/(2π) (J·s)
pub let reduced_planck_constant : Double = 1.054571817e-34

///|
/// Planck constant h (J·s)
pub let planck_constant : Double = 6.62607015e-34

///|
/// Boltzmann constant k_B (J/K)
pub let boltzmann_constant : Double = 1.380649e-23

///|
/// Electron mass m_e (kg)
pub let electron_mass : Double = 9.1093837015e-31

///|
/// Proton mass m_p (kg)
pub let proton_mass : Double = 1.67262192369e-27

///|
/// Neutron mass m_n (kg)
pub let neutron_mass : Double = 1.67492749804e-27

///|
/// Avogadro's number N_A (1/mol)
pub let avogadro_number : Double = 6.02214076e23

///|
/// Faraday constant F = N_A·e (C/mol)
pub let faraday_constant : Double = 96485.33212

///|
/// Rydberg constant R_∞ (1/m)
pub let rydberg_constant : Double = 10973731.568160

///|
/// Bohr radius a_0 (m)
pub let bohr_radius : Double = 5.29177210903e-11

///|
/// Bohr magneton μ_B (J/T)
pub let bohr_magneton : Double = 9.2740100783e-24

///|
/// Nuclear magneton μ_N (J/T)
pub let nuclear_magneton : Double = 5.0507837461e-27

///|
/// Magnetic flux quantum Φ_0 (Wb)
pub let magnetic_flux_quantum : Double = 2.067833848e-15

///|
/// Josephson constant K_J (Hz/V)
pub let josephson_constant : Double = 483597.8484e9

///|
/// Von Klitzing constant R_K (Ω)
pub let von_klitzing_constant : Double = 25812.80745

///|
/// Conductance quantum G_0 (S)
pub let conductance_quantum : Double = 7.748091729e-5

///|
/// Impedance of free space Z_0 = √(μ₀/ε₀) (Ω)
pub let impedance_of_free_space : Double = 376.730313668

///|
/// Common alias - impedance of free space
pub let z_0 : Double = impedance_of_free_space

///|
/// Stefan-Boltzmann constant σ (W/(m²·K⁴))
pub let stefan_boltzmann_constant : Double = 5.670374419e-8

///|
/// Wien displacement constant b (m·K)
pub let wien_displacement_constant : Double = 2.897771955e-3

///|
/// First radiation constant c₁ (W·m²)
pub let first_radiation_constant : Double = 3.741771852e-16

///|
/// Second radiation constant c₂ (m·K)
pub let second_radiation_constant : Double = 1.438776877e-2

///|
/// Permittivity of free space (same as vacuum permittivity)
pub let permittivity_of_free_space : Double = vacuum_permittivity

///|
/// Permeability of free space (same as vacuum permeability)
pub let permeability_of_free_space : Double = vacuum_permeability

///|
/// Relative permittivity of vacuum (dimensionless)
pub let relative_permittivity_vacuum : Double = 1.0

///|
/// Relative permeability of vacuum (dimensionless)
pub let relative_permeability_vacuum : Double = 1.0

///|
/// Common relative permittivity values
/// Relative permittivity of air (approximately 1.0006)
pub let relative_permittivity_air : Double = 1.0006

///|
/// Relative permittivity of water (at 20°C)
pub let relative_permittivity_water : Double = 80.1

///|
/// Relative permittivity of glass (typical)
pub let relative_permittivity_glass : Double = 5.0

///|
/// Relative permittivity of silicon
pub let relative_permittivity_silicon : Double = 11.7

///|
/// Relative permittivity of silicon dioxide (SiO₂)
pub let relative_permittivity_silicon_dioxide : Double = 3.9

///|
/// Common relative permeability values
/// Relative permeability of air (approximately 1.0)
pub let relative_permeability_air : Double = 1.0

///|
/// Relative permeability of water (approximately 1.0)
pub let relative_permeability_water : Double = 1.0

///|
/// Relative permeability of iron (typical, varies with field)
pub let relative_permeability_iron : Double = 5000.0

///|
/// Relative permeability of nickel
pub let relative_permeability_nickel : Double = 600.0

///|
/// Relative permeability of cobalt
pub let relative_permeability_cobalt : Double = 250.0

///|
/// Common electrical resistivity values (Ω·m)
/// Resistivity of copper (at 20°C)
pub let resistivity_copper : Double = 1.68e-8

///|
/// Resistivity of aluminum (at 20°C)
pub let resistivity_aluminum : Double = 2.65e-8

///|
/// Resistivity of silver (at 20°C)
pub let resistivity_silver : Double = 1.59e-8

///|
/// Resistivity of gold (at 20°C)
pub let resistivity_gold : Double = 2.44e-8

///|
/// Resistivity of iron (at 20°C)
pub let resistivity_iron : Double = 9.7e-8

///|
/// Resistivity of silicon (intrinsic, at 20°C)
pub let resistivity_silicon : Double = 2.3e3

///|
/// Common electrical conductivity values (S/m)
/// Conductivity of copper (at 20°C)
pub let conductivity_copper : Double = 5.96e7

///|
/// Conductivity of aluminum (at 20°C)
pub let conductivity_aluminum : Double = 3.77e7

///|
/// Conductivity of silver (at 20°C)
pub let conductivity_silver : Double = 6.30e7

///|
/// Conductivity of gold (at 20°C)
pub let conductivity_gold : Double = 4.10e7

///|
/// Conductivity of iron (at 20°C)
pub let conductivity_iron : Double = 1.03e7

///|
/// Standard reference temperature (K) - 20°C
pub let standard_temperature : Double = 293.15

///|
/// Standard reference pressure (Pa)
pub let standard_pressure : Double = 101325.0

///|
/// Temperature coefficient of resistance for copper (1/K)
pub let temperature_coefficient_copper : Double = 0.00393

///|
/// Temperature coefficient of resistance for aluminum (1/K)
pub let temperature_coefficient_aluminum : Double = 0.0039

///|
/// Temperature coefficient of resistance for iron (1/K)
pub let temperature_coefficient_iron : Double = 0.0050

///|
/// Electron charge-to-mass ratio e/m_e (C/kg)
pub let electron_charge_to_mass_ratio : Double = 1.758820010e11

///|
/// Proton charge-to-mass ratio e/m_p (C/kg)
pub let proton_charge_to_mass_ratio : Double = 9.578833156e7

///|
/// Classical electron radius r_e (m)
pub let classical_electron_radius : Double = 2.8179403262e-15

///|
/// Thomson cross section σ_T (m²)
pub let thomson_cross_section : Double = 6.6524587321e-29

///|
/// Compton wavelength of electron λ_C (m)
pub let compton_wavelength_electron : Double = 2.42631023867e-12

///|
/// Compton wavelength of proton λ_Cp (m)
pub let compton_wavelength_proton : Double = 1.32140985539e-15

///|
/// Hartree energy E_h (J)
pub let hartree_energy : Double = 4.3597447222071e-18

///|
/// Rydberg energy E_Ry (J)
pub let rydberg_energy : Double = 2.1798723611035e-18

///|
/// Atomic mass unit u (kg)
pub let atomic_mass_unit : Double = 1.66053906660e-27

///|
/// Unified atomic mass unit (same as atomic mass unit)
pub let unified_atomic_mass_unit : Double = atomic_mass_unit

///|
/// Common alias - atomic mass unit
pub let u : Double = atomic_mass_unit

///|
/// Common alias - electron mass
pub let m_e : Double = electron_mass

///|
/// Common alias - proton mass
pub let m_p : Double = proton_mass

///|
/// Common alias - elementary charge
pub let q_e : Double = elementary_charge

///|
/// Common alias - Boltzmann constant
pub let k_B : Double = boltzmann_constant

///|
/// Common alias - Planck constant
pub let h : Double = planck_constant

///|
/// Common alias - reduced Planck constant
pub let hbar : Double = reduced_planck_constant
