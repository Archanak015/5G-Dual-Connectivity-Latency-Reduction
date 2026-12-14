# Simulink Model (`5G_DC_Model.slx`)

Because Simulink `.slx` archives are binary/XML packages created by MathWorks Simulink, this directory provides `build_5G_DC_Model.m` to programmatically construct and save `5G_DC_Model.slx` in any MATLAB/Simulink installation (R2022b–R2025b).

## Generate & Run in MATLAB

```matlab
cd Simulink
build_5G_DC_Model
sim('5G_DC_Model')
```

## Included Simulink Blocks

- `UE_Packet_Generator` (100 ms periodic packet trigger)
- `Master_Node_Delay_Block` & `Secondary_Node_Delay_Block`
- `CQI_Monitor_Signal` & `CQI_Threshold`
- `CQI_Decision_Block` (evaluates `CQI < Threshold`)
- `Packet_Duplication` & `Duplication_Switch`
- `Path_Merge` & `Earliest_Packet_Selection` (`min` arrival selector)
- `Latency_Scope`, `Performance_Display`, and `Performance_Measurement` (`To Workspace`)
