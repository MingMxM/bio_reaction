[Mesh]
  [mesh]
    type = GeneratedMeshGenerator
    dim = 2
    nx = 200
    ny = 20
    xmin = 0
    xmax = 100
    ymin = 0
    ymax = 5
  []  
[]

[GlobalParams]
  PorousFlowDictator = dictator
  gravity = '0 0 0'
[]

[Variables]
  [pg]
    initial_condition = 1.0E7
  []
  [sw]
    initial_condition = 0.1
  []
  [yCO2]
    initial_condition = 0.0
  []
  [yH2]
    initial_condition = 0.0
  []
[]

[Kernels]
  [mass_H2O]
    type = PorousFlowMassTimeDerivative
    variable = sw
    fluid_component = 0
  []
  [adv_H2O]
    type = PorousFlowAdvectiveFlux
    variable = sw
    fluid_component = 0
  []
  [disp_H2O]
    type = PorousFlowDispersiveFlux
    variable = sw
    fluid_component = 0
    disp_long = 0
    disp_trans = 0
  []

  [mass_CO2]
    type = PorousFlowMassTimeDerivative
    variable = yCO2
    fluid_component = 1
  []
  [adv_CO2]
    type = PorousFlowAdvectiveFlux
    variable = yCO2
    fluid_component = 1
  []
  [disp_CO2]
    type = PorousFlowDispersiveFlux
    variable = yCO2
    fluid_component = 1
    disp_long = 0
    disp_trans = 0
  []

  [mass_H2]
    type = PorousFlowMassTimeDerivative
    variable = yH2
    fluid_component = 2
  []
  [adv_H2]
    type = PorousFlowAdvectiveFlux
    variable = yH2
    fluid_component = 2
  []
  [disp_H2]
    type = PorousFlowDispersiveFlux
    variable = yH2
    fluid_component = 2
    disp_long = 0
    disp_trans = 0
  []
    
  [mass_CH4]
    type = PorousFlowMassTimeDerivative
    variable = pg
    fluid_component = 3
  []
  [adv_CH4]
    type = PorousFlowAdvectiveFlux
    variable = pg
    fluid_component = 3
  []
  [disp_CH4]
    type = PorousFlowDispersiveFlux
    variable = pg
    fluid_component = 3
    disp_long = 0
    disp_trans = 0
  []
[]

[AuxVariables]
  [yCH4]
    family = MONOMIAL
    order = CONSTANT
  []
[]

[AuxKernels]
  [yCH4_aux]
    type = ParsedAux
    variable = yCH4
    coupled_variables = 'yCO2 yH2'
    expression = '1 - yCO2 - yH2'
    execute_on = 'INITIAL TIMESTEP_END'
  []
[]

[UserObjects]
  [dictator]
    type = PorousFlowDictator
    porous_flow_vars = 'pg sw yCO2 yH2'
    number_fluid_phases = 2
    number_fluid_components = 4
  []
[]

[FluidProperties]
  [water]
    type = Water97FluidProperties
  []
  [watertab]
    type = TabulatedBicubicFluidProperties
    fp = water
    save_file = false
    pressure_min = 1E6
    pressure_max = 3E7
    temperature_min = 300
    temperature_max = 350
    num_p = 100
    num_T = 50
  []

  [CH4]
    type = MethaneFluidProperties
  []
  [CH4tab]
    type = TabulatedBicubicFluidProperties
    fp = CH4
    pressure_min = 1E6
    pressure_max = 3E7
    temperature_min = 300
    temperature_max = 350
    num_p = 100
    num_T = 50
  []
  [CO2]
    type = CO2FluidProperties
  []
  [CO2tab]
    type = TabulatedBicubicFluidProperties
    fp = CO2
    pressure_min = 1E6
    pressure_max = 3E7
    temperature_min = 300
    temperature_max = 350
    num_p = 100
    num_T = 50
  []
  [H2]
    type = HydrogenFluidProperties
  []
  [H2tab]
    type = TabulatedBicubicFluidProperties
    fp = H2
    pressure_min = 1E6
    pressure_max = 3E7
    temperature_min = 300
    temperature_max = 350
    num_p = 100
    num_T = 50
  []

  [GasMixture]
    type = IdealRealGasMixtureFluidProperties
    fp_primary = 'CH4tab'
    fp_secondary = 'CO2tab H2tab'
  []
[]

[Materials]
  [temperature]
    type = PorousFlowTemperature
    temperature = 325.15
  []
  [porosity]
    type = PorousFlowPorosityConst
    porosity = 0.1
  []
  [permeability]
    type = PorousFlowPermeabilityConst
    permeability = '1e-15 0     0
                    0     1e-15 0
                    0     0     1e-15'
  []

#   Two-phase state: gas pressure + water saturation
  [phase_state]
    type = PorousFlow2PhasePS
    phase0_porepressure = pg
    phase1_saturation = sw
    capillary_pressure = 0
  []

#   Water phase properties
  [water_props]
    type = PorousFlowSingleComponentFluid
    phase = 0
    fp = watertab
  []

#   Gas phase properties
  [gas_props]
    type = PorousFlowSingleComponentFluid
    phase = 1
    fp = GasMixture
  []

  [kr_water]
    type = PorousFlowRelativePermeabilityCorey
    phase = 0
    n = 2
    s_res = 0.1
    sum_s_res = 0.15
  []
  [kr_gas]
    type = PorousFlowRelativePermeabilityCorey
    phase = 1
    n = 2
    s_res = 0.05
    sum_s_res = 0.15
  []
  [diffusivity]
    type = PorousFlowDiffusivityConst
    diffusion_coeff = '0 1e-8 1e-8 1e-8 0 1e-8 1e-8 1e-8'
    tortuosity = '1.0 1.0'
  []
[]

[Preconditioning]
  [typically_efficient]
    type = SMP
    full = true
    petsc_options_iname = '-pc_type -pc_hypre_type'
    petsc_options_value = ' hypre    boomeramg'
  []
[]

[Executioner]
  type = Transient
  solve_type = NEWTON
  dt = 1e-4
  end_time = 1
[]
