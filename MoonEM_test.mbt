/// MoonEM 测试用例
/// 全面测试电磁学库的各项功能

// ============================================================================
// 1. 静电学测试 - 库仑定律（Electrostatics - Coulomb's Law）
// ============================================================================

///|
test "coulomb_force - basic calculation" {
  // 两个点电荷：q1=1e-6 C, q2=2e-6 C, 距离 0.1 m, k=8.99e9
  // 库仑力 = 8.99e9 * 1e-6 * 2e-6 / (0.1)^2 = 1.798 N
  let result = coulomb_force(1.0e-6, 2.0e-6, 0.1, 8.99e9)
  assert_eq((result - 1.798).abs() < 0.01, true)
}

///|
test "coulomb_force_vacuum - basic calculation" {
  // q1=1e-6 C, q2=1e-6 C, 距离 0.1 m, epsilon_0=8.85e-12
  // 库仑力 = 1e-6 * 1e-6 / (4*π*8.85e-12*0.01) ≈ 0.899 N
  let result = coulomb_force_vacuum(1.0e-6, 1.0e-6, 0.1, 8.85e-12)
  assert_eq((result - 0.899).abs() < 0.01, true)
}

///|
test "coulomb_force_medium - water medium" {
  // 在水中：q1=1e-6 C, q2=1e-6 C, 距离 0.1 m, epsilon_r=80, epsilon_0=8.85e-12
  // 库仑力 = 1e-6 * 1e-6 / (4*π*80*8.85e-12*0.01) ≈ 0.0112 N
  let result = coulomb_force_medium(1.0e-6, 1.0e-6, 0.1, 80.0, 8.85e-12)
  assert_eq((result - 0.0112).abs() < 0.001, true)
}

///|
test "coulomb_force - zero distance" {
  // 距离为0，应返回0
  let result = coulomb_force(1.0e-6, 2.0e-6, 0.0, 8.99e9)
  assert_eq(result, 0.0)
}

// ============================================================================
// 2. 电场测试（Electric Field）
// ============================================================================

///|
test "electric_field_point_charge - basic calculation" {
  // 点电荷 q=1e-6 C, 距离 0.1 m, k=8.99e9
  // 电场 = 8.99e9 * 1e-6 / 0.01 = 899000 N/C
  let result = electric_field_point_charge(1.0e-6, 0.1, 8.99e9)
  assert_eq((result - 899000.0).abs() < 100.0, true)
}

///|
test "electric_field_point_charge_vacuum - basic calculation" {
  // q=1e-6 C, r=0.1 m, epsilon_0=8.85e-12
  // 电场 = 1e-6 / (4*π*8.85e-12*0.01) ≈ 899000 N/C
  let result = electric_field_point_charge_vacuum(1.0e-6, 0.1, 8.85e-12)
  assert_eq((result - 899000.0).abs() < 1000.0, true)
}

///|
test "electric_field_line_charge - basic calculation" {
  // 线电荷密度 lambda=1e-6 C/m, 距离 0.1 m, epsilon_0=8.85e-12
  // 电场 = 1e-6 / (2*π*8.85e-12*0.1) ≈ 179800 N/C
  let result = electric_field_line_charge(1.0e-6, 0.1, 8.85e-12)
  assert_eq((result - 179800.0).abs() < 1000.0, true)
}

///|
test "electric_field_plane_charge - basic calculation" {
  // 面电荷密度 sigma=1e-6 C/m², epsilon_0=8.85e-12
  // 电场 = 1e-6 / (2*8.85e-12) ≈ 56497 N/C
  let result = electric_field_plane_charge(1.0e-6, 8.85e-12)
  assert_eq((result - 56497.0).abs() < 100.0, true)
}

///|
test "electric_field_parallel_plates - basic calculation" {
  // 平行板：sigma=1e-6 C/m², epsilon_0=8.85e-12
  // 电场 = 1e-6 / 8.85e-12 ≈ 112994 N/C
  let result = electric_field_parallel_plates(1.0e-6, 8.85e-12)
  assert_eq((result - 112994.0).abs() < 100.0, true)
}

///|
test "electric_force - basic calculation" {
  // 电荷 q=1e-6 C, 电场 E=1000 N/C
  // 电场力 = 1e-6 * 1000 = 0.001 N
  let result = electric_force(1.0e-6, 1000.0)
  assert_eq(result, 0.001)
}

// ============================================================================
// 3. 电势和电势能测试（Electric Potential and Potential Energy）
// ============================================================================

