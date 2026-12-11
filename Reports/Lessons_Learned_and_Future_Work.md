# Lessons Learned and Future Work

This document outlines the lessons learned over the course of the project and the future work that will be the result of this work for each of the subsystems:

- Cable
- IC Power
- Clock Generation and Jitter Measurement
- Bias Tee
- Communications

## Lessons Learned

This section consists of the lessons learned by each of the subsystems over teh course of the project.

### Cable

Throughout the Capstone project, the major thing that stood out was that it can be easy to overengineer aspects of a project. While the cable did have a measurable impact, and it did need to be designed and considered, it was often overthought in the conversation and that resulted in some decision paralysis while parts were being selected. In future projects, it would be better to find a "good enough" solution and keep rolling rather than delve through all of the options available to find the best one. Also, another lesson is the importance of communication. There were many times that an issue regarding the cable would take up a whole week, just to be resolved within 10 minutes of the weekly meeting.

### Clock and Jitter Measurement

The IC's that were selected for the signal conditioning path were not easily hand soldered, and should have been preassembled with a proper amount of time to troubleshoot.

### IC Power

The power distribution network for the whole system could have been designed better with two buck converters to step down the larger voltage drops. This would have prevented the LDOs from heating up as they would not have had to dissipate as much power as they did. Additionally, better thermal management would have been good for hand assembly as it was difficult to solder with direct connections between planes and the board. Additionally, further layout considerations would have been taken into account to further reduce noise by adding more decoupling capacitors and putting the buck converter further away from the load connection to avoid putting noise onto that rail. Additionally, it would be beneficial to not include obsolete parts in the design. This was an issue when sourcing the LDOs.

### Bias Tee

The simple function of the physical Bias Tee system worked however the power output did not fit within the ripple voltage specification due to a low frequency signal of unknown origin. Having the bias tee network only integrated in the PCBs made it difficult to determine where that signal was coming from since it was connected to all of the other chips on the board that have connections to the power. It would have been useful to have a separated build specifically for the bias tee to test its isolated performance.

### Communications

Much of communications is done in networking layers. When presented with a networking problem, it should firstly be focused on using a software lens. In addition to this, simplicity does not always mean ease of use. Often, integration with other microcontrollers would allow for more advanced embedded system properties such as memory mapped input/output.  

## Future Work

This section details the future work that is to be done on this project if it is to be continued. The project served as a proof of concept that did not fully operate as intended and had several issues that would need to be resolved if it were to be developed further. The specifications of this work are detailed below.

### Cable

In the future, there is not much else to add regarding the cable itself. The only things that could have been changed is to test all more lengths of cable so that the transmission is predictable to all parts of the PET scanner. Another thing that might be looked into is the possibility of using a cheaper, thinner cable. The cable performed exceptionally, but there was almost no adverse thermal effects and it could have possibly been made cheaper.

### Clock and Jitter Measurement

The STM32 utilized in the project requires a specific set of pins to be used for configuration, where the Si5345b register files can be loaded onto it. This made the currently implemented pin header for programming not usable as designed, but moving the header's connections to the I2C channel connecting the MCU to the Si5345b bypasses this issue, as the I2C protocol already checks for slave device ID's when programming.

### IC Power

In the future, it would be recommended to redo the power distribution network to step down the voltages in a way that did not cause issues with thermal management. There was also observed to be a decent amount of noise coming from the buck converter, so while the recommended layout was followed from the datasheet, it would be better to consider the layout and avoid putting it next to sensitive circuitry. Also, the MAX679x family LDO was selected because of its wide input range, but it would be recommended next time to use LDOs that had a smaller range closer to the lower voltage values as this was all that ended up being needed. 

### Bias Tee

 We found voltage spikes on the communications I/Os when turning the system on and that we believe was due to the bias tee inductors. A way to dissipate that voltage, such as fly back diodes across the inductors, could help prevent this. Also with more time, more efficient inductors and capacitors could be sourced. The parts chosen were rated for at least double what was required which lead to more loss than what was necessary, and parts that were inconveniently sized.

### Communications

In the future, I would like to look into transceivers that are not power line modems. Given the filtering due to the Bias Tee, this should integrate into the system a lot better with higher bitrates. This would involve more advanced RF engineering to manage high frequency signals, but could provide possible Gigabit speeds.