# Detailed Design

This is the detailed design for the Bias Tee subsystem.

## Function of the Subsystem

The Bias Tee is the center and primary focus of the overall design. The Bias Tee is a combined approach to delivering the power, clock, and back channel communications. The Bias Tee subsystem is split into two sides, both being separate bias tees. One side couples the RF signals of the clock and communications with the DC signal of the power onto one cable to then be decoupled cleanly back into the three original signals by the other bias tee, and they are both capable of performing this coupling or decoupling allowing for two way usage of the communications.

As a result of the Bias Tee combining the power, clock, and communications onto the cable then delivering them, this subsystem directly interacts with and relies on the four other subsystems of the same names. The signals delivered from the Bias Tee must be usable by each subsystem to for each one to succeed.

## Specifications and Constraints

### Customer Specifications:

As specified by Siemens Healthineers, the Bias Tee shall receive and operate with a line voltage of 48V DC. With that 48 V DC, the Bias Tee shall be capable of supporting and supplying 100 watts of power requiring parts to sustain a current of 2A. The Bias Tee shall produce the power signal with a ripple voltage of less than 30mV using proper filter to minimize drops and rises after decoupling. The Bias Tee shall receive and produce a clock signal at 2.5 MHz after coupling and decoupling. The Bias Tee shall have a two function to allow for back channel communications to be able to communicate with and trouble shoot the external system.[1]

- Shall operate with a line voltage of 48V DC
- Shall supply up to 100 watts of power
- Shall produce a ripple voltage of less than 30mV
- Shall produce a clock signal at 2.5 MHz
- Shall allow for two way back channel communications

### Component Constraints

The Bias Tee shall prevent AC leakage onto the DC power source and between the two RF signals to any perceivable degree by considering how the low-pass and high-pass filters can be adjusted to cutoff different frequencies from undesired paths. The Bias Tee shall account for parasitic inductance in capacitors and parasitic capacitance in inductors in the filtering along with series resistances to keep signals clean before being delivered to other subsystems.[2] The Bias Tee shall use resistors to account for the characteristic impedance preventing reflections in cabling.

- Shall prevent AC leakage. Here, the comms signal has almost completely leaked  into the clock signal causing it to adopt the 200kHz frequency only sustaining the 2.5MHz frequency partially in the jaggedness of the wave.

<img width="900" height="200" alt="image" src="https://raw.githubusercontent.com/TnTech-ECE/S26_Team3_Siemens-Combined-Power-Signal/refs/heads/Bias_Tee/Documentation/Bias_Tee_Images/Leakage%20example.png"/>

### Standards

Shall work to abide by the IEC 60601 standards since the outputs of this system regulate a piece of medical equipment, a PET scanner. This will be achieved by focusing on making sure the Bias Tee subsystem limits current and AC leakage, keeps consistent smooth operation, and limits electromagnetic interference of other parts of the system and of other medical equipment. Although, within the scope of this design, as stated by Siemens Healthineers, the design does not need to have in depth approaches to following these constraints outside of what is needed to fit within the specifications of the project.

## Overview of Proposed Solution

### Description

The Bias Tee subsystem will use a combination of low-pass and high-pass filters to couple and decouple the three provided signals. The main requirement of this subsystem is to successfully combine and separate the power, clock, and back channel communications outputting each signal within the given specifications. For the power signal, the components used will need to be able to handle the 48V DC therefore capacitors, inductors, and resistors with voltage ratings of 100V should be used to safely cover the range. To pass this DC signal, a strict low-pass filter with a higher value inductor will be used to prevent any high frequency RF signals from leaking through. The power signal also has the requirement of having less than 30mV of ripple voltage. Along with the low-pass filter, a decoupling capacitors will be used connected between the output power and ground to reduce the ripple below the 30 mV cutoff.[3]

To combine to the DC power signal, a capacitor will be used to high-pass filter the two RF signals, preventing the DC signal from influencing them. However, before combining with the DC signal, the clock and communications signals must first be combined through their own low-pass and high-pass filters. A 3rd order Butterworth filter will be used which involves two capacitors in series and a shunt inductor for high-pass and two inductors in series with a shunt capacitor for low-pass.[4] The low-pass filter will pass the lower frequency 5V 200kHz communications signal, and the high-pass filter will pass the higher frequency 100mV 2.5MHz clock signal. Due to the large difference in amplitude, a band-stop filter, inductor and capacitor in series, will be connected between the clock signal and ground external from the other filters to completely block the communications signal from leaking into the clock as shown earlier.[5]