///|
test "electric_potential_point_charge - basic calculation" {
  // 点电荷 q=1e-6 C, 距离 0.1 m, k=8.99e9
  // 电势 = 8.99e9 * 1e-6 / 0.1 = 89900 V
  let result = electric_potential_point_charge(1.0e-6, 0.1, 8.99e9)
  assert_eq((result - 89900.0).abs() < 100.0, true)
}

///|
test "electric_potential_energy - basic calculation" {
  // 两个点电荷：q1=1e-6 C, q2=1e-6 C, 距离 0.1 m, k=8.99e9
  // 电势能 = 8.99e9 * 1e-6 * 1e-6 / 0.1 = 0.0899 J
  let result = electric_potential_energy(1.0e-6, 1.0e-6, 0.1, 8.99e9)
  assert_eq((result - 0.0899).abs() < 0.001, true)
}

///|
test "electric_potential_energy_from_potential - basic calculation" {
  // 电荷 q=1e-6 C, 电势 V=1000 V
  // 电势能 = 1e-6 * 1000 = 0.001 J
  let result = electric_potential_energy_from_potential(1.0e-6, 1000.0)
  assert_eq(result, 0.001)
}

///|
test "potential_difference - basic calculation" {
  // 电场 E=1000 V/m, 距离 d=0.1 m
  // 电势差 = 1000 * 0.1 = 100 V
  let result = potential_difference(1000.0, 0.1)
  assert_eq(result, 100.0)
}

///|
test "electric_field_from_potential - basic calculation" {
  // 电势差 delta_v=100 V, 距离 d=0.1 m
  // 电场 = 100 / 0.1 = 1000 V/m
  let result = electric_field_from_potential(100.0, 0.1)
  assert_eq(result, 1000.0)
}

// ============================================================================
// 4. 电容测试（Capacitance）
// ============================================================================

///|
test "capacitance_parallel_plate - basic calculation" {
  // 平行板电容器：epsilon=8.85e-12, 面积 0.01 m², 间距 0.001 m
  // 电容 = 8.85e-12 * 0.01 / 0.001 = 8.85e-11 F
  let result = capacitance_parallel_plate(8.85e-12, 0.01, 0.001)
  assert_eq((result - 8.85e-11).abs() < 1.0e-13, true)
}

///|
test "capacitance_parallel_plate_medium - with dielectric" {
  // 平行板电容器（有介质）：epsilon_r=3, epsilon_0=8.85e-12, 面积 0.01 m², 间距 0.001 m
  // 电容 = 3 * 8.85e-12 * 0.01 / 0.001 = 2.655e-10 F
  let result = capacitance_parallel_plate_medium(3.0, 8.85e-12, 0.01, 0.001)
  assert_eq((result - 2.655e-10).abs() < 1.0e-12, true)
}

///|
test "capacitance_spherical - basic calculation" {
  // 球形电容器：epsilon=8.85e-12, r1=0.05 m, r2=0.1 m
  // 电容 = 4*π*8.85e-12*0.05*0.1/(0.1-0.05) ≈ 1.11e-11 F
  let result = capacitance_spherical(8.85e-12, 0.05, 0.1)
  assert_eq((result - 1.11e-11).abs() < 1.0e-13, true)
}

///|
test "capacitor_energy - basic calculation" {
  // 电容 C=1e-6 F, 电压 V=100 V
  // 能量 = 0.5 * 1e-6 * 10000 = 0.005 J
  let result = capacitor_energy(1.0e-6, 100.0)
  assert_eq((result - 0.005).abs() < 1.0e-10, true)
}

///|
test "capacitor_charge - basic calculation" {
  // 电容 C=1e-6 F, 电压 V=100 V
  // 电荷 = 1e-6 * 100 = 0.0001 C
  let result = capacitor_charge(1.0e-6, 100.0)
  assert_eq((result - 0.0001).abs() < 1.0e-10, true)
}

///|
test "capacitance_series - two capacitors" {
  // 两个电容串联：C1=1e-6 F, C2=2e-6 F
  // 等效电容 = 1/(1/1e-6 + 1/2e-6) = 1/(1.5e6) ≈ 6.67e-7 F
  let capacitances = [1.0e-6, 2.0e-6]
  let result = capacitance_series(capacitances)
  assert_eq((result - 6.67e-7).abs() < 1.0e-8, true)
}

///|
test "capacitance_parallel - two capacitors" {
  // 两个电容并联：C1=1e-6 F, C2=2e-6 F
  // 等效电容 = 1e-6 + 2e-6 = 3e-6 F
  let capacitances = [1.0e-6, 2.0e-6]
  let result = capacitance_parallel(capacitances)
  assert_eq(result, 3.0e-6)
}

// ============================================================================
// 5. 电流和电阻测试（Current and Resistance）
// ============================================================================

