# CoilApp-MATLAB
MATLAB simulation tool to calculate and plot the electromagnetic force between an air-core coil and a permanent magnet.
Project Overview
CoilApp is a MATLAB-based analytical simulation tool developed to model, calculate, and visualize the dynamic electromagnetic force experienced by a cylindrical permanent magnet traveling along the axial axis (z-axis) of an air-core solenoid coil. By evaluating the system through a layered geometric discretization, the application computes the total magnetic field gradient (dBz/dz) and yields precision force profiles. This project serves as a practical engineering framework for understanding electromechanical actuation, magnetic levitation concepts, and solenoid design.

Physics and Analytical Model
The simulation assumes the permanent magnet acts as a rigid magnetic dipole with a calculated magnetic moment (m). The localized axial force (Fz) at any given position z is governed by the interaction between this magnetic moment and the spatial gradient of the coil's magnetic field. The governing equation is:

Fz = m * (dBz / dz)

Key Technical Implementations:

Layer-by-Layer Turn Approximation: Discretizes the coil's cross-section into radial layers and axial turns based on wire diameter, accounting for realistic physical packing.

Vectorized Gradient Computation: Computes the localized field contribution for every individual turn simultaneously using vectorized meshgrids, optimizing execution time and numerical accuracy.

Boundary Analysis: Maps the continuous force profile against the physical boundaries (Inlet and Outlet) of the solenoid.

System Parameters and Inputs
The simulation prompts the user for the following physical parameters:

Coil Parameters: Outer Diameter (OD), Inner Diameter (ID), Height (L) in Millimeters.

Wire Parameters: Wire Diameter (d) in Millimeters.

Electrical Parameters: Excitation Current (DC) in Amperes.

Magnet Parameters: Diameter, Height in Millimeters and Remanence (Br) in Tesla.

How to Run

Clone this repository or download CoilApp.m.

Open the script in MATLAB.

Run the script and input your specific coil and magnet dimensions via the command window.

The application will compute the parameters and automatically generate the Force vs. Position plot.