The entirety of the filtering will be mirrored from one bias tee to the other allowing for clean two way travel of communication signals. Also, all inductors and capacitors will have their parasitic elements incorporated in any simulations. The use of precise filtering will also help limit EMI.

### Filter & Bias Tee Calculations

**Characteristic Impedance ($Z_0$):** $120\,\Omega$  
**Comms Frequency ($f$):** $200\text{ kHz}$  
**Cutoff Frequency ($f_c$):** $500\text{ kHz}$

---

#### 1. Third Order Butterworth Filter Formulas ($Z_0 = 120\,\Omega$, $f_c = 500\text{ kHz}$)

| Filter Type | Inductance ($L$) Formula & Value | Capacitance ($C$) Formula & Value |
| :--- | :--- | :--- |
| **Low-Pass** | $L = \dfrac{Z_0}{2\pi f_c} = \dfrac{120}{2\pi(500\text{ kHz})} \approx \mathbf{38\,\mu\text{H}}$ ($38.20\,\mu\text{H}$) | $C = \dfrac{2}{2\pi f_c Z_0} = \dfrac{2}{2\pi(500\text{ kHz})(120)} \approx \mathbf{5.31\text{ nF}}$ ($5.305\text{ nF}$) |
| **High-Pass** | $L = \dfrac{Z_0}{2 \cdot 2\pi f_c} = \dfrac{120}{4\pi(500\text{ kHz})} \approx \mathbf{19\,\mu\text{H}}$ ($19.10\,\mu\text{H}$) | $C = \dfrac{1}{2\pi f_c Z_0} = \dfrac{1}{2\pi(500\text{ kHz})(120)} \approx \mathbf{2.65\text{ nF}}$ ($2.653\text{ nF}$) |

---

#### 2. Bias Tee Sizing

**Minimum Frequency ($f_{\min}$):** $200\text{ kHz}$ ($Z_0 = 120\,\Omega$)

* **DC-blocking capacitor ($C$):**
  $$C > \frac{1}{2\pi f_{\min} Z_0 \times 0.01} = \frac{1}{2\pi(200\text{ kHz})(120)(0.01)} \approx 663\text{ nF} \quad (\text{selected: } \mathbf{680\text{ nF}})$$
* **RF-choke inductor ($L$):**
  $$L > \frac{10 Z_0}{2\pi f_{\min}} = \frac{10(120)}{2\pi(200\text{ kHz})} \approx 955\,\mu\text{H} \quad (\text{selected: } \mathbf{1\text{ mH}})$$

---

#### 3. Band-Stop Filter (LC Resonance Form)

$$f_0 = \frac{1}{2\pi\sqrt{LC}}$$

* **Example with $f_0 = 200\text{ kHz}$ and $L = 100\mu\text{H}$:**
  $$\sqrt{LC} = \frac{1}{2\pi f_0} = \frac{1}{2\pi(200 \times 10^3)} = \frac{1}{4 \times 10^5 \pi}$$
  $$L = \frac{1}{(2\pi f_0)^2 C} = \frac{1}{(4 \times 10^5 \pi)^2 \cdot 100\text{ nF}} \approx 6.33\,\text{ nF}$$
* **General solving relations:**
  $$L = \frac{1}{(2\pi f_0)^2 C}, \qquad C = \frac{1}{(2\pi f_0)^2 L}$$
## Interface with Other Subsystems 

The Bias Tee subsystem directly interfaces with the Clock Generation & Jitter Measurement subsystem, the Cable subsystem, and the Communications subsystem and indirectly interfaces with the IC Power subsystem.

### Clock Generation & Jitter Measurement

The Bias Tee subsystem interfaces with the Clock Generation & Jitter Measurement by delivering the decoupled, filtered RF clock signal to be conditioned for the jitter cleaning clock synthesizer. The clock signal must have a 2.5MHz signal that is as perceivably smooth when delivered to this subsystem.

### Cable