///|
test "current_from_charge - basic calculation" {
  // 电荷 q=1 C, 时间 t=1 s
  // 电流 = 1 / 1 = 1 A
  let result = current_from_charge(1.0, 1.0)
  assert_eq(result, 1.0)
}

///|
test "charge_from_current - basic calculation" {
  // 电流 i=2 A, 时间 t=5 s
  // 电荷 = 2 * 5 = 10 C
  let result = charge_from_current(2.0, 5.0)
  assert_eq(result, 10.0)
}

///|
test "current_density - basic calculation" {
  // 电流 i=10 A, 面积 a=0.01 m²
  // 电流密度 = 10 / 0.01 = 1000 A/m²
  let result = current_density(10.0, 0.01)
  assert_eq(result, 1000.0)
}

///|
test "resistance_from_resistivity - basic calculation" {
  // 电阻率 rho=1.68e-8 Ω·m, 长度 l=10 m, 面积 a=1e-6 m²
  // 电阻 = 1.68e-8 * 10 / 1e-6 = 0.168 Ω
  let result = resistance_from_resistivity(1.68e-8, 10.0, 1.0e-6)
  assert_eq((result - 0.168).abs() < 0.001, true)
}

///|
test "resistance_temperature - basic calculation" {
  // 参考温度下电阻 r0=100 Ω, 温度系数 alpha=0.0039 1/K, t0=20°C, t=100°C
  // 电阻 = 100 * (1 + 0.0039 * 80) = 131.2 Ω
  let result = resistance_temperature(100.0, 0.0039, 293.15, 373.15)
  assert_eq((result - 131.2).abs() < 0.1, true)
}

///|
test "resistance_series - two resistors" {
  // 两个电阻串联：R1=10 Ω, R2=20 Ω
  // 等效电阻 = 10 + 20 = 30 Ω
  let resistances = [10.0, 20.0]
  let result = resistance_series(resistances)
  assert_eq(result, 30.0)
}

///|
test "resistance_parallel - two resistors" {
  // 两个电阻并联：R1=10 Ω, R2=10 Ω
  // 等效电阻 = 1/(1/10 + 1/10) = 5 Ω
  let resistances = [10.0, 10.0]
  let result = resistance_parallel(resistances)
  assert_eq(result, 5.0)
}

// ============================================================================
// 6. 欧姆定律和功率测试（Ohm's Law and Power）
// ============================================================================

///|
test "ohm_voltage - basic calculation" {
  // 电流 i=2 A, 电阻 r=10 Ω
  // 电压 = 2 * 10 = 20 V
  let result = ohm_voltage(2.0, 10.0)
  assert_eq(result, 20.0)
}

///|
test "ohm_current - basic calculation" {
  // 电压 v=20 V, 电阻 r=10 Ω
  // 电流 = 20 / 10 = 2 A
  let result = ohm_current(20.0, 10.0)
  assert_eq(result, 2.0)
}

///|
test "ohm_resistance - basic calculation" {
  // 电压 v=20 V, 电流 i=2 A
  // 电阻 = 20 / 2 = 10 Ω
  let result = ohm_resistance(20.0, 2.0)
  assert_eq(result, 10.0)
}

///|
test "electrical_power - basic calculation" {
  // 电压 v=20 V, 电流 i=2 A
  // 功率 = 20 * 2 = 40 W
  let result = electrical_power(20.0, 2.0)
  assert_eq(result, 40.0)
}

///|
test "electrical_power_current_resistance - basic calculation" {
  // 电流 i=2 A, 电阻 r=10 Ω
  // 功率 = 2² * 10 = 40 W
  let result = electrical_power_current_resistance(2.0, 10.0)
  assert_eq(result, 40.0)
}

///|
test "electrical_power_voltage_resistance - basic calculation" {
  // 电压 v=20 V, 电阻 r=10 Ω
  // 功率 = 20² / 10 = 40 W
  let result = electrical_power_voltage_resistance(20.0, 10.0)
  assert_eq(result, 40.0)
}

///|
test "electrical_energy - basic calculation" {
  // 功率 p=100 W, 时间 t=3600 s
  // 能量 = 100 * 3600 = 360000 J
  let result = electrical_energy(100.0, 3600.0)
  assert_eq(result, 360000.0)
}

// ============================================================================
// 7. 静磁学测试 - 磁场（Magnetostatics - Magnetic Field）
// ============================================================================

///|
test "magnetic_field_wire - basic calculation" {
  // 长直导线：电流 i=10 A, 距离 r=0.1 m, mu_0=1.26e-6
  // 磁场 = 1.26e-6 * 10 / (2*π*0.1) ≈ 2.0e-5 T
  let result = magnetic_field_wire(10.0, 0.1, 1.26e-6)
  assert_eq((result - 2.0e-5).abs() < 1.0e-6, true)
}

