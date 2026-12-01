# Velo BCI — Multimodal Prosthetic Arm

**Velo — AI-powered future**

Velo is a modular AI Project that I'm developing to explore how the seamless power of Artificial Intelligence can interact with the physical world and assist people in performing everyday tasks.
My long-term vision for this project is to build an AI system that can operate in different applications from autonomous vehicles and agriculture to education, emotional support and brain-computer interfaces.

The BCI module is the flagship module for this project.

I want to explore how a person could potentially communicate an intended movement or action through Motor Imagery (MI) and have an AI system interpret that intention, get to understand the person's surrounding environment and execute a corresponding action through a robotic prosthetic arm.

This project is my attempt to bring together *Artificial Intelligence, neuroscience, Computer Vision* and *Robotics* into one unified working system.

## Why I am building Velo

From the start I've always been fascinated by Intelligence and the human mind, I've always wondered how one can move a limb and perform actions in a glorified sync. This project grew from that curiosity - *Building an artificial limb capable as a human's*

I still have much to learn about how the brain and muscles work together, particularly how to reproduce aspects of that process in an artificial system.
Picture this: *A person intends to reach for a cup and the nervous system co-ordinates this movement* The person doesn't have to consciously calculate every joint angle when reaching for the cup, it just happens!

I also want to implent a similar separation between intent and execution by exploring artificial systems and the working of the human brain in thought and execution.

Instead of requiring a user to control every movement of the prosthetic arm  directly, I want Velo to recognize  a limited set of intentions and translate them into useful robotic actions.

My goal isn't in any way to build a clinically capable prosthesis immediately. Instead I want to begin with a controlled prototype that demonstrates the feasibility of this approach.

## Project objective

For the first version of Velo BCI, I intend to develop a multimodal system with two primary input sources:
 
 - EEG signals for motor intention recognition.
 - Computer Vision for understanding the surrounding environment.
 
The system will combine these inputs and execute a predefined robotic action

My initial objective was to demostrate a simple interaction such as imagining a movement then have Velo recognize the intention and allowing a robotic gripper to perform a corresponding action.

I don't intent to achieve a smooth, unrestricted arm movement in the first prototype, instead I want to establish a reliable foundation that can later be expanded into a more complex movement control.

## How Velo works

### 1. EEG signal acquisition

For the EEG headset I plan to start with 3 channels to capture brain activity from the scalp.
This arrangement will focus on the sensorimotor region, using suitable positions from the  EEG 10-20 system:
 - C3: This is the left sensorimotor region, it's commonly used for right hand motor imagery. 
 - Cz: The central midline region.
 - C4: This is the right sensorimotor region, it's commonly used for left-hand motor imagery.
 
For the initial prototype, I will focus on right-hand motor imagery using the C3 region. I also intend to record activity from Cz and C4 to compare sensorimotor responses and investigate how additional channels affect classification.

```HTML
<img src="images/regions.jpg" alt="channel-regions"></img>
```

For this project I'll investigate Motor Imagery (MI), particularly changes in sensorimotor rhthyms associated with imagined movement.