The Bias Tee subsystem interfaces with the Cable subsystem by delivering and receiving the combined signal. The first bias tee combines the three signals then feeds this combined signal to the cable. The cable then delivers the combined signal to the other bias tee to separate back out.

### Communications

The Bias Tee subsystem interfaces with the Communications subsystem by receiving and delivering the the RF 200kHz communications signal. Both bias tees will be able to receive to combine and separate to deliver the communications signal to allow two way signal travel.

### IC Power

The Bias Tee will output the DC power which will go directly to the output of the system. However, the IC Power subsystem will indirectly interface with the Bias Tee subsystem by pulling power from this output power signal and converting it for the chips.

## Buildable Schematic 

Below is the schematic for the Bias Tee subsystem made of the two bias tees connected by a wire for testing purposes. The schematic has a DC voltage source for power, and two AC sine wave sources for the clock and power, all three for testing purposes. All components are capacitors, inductors, or resistors that have been rated to handle twice the voltages and current according to the testing.

<img width="770" height="478" alt="image" src="https://raw.githubusercontent.com/TnTech-ECE/S26_Team3_Siemens-Combined-Power-Signal/refs/heads/Bias_Tee/Documentation/Bias_Tee_Images/Bias%20Tee%20Final%20Design.png"/>

## 3-D Model

Does not apply

## Printed Circuit Board Layout

Individual PCBs for each subsystem cannot be created for this design because the board used will include every subsystem which will require the team to bring the completed design of every subsystem together. Therefore, the PCBs will be shown in a different section of the detailed design.

## Flow Chart

Does not apply

## BOM

This is the Bias Tee section of the BOM with designators from the PCBs.
| Designator 1 | Designator 2 | Qty | Manufacturer | MPN | Supplier | Supplier PN | Description | Rating | Unit Price | Ext. Price | Link |
| :--- | :--- | :---: | :--- | :--- | :--- | :--- | :--- | :--- | :---: | :---: | :--- |
| C23 | C16 | 10 | KEMET | C1206C684K1RACTU | Digikey | 399-15137-1-ND | 0.68 µF Capacitor | 100 V rated | $0.31 | $3.10 | https://www.digikey.com/e Link |
| C19 | C20 | 10 | KYOCERA AVX | 06035A300JAT2A | DigiKey | 478-7917-1-ND | 30 pF Capacitor | 50 V rated | $0.05 | $0.51 | https://www.digikey.com/e Link |
| C20, C22 | C14, C15 | 10 | PANASONIC | CC0402KRX7R9BB272 | Digikey | 311-1033-1-ND | 2700 pF Capacitor | 50 V rated | $0.04 | $0.36 | https://www.digikey.com/e Link |
| C17 | C18 | 10 | Murata Electronics | GRM1885C1H302JA01D | Digikey | 490-6384-1-ND | 3000 pF Capacitor | 50 V rated | $0.06 | $0.58 | https://www.digikey.com/e Link |
| C18 | C19 | 10 | Murata Electronics | GRM155R71H332KA01D | Digikey | 490-3248-1-ND | 3300 pF Capacitor | 50 V rated | $0.02 | $0.20 | https://www.digikey.com/e Link |
| C21 | C17 | 10 | Murata Electronics | GRM1885C1H512JA01D | Digikey | 490-GRM1885C1H512JA01DCT-ND | 5100 pF Capacitor | 50 V rated | $0.07 | $0.71 | https://www.digikey.com/e Link |
| C16, C46, C47, C48, C50, C51 | C12, C13, C21, C22, C24, C25 | 15 | TDK | C2012X7S2A105K125AB | Digikey | 445-5205-1-ND | 1 uF Capacitor | 100 V rated | $0.27 | $4.04 | https://www.digikey.com/e Link |
| L6 | L6 | 10 | Bourns Inc. | 2300LL-102-H-RC | Digikey | 2300LL-102-H-RC-ND | 1 mH Inductor | 3.5 A | $3.88 | $38.84 | https://www.digikey.com/e Link |
| L5 | L5 | 10 | TDK | NLV32T-180J-EF | Digikey | 445-16560-1-ND | 18 uH Inductor | 120 mA rated | $0.16 | $1.58 | https://www.digikey.com/e Link |
| L2, L4 | L2, L3 | 10 | TDK | NLV25T-390J-EF | Digikey | 445-16478-1-ND | 39 uH Inductor | 90 mA rated | $0.15 | $1.49 | https://www.digikey.com/e Link |
| L3 | L4 | 10 | Bourns Inc. | SRR7045-101M | Digikey | 118-SRR7045-101MCT-ND | 0.1 mH Inductor | 1 A rated | $0.56 | $5.57 | https://www.digikey.com/e Link |
| R17, R18 | R12, R13 | 10 | Yageo Group | RC0402JR-0750RL | Digikey | 13-RC0402JR-0750RLCT-ND | 50 Ohm Resistor | | $0.02 | $0.20 | https://www.digikey.com/e Link |
| **Total** | | **125** | | | | | | | | **$57.18** | |