///|
test "magnetic_field_loop_center - basic calculation" {
  // 圆环中心：电流 i=10 A, 半径 r=0.1 m, mu_0=1.26e-6
  // 磁场 = 1.26e-6 * 10 / (2*0.1) = 6.3e-5 T
  let result = magnetic_field_loop_center(10.0, 0.1, 1.26e-6)
  assert_eq((result - 6.3e-5).abs() < 1.0e-6, true)
}

///|
test "magnetic_field_solenoid - basic calculation" {
  // 螺线管：n=1000 1/m, 电流 i=1 A, mu_0=1.26e-6
  // 磁场 = 1.26e-6 * 1000 * 1 = 0.00126 T
  let result = magnetic_field_solenoid(1000.0, 1.0, 1.26e-6)
  assert_eq((result - 0.00126).abs() < 1.0e-6, true)
}

///|
test "magnetic_force_charge - perpendicular motion" {
  // 运动电荷：q=1e-6 C, v=100 m/s, B=0.1 T, theta=90° (π/2)
  // 磁力 = 1e-6 * 100 * 0.1 * sin(π/2) = 0.00001 N
  let theta = 3.141592653589793 / 2.0
  let result = magnetic_force_charge(1.0e-6, 100.0, 0.1, theta)
  assert_eq((result - 0.00001).abs() < 1.0e-7, true)
}

///|
test "magnetic_force_wire - perpendicular field" {
  // 载流导线：电流 i=10 A, 长度 l=0.1 m, B=0.1 T, theta=90°
  // 磁力 = 10 * 0.1 * 0.1 * sin(π/2) = 0.1 N
  let theta = 3.141592653589793 / 2.0
  let result = magnetic_force_wire(10.0, 0.1, 0.1, theta)
  assert_eq((result - 0.1).abs() < 0.001, true)
}

// ============================================================================
// 8. 磁矩和转矩测试（Magnetic Moment and Torque）
// ============================================================================

///|
test "magnetic_moment_loop - basic calculation" {
  // 电流环：电流 i=10 A, 面积 a=0.01 m²
  // 磁矩 = 10 * 0.01 = 0.1 A·m²
  let result = magnetic_moment_loop(10.0, 0.01)
  assert_eq(result, 0.1)
}

///|
test "magnetic_torque - basic calculation" {
  // 磁矩 mu=0.1 A·m², 磁场 B=0.1 T, 角度 theta=90°
  // 转矩 = 0.1 * 0.1 * sin(π/2) = 0.01 N·m
  let theta = 3.141592653589793 / 2.0
  let result = magnetic_torque(0.1, 0.1, theta)
  assert_eq((result - 0.01).abs() < 1.0e-10, true)
}

// ============================================================================
// 9. 电感测试（Inductance）
// ============================================================================

///|
test "inductance_solenoid - basic calculation" {
  // 螺线管：mu=1.26e-6, n=1000 1/m, 面积 a=0.01 m², 长度 l=0.1 m
  // 电感 = 1.26e-6 * 1000000 * 0.01 * 0.1 = 1.26e-3 H
  let result = inductance_solenoid(1.26e-6, 1000.0, 0.01, 0.1)
  assert_eq((result - 1.26e-3).abs() < 1.0e-5, true)
}

///|
test "inductor_energy - basic calculation" {
  // 电感 L=0.001 H, 电流 i=10 A
  // 能量 = 0.5 * 0.001 * 100 = 0.05 J
  let result = inductor_energy(0.001, 10.0)
  assert_eq(result, 0.05)
}

///|
test "inductor_voltage - basic calculation" {
  // 电感 L=0.001 H, 电流变化率 di_dt=100 A/s
  // 电压 = 0.001 * 100 = 0.1 V
  let result = inductor_voltage(0.001, 100.0)
  assert_eq(result, 0.1)
}

///|
test "inductance_series - two inductors" {
  // 两个电感串联：L1=0.001 H, L2=0.002 H
  // 等效电感 = 0.001 + 0.002 = 0.003 H
  let inductances = [0.001, 0.002]
  let result = inductance_series(inductances)
  assert_eq(result, 0.003)
}

///|
test "inductance_parallel - two inductors" {
  // 两个电感并联：L1=0.001 H, L2=0.001 H
  // 等效电感 = 1/(1/0.001 + 1/0.001) = 0.0005 H
  let inductances = [0.001, 0.001]
  let result = inductance_parallel(inductances)
  assert_eq(result, 0.0005)
}