**Motor Imagery**:" *In a Brain-Computer Interface (BCI), motor imagery is the mental simulation or imagination of body movement without physically moving muscles or needing external visual or auditory cues. Imagining a movement activates similar sensorimotor brain regions as real movement, creating distinct brain-wave shifts (such as changes in mu and beta rhythms via event-related desynchronization and synchronization) that a BCI decodes into device commands.* " [source] ((https://www.sciencedirect.com/topics/engineering/motor-imagery))

**How it works**: *Signal capture: Sensors—most commonly non-invasive electroencephalography (EEG) electrodes placed over the sensorimotor cortex—record electrical brain activity.* [source] (https://ieeexplore.ieee.org/document/11059654/)

The relevant EEG activity include:
- Mu rhythm, approximately 8–13 Hz.
- Beta rhythm, approximately 13–30 Hz.

I'll investigate this signals as part of the signal processing pipeline. For now the exact electrode positions and acquisition hardware will depend on the EEG system I obtain.

### 2. Neural intent recognition

The EEG signals will pass through a signal processing pipeline before Velo can process it.
With that, I plan to investigate EEG preprocessing techniques, including band-pass filtering, artifact rejection, feature extraction and classification methods suitable for motor imagery.

For the 3-channel EEG I plan to have an intent class like: 
> LEFT, RIGHT, REST

Then I'll expand the classifier as my system becomes more reliable. 
The classifier could then return something like:

```JSON
{
    "intent": "GRASP",
    "confidence": 0.87,
    "timestamp": 1730000000
}
```

Then Velo can interpret the intention in context, for example:

```plaintext
EEG:
    Intent = GRASP

Computer Vision:
    Object = Cup
    Distance = 45 cm
    Orientation = 15 degrees

Velo:
    Target = Cup
    Action = Grasp
```

The overall outcome is that the EEg determines the intended action and Computer Vision determines the relevant object and its spatial properties.

### 3. Computer vision

I intend to develop a Computer Vision module that allows Velo to understand the environment around the robotic arm.

For now, the project will focus on detecting simple objects like a cup and estimating their position relative to the camera.

The Computer Vision pipeline will include:
- Image acquisition
- Object detection
- Distance estimation
- Object position estimation
- Orientation estimation, where supported

The output would look something like:

```JSON
{
    "object": "Cup",
    "distance": "45cm",
    "orientation": "15 degrees"
}
```

**Note**: > *Distance and orientation estimates will depend on camera calibration and the method used for depth or pose estimation.*

I'm developing this part of the project before receiving the physical hardware.

### 4. Velo AI Core

The Velo Ai Core will combine inputs from the EEG classifier and the Computer Vision module.

For example, if the EEG classifier predicts intent to be grasping and the Computer Vision module detects a cup within the arm's reachable workspace, then Velo can select the cup as the target object.

The AI Core will not be responsible for directly controlling every motor instead it will interpret the intention and environmental context, then it'll pass an appropriate action to the motion planning module. The output might be something like:

```JSON
{
    "target": "cup",
    "properties": "CV output",
    "intent": "grasp"
}
```

With this separation I'll be able to test each subsystem independetly.

### 5. Motion planning and control

The motion planning module will convert the selected action into a feasible movement for the robotic arm. The robotic controller will then execute the movement through the appropriate actuators.

I intend as a starter to begin with a motorized gripper or limited robotic arm mechanism.

The initial control system will use a predefined movements and basic feedback rather than attempting unrestricted continuous control.

## System architecture

```HTML
<img src="images/simple_workflow.png" alt="simple-workflow"></img>
```

## Hardware

The hardware for the first prototype will include:

| Component | Purpose |
|---|---|
| ESP32 development board | Embedded control and communication |
| EEG acquisition hardware | Acquire and digitize EEG signals |
| EEG electrodes | Measure scalp electrical activity |
| Servo or geared motors | Drive the gripper or arm |
| Motor driver | Control the actuators |
| Mechanical frame | Support the robotic mechanism |
| Camera | Provide environmental context |
| Power supply | Power the electronics and actuators |

The exact components will be selected after I complete the initial design and bill of materials.

I am currently seeking external funding to obtain the essential hardware required for the prototype.

## Software

My language of choice for this project is Python and suitable libraries for signal processing, Computer Vision and Machine learning.

The software stack for now is:
- Python
    - NumPy 
    - OpenCV
    - PyTorch
    - Firmata
- A light weight Object detection model
- EEG signal processing tools (but I can train a model for this task)
- ESP32 firmware: motor commands, actuator control and safety limits.
- Communication Protocol: serial or another suitable link between Python and the ESP32.

I'll develop the software in stages so that the Computer Vision, intent recognition module and robotic control module can be tested independetly.

## Current progress

Currently Velo is in its design and development-planning phase.

So far I've managed to define the overall architecture and identified the major subsystems required for the prototype.

Right now I'm focusing on developing the Computer Vision module as I prepare the hardware design and funding request.

*I will update this section as the project progresses with implementation details, tests and photographs of the physical prototype*

## Design files

<!-- Link to CAD source, STEP assembly, PCB files,
wiring diagram and printable parts. -->

## Bill of Materials

<!-- Approved BOM with product links and shipping.
Include the total project cost. -->

## Limitations

The current prototype is limited to the limited spatial information available for intent recognition due to the small number of channels.

Also the classifier has limited set of intentions and the CV module is set to operate under controlled conditions.

The robotic arm works only through predefined movements rather than unrestricted continuoues motion.

But this limitations are intentional. First I want to establish a working foundation before increasing the complexity of the system.

## Future work

After completing the first prototype, I intend to investigate:
- More reliable motor-imagery classification
- Additional EEG channels
- Improved sensor fusion
- More accurate object-pose estimation
- Feedback-based robotic control
- Expanded movement commands
- a prosthetic arm with additional degrees of freedom

The long-term objective is to develop Velo into a modular AI system capable of interpreting human intentions and translating them into useful actions across different environments.

## AI disclosure

>I used ChatGPT to help me understand motor imagery, explore the system architecture and review technical ideas. I am responsible for the project design, implementation, testing and final documentation.


**Velo — AI-powered future**