## Analysis

The Bias Tee subsystem in simulations successfully and efficiently couples and decouples the three signals. The use of high-pass and low-pass filters produce clean signals with minimal leakage. The graphs below show the sinusoidal waveforms of the inputs and outputs for each signal with the exception of the 48V DC input which is a constant flat line.

The input and output of the clock are shown below. The third order Butterworth high-pass filter and the band-stop filter is preventing the 200kHz comms signal from leaking and overtaking the 2.5MHz clock signal. As a reult, after a smill ripple, the clock signal is even throughout.
<img width="900" height="200" alt="image" src="https://raw.githubusercontent.com/TnTech-ECE/S26_Team3_Siemens-Combined-Power-Signal/refs/heads/Bias_Tee/Documentation/Bias_Tee_Images/Bias%20Tee%20Clock%20In.png"/>



<img width="900" height="200" alt="image" src="https://raw.githubusercontent.com/TnTech-ECE/S26_Team3_Siemens-Combined-Power-Signal/refs/heads/Bias_Tee/Documentation/Bias_Tee_Images/Bias%20Tee%20Clock%20Out.png"/>

The output of the power is shown below. The low-pass filter keeps any significant AC leakage from affecting the DC power. The use of the 1uF capacitor between the power and ground reduced the ripple voltage to well below the 30mV requirement, to approximately 10 V. This keeps the output voltage at a steady value making it a reliable power source.

<img width="900" height="200" alt="image" src="https://raw.githubusercontent.com/TnTech-ECE/S26_Team3_Siemens-Combined-Power-Signal/refs/heads/Bias_Tee/Documentation/Bias_Tee_Images/Bias%20Tee%20Power%20Out.png"/>

The input and output of the communications signal is shown below have only a slight phase shift and voltage drop. The Butterworth low-pass into a high-pass filters the signal perfectly into a smooth 200kHz signal.

<img width="900" height="200" alt="image" src="https://raw.githubusercontent.com/TnTech-ECE/S26_Team3_Siemens-Combined-Power-Signal/refs/heads/Bias_Tee/Documentation/Bias_Tee_Images/Bias%20Tee%20Comms.png"/>

## References

[1] J. Kolb, "Combined Power and Signal Delivery: A 48-V Clock and Communication Link," unpublished, Siemens Healthineers, Dec. 2025.

[2] FesZ Electronics, “Bias Tee Basics (1/2),” YouTube, Jun. 07, 2025. https://www.youtube.com/watch?v=2nusy07ljPk&list=PLT84nve2j1g_s3Lu1JEki9eVB9_nb9qNf&index=2 (accessed Mar. 30, 2026).

[3] A. Grob, "Setting Standards: The IEC 60601 Series: Quick-Use Guide," Biomedical Instrumentation & Technology, vol. 54, (3), pp. 220-222, 2020. Available: https://ezproxy.tntech.edu/login?url=https://www.proquest.com/scholarly-journals/i-setting-standards-iec-60601-series-quick-use/docview/2414388374/se-2. DOI: https://doi.org/10.2345/0899-8205-54.3.220.

[4]“EE133 -Winter 2002 Cookbook Filter Guide Welcome to the Cookbook Filter Guide!” Available: https://web.stanford.edu/class/ee133/handouts/labs/EE133filterCookbook.pdf
‌
[5]“Electric Circuits II Frequency Selective Circuits (Filters) Bandstop Filters Lecture #39.” Available: https://faculty.kfupm.edu.sa/ee/malek/EE205/pdfslides-205/Lecture%2031_ee205.pdf
‌