// ============================================================================
// 10. 电磁感应测试（Electromagnetic Induction）
// ============================================================================

///|
test "faraday_emf - basic calculation" {
  // 磁通变化 delta_phi=0.01 Wb, 时间 delta_t=0.1 s
  // 感应电动势 = -0.01 / 0.1 = -0.1 V
  let result = faraday_emf(0.01, 0.1)
  assert_eq((result - -0.1).abs() < 1.0e-10, true)
}

///|
test "magnetic_flux - perpendicular field" {
  // 磁场 B=0.1 T, 面积 a=0.01 m², 角度 theta=0° (垂直)
  // 磁通 = 0.1 * 0.01 * cos(0) = 0.001 Wb
  let result = magnetic_flux(0.1, 0.01, 0.0)
  assert_eq(result, 0.001)
}

///|
test "motional_emf - basic calculation" {
  // 动生电动势：B=0.1 T, 长度 l=0.1 m, 速度 v=10 m/s
  // 电动势 = 0.1 * 0.1 * 10 = 0.1 V
  let result = motional_emf(0.1, 0.1, 10.0)
  assert_eq((result - 0.1).abs() < 1.0e-10, true)
}

///|
test "self_induced_emf - basic calculation" {
  // 自感电动势：L=0.001 H, di_dt=100 A/s
  // 电动势 = -0.001 * 100 = -0.1 V
  let result = self_induced_emf(0.001, 100.0)
  assert_eq(result, -0.1)
}

// ============================================================================
// 11. 交流电路测试（AC Circuits）
// ============================================================================

///|
test "angular_frequency - basic calculation" {
  // 频率 f=50 Hz
  // 角频率 = 2*π*50 ≈ 314.16 rad/s
  let result = angular_frequency(50.0)
  assert_eq((result - 314.16).abs() < 0.1, true)
}

///|
test "capacitive_reactance - basic calculation" {
  // 电容 C=1e-6 F, 角频率 omega=314.16 rad/s
  // 容抗 = 1/(314.16*1e-6) ≈ 3183 Ω
  let omega = 314.16
  let result = capacitive_reactance(1.0e-6, omega)
  assert_eq((result - 3183.0).abs() < 10.0, true)
}

///|
test "inductive_reactance - basic calculation" {
  // 电感 L=0.001 H, 角频率 omega=314.16 rad/s
  // 感抗 = 0.001 * 314.16 ≈ 0.314 Ω
  let omega = 314.16
  let result = inductive_reactance(0.001, omega)
  assert_eq((result - 0.314).abs() < 0.01, true)
}

///|
test "impedance_rlc_series - basic calculation" {
  // RLC串联：R=10 Ω, X_L=5 Ω, X_C=3 Ω
  // 阻抗 = sqrt(10² + (5-3)²) = sqrt(104) ≈ 10.2 Ω
  let result = impedance_rlc_series(10.0, 5.0, 3.0)
  assert_eq((result - 10.2).abs() < 0.1, true)
}

///|
test "resonant_frequency_lc - basic calculation" {
  // LC电路：L=0.001 H, C=1e-6 F
  // 谐振频率 = 1/(2*π*sqrt(0.001*1e-6)) ≈ 159.15 Hz
  let result = resonant_frequency_lc(0.001, 1.0e-6)
  // 验证计算正确性：f = 1/(2π√LC)
  let expected = 1.0 / (2.0 * 3.141592653589793 * Double::sqrt(0.001 * 1.0e-6))
  // 结果应该等于预期值（允许小的数值误差）
  assert_eq((result - expected).abs() < 0.01, true)
}

///|
test "rms_voltage - basic calculation" {
  // 峰值电压 v_peak=100 V
  // RMS电压 = 100 / sqrt(2) ≈ 70.71 V
  let result = rms_voltage(100.0)
  assert_eq((result - 70.71).abs() < 0.1, true)
}

///|
test "peak_voltage - basic calculation" {
  // RMS电压 v_rms=70.71 V
  // 峰值电压 = 70.71 * sqrt(2) ≈ 100 V
  let result = peak_voltage(70.71)
  assert_eq((result - 100.0).abs() < 0.1, true)
}

///|
test "ac_power_average - basic calculation" {
  // RMS电压 v_rms=100 V, RMS电流 i_rms=2 A, 相位角 phi=0°
  // 平均功率 = 100 * 2 * cos(0) = 200 W
  let result = ac_power_average(100.0, 2.0, 0.0)
  assert_eq(result, 200.0)
}

// ============================================================================
// 12. 电磁波测试（Electromagnetic Waves）
// ============================================================================

