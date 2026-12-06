# Velo V1 — Mechanical Design Brief

**Revision:** 0.1 (concept model)  
**Purpose:** Funding-stage mechanical concept for a tabletop, limited-motion BCI demonstrator.  
**Status:** Preliminary geometry; not approved for fabrication or human use.

## 1. Design intent

The Velo README describes a controlled prototype in which EEG-based motor-intention recognition and computer vision select a target, then a robotic gripper performs a predefined action. The initial mechanical design therefore prioritizes a simple, observable reach-and-grasp demonstration over human-like dexterity.

## 2. Selected configuration

- Fixed tabletop base.
- Upright support tower.
- Two-link arm: shoulder pitch and elbow pitch.
- Fixed wrist orientation for V1.
- Two-finger parallel gripper with compliant replaceable pads.
- ESP32-based actuator command interface, with independent actuator power and emergency stop.

This is a 3-DOF mechanism: shoulder, elbow and gripper opening. It is not a clinical prosthesis and is not intended to be attached to a person.

## 3. Preliminary envelope and dimensions

| Feature | Preliminary dimension |
|---|---:|
| Base plate | 180 x 160 x 8 mm |
| Upright tower | 112 mm high; 55 x 48 mm envelope |
| Shoulder pivot height | 120 mm above base bottom |
| Upper arm pivot-centre length | 180 mm |
| Forearm pivot-centre length | 160 mm |
| Gripper palm | 42 x 70 x 18 mm |
| Finger length | 85 mm |
| Finger section | 14 x 18 mm |
| Nominal maximum jaw opening | 75 mm |
| Initial payload target | 100 g (design target only; must be validated) |

The current OpenSCAD assembly is a layout model. Its link sections, joint housings, gripper linkage, fasteners, bearing seats, cable routing and actuator mounts are simplified placeholders.

## 4. Gripper concept

The selected end-effector is a parallel-jaw gripper. Two opposing fingers move symmetrically to accommodate a small box or cup. Use replaceable compliant pads (TPU or rubber) to improve friction and reduce local contact pressure.

A guided jaw mechanism is preferred to prevent finger rotation. The current assembly shows the finger envelope but does not yet contain a fully engineered rack-and-pinion, lead-screw or four-bar synchronization mechanism. That mechanism must be selected and detailed before manufacturing.

## 5. Materials and manufacturing approach

- Base: aluminium plate preferred for stiffness; plywood/acrylic may be used for a low-load proof-of-concept if securely fastened.
- Links and covers: aluminium flat/bar or PETG/nylon prints with metal inserts. Avoid relying on thin printed plastic around highly loaded pivots.
- Shafts and fasteners: steel.
- Gripping pads: TPU or rubber.
- Brackets: aluminium or PETG with reinforced inserts, subject to load validation.

The mixed-material approach allows Hacklab-provided stock and fabrication services to reduce purchased material cost. Confirm actual available processes and stock before freezing dimensions.

## 6. Actuator sizing — required before procurement

Do not select servos by advertised stall torque alone. For each joint, estimate worst-case static torque from the mass and centre-of-gravity of every downstream component, plus payload:

`joint torque = sum(mass × 9.81 × perpendicular moment arm)`

Then apply an engineering margin (initially 2–3x for a slow tabletop prototype), account for dynamic acceleration, friction, supply voltage and thermal limits, and verify the actuator's usable torque at the intended speed. The shoulder carries the entire arm and payload; it will usually be the most demanding joint.

The 100 g payload is a target for testing, not a guaranteed capability. A cup containing liquid may be substantially heavier and introduces spill risk. Begin with empty lightweight containers and a small box.

## 7. Safety and control requirements

- Independent, accessible emergency stop that removes actuator power.
- Mechanical travel stops on shoulder and elbow.
- Software travel limits and conservative speed/acceleration limits.
- Current-limited, correctly rated actuator supply; never power servos from the ESP32 regulator pin.
- Separate logic and actuator power distribution with a common signal reference where required by the driver.
- Guard pinch points during bench testing; keep hands clear during powered operation.
- Bench-test with no human contact. This concept is not a medical device or wearable prosthesis.

## 8. Validation plan

1. Verify dimensions and assembly clearances in CAD.
2. Calculate joint torques using measured component masses and centres of gravity.
3. Verify fastener, shaft, bearing and printed-part strength.
4. Test each joint separately with no payload and mechanical stops fitted.
5. Test gripper opening/closing without an object.
6. Test empty cup and lightweight box; record grasp success, slip and repeatability.
7. Increase payload gradually only after the structure and actuators pass inspection.

## 9. CAD files

- `CAD/velo_v1_assembly.scad` — editable parametric OpenSCAD concept assembly.
- `CAD/velo_v1_assembly.stl` — tessellated preview export.
- `preview/velo_v1_render.png` — rendered concept image.

The STL is for visualization and fit/layout review only. The model is not yet a manufacturing drawing package or validated STEP assembly.

## 10. BOM status

`BOM/velo_v1_BOM.csv` lists the preliminary items, quantities and specifications. Costs and suppliers are intentionally left blank pending local quotations and Hacklab stock confirmation. Do not submit estimated prices as confirmed costs.
