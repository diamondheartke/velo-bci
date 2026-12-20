---
title: "Velo"
github: "https://github.com/diamondheartke/velo-bci"
description: "Velo is a modular AI Project that I'm developing to explore how the seamless power of Artificial Intelligence can interact with the physical world and assist people in performing everyday tasks.\nMy long-term vision for this project is to build an AI system that can operate in different applications from autonomous vehicles and agriculture to education, emotional support and brain-computer interfaces."
created_at: "2026-12-06"
total_time: "10h 30m"
---

# December 6, 2026: I designed the right architectural design for Velo

# Entry 1: Project Kickoff & Architecture Definition

**Date:** 6th of December 2026  
**Status:** Design and Planning Phase  

## What I've Done So Far
Just planned and designed the right architectural design and plan for velo
I've alreay mapped out the hardware requirements and software specification

## Current Focus
Right now I'm focusing on building out the computer vision module while I get everything ready for the hardware and EEG setup.
I'll use OpenCV and a CNN model for this module

## Next Steps
My plans are to:
- refine the Python-based computer vision pipeline.
- later research EEG preprocessing methods (such as band-pass filtering for mu and beta rhythms) and intent classification models.

![](https://fabricate.hackclub-assets.com/6abccb5d4fae19c67450eb6387a479c98e5020329066a4d369ac0001dd609271/image-png/simple_workflow.png)

**Total time spent: 2h**

# December 7, 2026: I've translated my handwritten BOM to BOM.csv

# Entry 2: Hardware Research & Bill of Materials

**Date:** 7th of December 2026  
**Status:** Hardware Planning and Research Phase

## What I've Done So Far
I've started drafting the Bill of Materials (BOM) for Velo and I've also identified the essential electronic components and materials required, mostly for the EEG acquisition system (It's mostly the hardware part).

## How I Did It
I simply googled and asked gemini to identify components, estimate their prices and I later documented additional requirements such as electrodes, amplifiers, ADCs, cables and power regulation.

## What Went Well
I managed to establish an initial component inventory and preliminary budget estimates for the EEG subsystem. With that in place I now have a clearer picture of the hardware requirements and expected costs.

## Next Steps
- I will research suitable components and verify their prices first before relying on them.
- I'll identify a supplier, I'll consider primarily through Jumia.
- I'll update `BOM.md` with component specifications, prices and purchasing links (later).
- Then I'll update `README.md` to reflect the hardware requirements in the BOM section.

![](https://fabricate.hackclub-assets.com/593ec65c12a6b6144940e84445c9d5091e1cf8622e43cda38fafef0897fd998e/image-jpeg/eeg-budget.jpg)
![](https://fabricate.hackclub-assets.com/a1b804c11b0475c464ee4bba336e54fb8370b6d58b30be9dbfd164513e01dce8/image-jpeg/velo-budget.jpg)

**Total time spent: 5h**

# December 20, 2026: Refined Velo's designed and updated the BOM

Today I've reviewed my previous design for the arm and I've opted for a modular design which I find efficient since I can develop each components independently and later combine them with ease.

I also updated the Bill Of Materials to take in account the exact materials I'll need for the project.

For now the arm design in somewhat of a gripper with two fingers.

Still no EEG detection mechanisms purely mechanical and Computer Vision inputs put in place.

Next I'm going to build the CAD - Maybe this will be the hardest part for me since it will be my first time making one.

All I can say so far is that today cleared out all the fog and I've managed to establish a narrow design path for the project.

In short, today was a refinement stage.

![](https://fabricate.hackclub-assets.com/6691ca0d22f12891c0de3919454f842f20c22cd798ab9775a10a6dbf34a344e8/image-png/Screenshot%20%2861%29.png)

**Total time spent: 3h 30m**