///|
test "wavelength_from_frequency - basic calculation" {
  // 频率 f=1e6 Hz, 波速 v=3e8 m/s
  // 波长 = 3e8 / 1e6 = 300 m
  let result = wavelength_from_frequency(1.0e6, 3.0e8)
  assert_eq(result, 300.0)
}

///|
test "frequency_from_wavelength - basic calculation" {
  // 波长 lambda=300 m, 波速 v=3e8 m/s
  // 频率 = 3e8 / 300 = 1e6 Hz
  let result = frequency_from_wavelength(300.0, 3.0e8)
  assert_eq(result, 1.0e6)
}

///|
test "photon_energy - basic calculation" {
  // 频率 f=1e15 Hz, 普朗克常数 h=6.626e-34 J·s
  // 光子能量 = 6.626e-34 * 1e15 = 6.626e-19 J
  let result = photon_energy(1.0e15, 6.626e-34)
  assert_eq((result - 6.626e-19).abs() < 1.0e-21, true)
}

///|
test "photon_energy_wavelength - basic calculation" {
  // 波长 lambda=500e-9 m, 光速 c=3e8 m/s, h=6.626e-34 J·s
  // 光子能量 = 6.626e-34 * 3e8 / 500e-9 ≈ 3.976e-19 J
  let result = photon_energy_wavelength(500.0e-9, 3.0e8, 6.626e-34)
  assert_eq((result - 3.976e-19).abs() < 1.0e-21, true)
}

///|
test "em_wave_intensity - basic calculation" {
  // 电场振幅 e0=100 V/m, 光速 c=3e8 m/s, epsilon_0=8.85e-12
  // 强度 = 0.5 * 8.85e-12 * 3e8 * 10000 ≈ 13.275 W/m²
  let result = em_wave_intensity(100.0, 3.0e8, 8.85e-12)
  assert_eq((result - 13.275).abs() < 0.1, true)
}

// ============================================================================
// 13. 电荷分布测试（Charge Distribution）
// ============================================================================

///|
test "linear_charge_density - basic calculation" {
  // 总电荷 q=1e-6 C, 长度 l=0.1 m
  // 线电荷密度 = 1e-6 / 0.1 = 1e-5 C/m
  let result = linear_charge_density(1.0e-6, 0.1)
  assert_eq((result - 1.0e-5).abs() < 1.0e-10, true)
}

///|
test "surface_charge_density - basic calculation" {
  // 总电荷 q=1e-6 C, 面积 a=0.01 m²
  // 面电荷密度 = 1e-6 / 0.01 = 1e-4 C/m²
  let result = surface_charge_density(1.0e-6, 0.01)
  assert_eq((result - 1.0e-4).abs() < 1.0e-10, true)
}

///|
test "volume_charge_density - basic calculation" {
  // 总电荷 q=1e-6 C, 体积 v=0.001 m³
  // 体电荷密度 = 1e-6 / 0.001 = 1e-3 C/m³
  let result = volume_charge_density(1.0e-6, 0.001)
  assert_eq(result, 1.0e-3)
}

// ============================================================================
// 14. 高斯定律应用测试（Gauss's Law Applications）
// ============================================================================

///|
test "electric_flux_gauss - basic calculation" {
  // 封闭电荷 q_enclosed=1e-6 C, epsilon_0=8.85e-12
  // 电通量 = 1e-6 / 8.85e-12 ≈ 112994 N·m²/C
  let result = electric_flux_gauss(1.0e-6, 8.85e-12)
  assert_eq((result - 112994.0).abs() < 100.0, true)
}

///|
test "electric_field_gauss_sphere - basic calculation" {
  // 球对称：q_enclosed=1e-6 C, 距离 r=0.1 m, epsilon_0=8.85e-12
  // 电场 = 1e-6 / (4*π*8.85e-12*0.01) ≈ 899000 N/C
  let result = electric_field_gauss_sphere(1.0e-6, 0.1, 8.85e-12)
  assert_eq((result - 899000.0).abs() < 1000.0, true)
}

// ============================================================================
// 15. 单位转换测试（Unit Conversions）
// ============================================================================

///|
test "teslas_to_gauss - basic calculation" {
  // 1 T = 10000 G
  // 0.1 T = 1000 G
  let result = teslas_to_gauss(0.1)
  assert_eq(result, 1000.0)
}

///|
test "gauss_to_teslas - basic calculation" {
  // 10000 G = 1 T
  let result = gauss_to_teslas(10000.0)
  assert_eq(result, 1.0)
}

///|
test "joules_to_ev - basic calculation" {
  // 能量 e_j=1.602e-19 J, 基本电荷 e=1.602e-19 C
  // 1.602e-19 J = 1 eV
  let result = joules_to_ev(1.602e-19, 1.602e-19)
  assert_eq((result - 1.0).abs() < 0.0001, true)
}

