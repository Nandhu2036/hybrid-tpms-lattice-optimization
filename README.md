# Hybrid TPMS Lower Control Arm Topology Optimization

This repository focuses on light-weighting automotive lower control arms through Triply Periodic Minimal Surface (TPMS) lattice architectures. The project includes computational geometry scripts, boundary CAD assemblies, and finite element validation data.

## Theoretical Foundations

- **TPMS Lattice Geometry**: Diamond and Gyroid trigonometric cell definitions parameterized to generate smooth, continuous, non-joint internal topologies.
- **Discretization Math**: A MATLAB voxelization framework discretized boundary geometries into three-dimensional logical voxel arrays, projecting TPMS structures into the bounding box.
- **FEA Boundary Conditions**: Structural loading models simulating high wind shears and tensile forces on control arm knuckle connectors inside COMSOL Multiphysics.

## Repository Structure

`
hybrid-tpms-lattice-optimization/
â”œâ”€â”€ cad/
â”‚   â””â”€â”€ Control_arm.stp            # STEP model defining control arm boundary limits
â”œâ”€â”€ docs/
â”‚   â”œâ”€â”€ voxel_plot.png             # Discretization stress heatmap export
â”‚   â””â”€â”€ DesignandparametrizationofTPMSlattice.pdf # Academic evaluation report
â””â”€â”€ matlab/
    â”œâ”€â”€ test_voxelize.m            # Computational voxel projection script
    â””â”€â”€ voxel_test.mat             # Saved structural stress variable matrix
`

## How to Run

1. **Voxelization Simulation**: Open MATLAB, navigate to matlab/, and execute 	est_voxelize.m to generate the voxel grid representation.
2. **CAD Import**: Load cad/Control_arm.stp in any CAD modeling software (SolidWorks, NX, or Fusion 360) to inspect the boundary limits.