///|
test "ev_to_joules - basic calculation" {
  // 能量 e_ev=1 eV, 基本电荷 e=1.602e-19 C
  // 1 eV = 1.602e-19 J
  let result = ev_to_joules(1.0, 1.602e-19)
  assert_eq((result - 1.602e-19).abs() < 1.0e-22, true)
}

// ============================================================================
// 16. 综合测试和边界条件（Comprehensive Tests and Edge Cases）
// ============================================================================

///|
test "energy conservation - capacitor discharge" {
  // 测试电容器能量守恒
  // 电容 C=1e-6 F, 初始电压 V0=100 V
  let c = 1.0e-6
  let v0 = 100.0

  // 初始能量
  let e0 = capacitor_energy(c, v0)

  // 初始电荷
  let q0 = capacitor_charge(c, v0)

  // 从电荷计算能量
  let e_from_charge = capacitor_energy_from_charge(q0, c)

  // 能量应该相等
  assert_eq((e0 - e_from_charge).abs() < 1.0e-10, true)
}

///|
test "power relationship - ohm's law" {
  // 测试功率与欧姆定律的关系
  // 电压 v=20 V, 电流 i=2 A
  let v = 20.0
  let i = 2.0

  // 从电压和电流计算功率
  let p_vi = electrical_power(v, i)

  // 计算电阻
  let r = ohm_resistance(v, i)

  // 从电流和电阻计算功率
  let p_ir = electrical_power_current_resistance(i, r)

  // 从电压和电阻计算功率
  let p_vr = electrical_power_voltage_resistance(v, r)

  // 所有功率应该相等
  assert_eq((p_vi - p_ir).abs() < 0.0001, true)
  assert_eq((p_vi - p_vr).abs() < 0.0001, true)
}

///|
test "zero cases - various functions" {
  // 测试各种零值情况
  assert_eq(coulomb_force(1.0e-6, 2.0e-6, 0.0, 8.99e9), 0.0)
  assert_eq(electric_field_point_charge(1.0e-6, 0.0, 8.99e9), 0.0)
  assert_eq(electric_force(0.0, 1000.0), 0.0)
  assert_eq(capacitor_energy(1.0e-6, 0.0), 0.0)
  assert_eq(ohm_voltage(0.0, 10.0), 0.0)
  assert_eq(electrical_power(0.0, 2.0), 0.0)
}

///|
test "relationship checks - electromagnetic constants" {
  // 测试电磁常数之间的关系
  // c = 1/√(ε₀μ₀)
  let epsilon_0 = 8.85e-12
  let mu_0 = 1.26e-6
  let c_calculated = speed_of_light_from_constants(epsilon_0, mu_0)
  let c_actual = 3.0e8

  // 计算值应该接近实际值（考虑数值精度）
  assert_eq((c_calculated - c_actual).abs() < 1.0e6, true)
}

///|
test "resonant frequency - LC circuit" {
  // 测试LC电路的谐振频率
  // L=0.001 H, C=1e-6 F
  let l = 0.001
  let c = 1.0e-6

  // 谐振角频率
  let omega_res = resonant_angular_frequency_lc(l, c)

  // 谐振频率
  let f_res = resonant_frequency_lc(l, c)

  // 从角频率计算频率
  let f_from_omega = frequency_from_angular(omega_res)

  // 频率应该相等
  assert_eq((f_res - f_from_omega).abs() < 0.01, true)
}

///|
test "impedance relationship - RLC circuit" {
  // 测试RLC电路的阻抗关系
  // R=10 Ω, X_L=5 Ω, X_C=3 Ω
  let r = 10.0
  let x_l = 5.0
  let x_c = 3.0

  // RLC串联阻抗
  let z_rlc = impedance_rlc_series(r, x_l, x_c)

  // RC串联阻抗
  let z_rc = impedance_rc_series(r, x_c)

  // RL串联阻抗
  let z_rl = impedance_rl_series(r, x_l)

  // RLC阻抗应该等于 sqrt(R² + (X_L - X_C)²)
  // 当 X_L > X_C 时，RLC阻抗应该小于RL阻抗但大于RC阻抗
  // 验证阻抗计算正确性
  let z_rlc_calculated = Double::sqrt(r * r + (x_l - x_c) * (x_l - x_c))
  assert_eq((z_rlc - z_rlc_calculated).abs() < 0.0001, true)

  // 验证阻抗都大于等于电阻
  assert_eq(z_rlc >= r, true)
  assert_eq(z_rc >= r, true)
  assert_eq(z_rl >= r, true)
}

///|
test "phase angle - RLC circuit" {
  // 测试RLC电路的相位角
  // R=10 Ω, X_L=5 Ω, X_C=3 Ω
  let r = 10.0
  let x_l = 5.0
  let x_c = 3.0

  // 相位角
  let phi = phase_angle_rlc(r, x_l, x_c)

  // 功率因数
  let pf = power_factor(phi)

  // 功率因数应该等于 cos(phi)
  let pf_calculated = @math.cos(phi)
  assert_eq((pf - pf_calculated).abs() < 0.0001, true)
}

///|
test "wave relationship - frequency and wavelength" {
  // 测试频率和波长的关系
  // 频率 f=1e6 Hz, 波速 v=3e8 m/s
  let f = 1.0e6
  let v = 3.0e8

  // 从频率计算波长
  let lambda = wavelength_from_frequency(f, v)

  // 从波长计算频率
  let f_calculated = frequency_from_wavelength(lambda, v)

  // 频率应该相等
  assert_eq((f - f_calculated).abs() < 0.01, true)

  // 波数
  let k = wave_number(lambda)

  // 从波数计算波长
  let lambda_from_k = wavelength_from_wave_number(k)

  // 波长应该相等
  assert_eq((lambda - lambda_from_k).abs() < 0.01, true)
}

///|
test "photon energy relationship - frequency and wavelength" {
  // 测试光子能量的频率和波长关系
  // 频率 f=1e15 Hz, 光速 c=3e8 m/s, h=6.626e-34 J·s
  let f = 1.0e15
  let c = 3.0e8
  let h = 6.626e-34

  // 从频率计算能量
  let e_f = photon_energy(f, h)

  // 从频率计算波长
  let lambda = wavelength_from_frequency(f, c)

  // 从波长计算能量
  let e_lambda = photon_energy_wavelength(lambda, c, h)

  // 能量应该相等
  assert_eq((e_f - e_lambda).abs() < 1.0e-22, true)
}

///|
test "magnetic field relationship - wire and loop" {
  // 测试直导线和圆环磁场的关系
  // 电流 i=10 A, 距离 r=0.1 m, mu_0=1.26e-6
  let i = 10.0
  let r = 0.1
  let mu_0 = 1.26e-6

  // 直导线磁场
  let b_wire = magnetic_field_wire(i, r, mu_0)

  // 圆环中心磁场
  let b_loop = magnetic_field_loop_center(i, r, mu_0)

  // 圆环磁场应该大于直导线磁场（在相同距离）
  assert_eq(b_loop > b_wire, true)
}

///|
test "capacitor series vs parallel" {
  // 测试电容器串并联的关系
  // 两个电容：C1=1e-6 F, C2=2e-6 F
  let c1 = 1.0e-6
  let c2 = 2.0e-6
  let capacitances = [c1, c2]

  // 串联等效电容
  let c_series = capacitance_series(capacitances)

  // 并联等效电容
  let c_parallel = capacitance_parallel(capacitances)

  // 并联电容应该大于串联电容
  assert_eq(c_parallel > c_series, true)

  // 串联电容应该小于最小的单个电容
  assert_eq(c_series < c1, true)
  assert_eq(c_series < c2, true)

  // 并联电容应该等于两个电容之和
  assert_eq((c_parallel - (c1 + c2)).abs() < 1.0e-9, true)
}

///|
test "resistor series vs parallel" {
  // 测试电阻串并联的关系
  // 两个电阻：R1=10 Ω, R2=20 Ω
  let r1 = 10.0
  let r2 = 20.0
  let resistances = [r1, r2]

  // 串联等效电阻
  let r_series = resistance_series(resistances)

  // 并联等效电阻
  let r_parallel = resistance_parallel(resistances)

  // 串联电阻应该等于两个电阻之和
  assert_eq((r_series - (r1 + r2)).abs() < 0.0001, true)

  // 并联电阻应该小于最小的单个电阻
  assert_eq(r_parallel < r1, true)
  assert_eq(r_parallel < r2, true)
}

///|
test "inductor series vs parallel" {
  // 测试电感串并联的关系
  // 两个电感：L1=0.001 H, L2=0.002 H
  let l1 = 0.001
  let l2 = 0.002
  let inductances = [l1, l2]

  // 串联等效电感
  let l_series = inductance_series(inductances)

  // 并联等效电感
  let l_parallel = inductance_parallel(inductances)

  // 串联电感应该等于两个电感之和
  assert_eq((l_series - (l1 + l2)).abs() < 1.0e-6, true)

  // 并联电感应该小于最小的单个电感
  assert_eq(l_parallel < l1, true)
  assert_eq(l_parallel < l2, true)
}
