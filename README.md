<!-- Please do not change this logo with link -->

<a target="_blank" href="https://www.microchip.com/" id="top-of-page">
   <picture>
      <source media="(prefers-color-scheme: light)" srcset="images/mchp_logo_light.png" width="350">
      <source media="(prefers-color-scheme: dark)" srcset="images/mchp_logo_dark.png" width="350">
      <img alt="Microchip Technologies Inc." src="https://www.microchip.com/content/experience-fragments/mchp/en_us/site/header/master/_jcr_content/root/responsivegrid/header/logo.coreimg.100.300.png/1605828081463/microchip.png">
   </picture>
</a>

# Low power touch using AVR32LA32 Microcontroller with QT7 Xpro

 ## Overview

This example showcases a low-power touch application using the AVR32LA32 Curiosity Nano board in combination with the QT7 Xplained Pro extension board. The project uses the three sensors available as a slider in the QT7. These sensors are grouped together as a lump sensor and configured as a low-power sensor. This allows the entire surface to function as a wake‑up sensor.

 ## Related Documentation

 - [AVR32LA32 Data Sheet](https://ww1.microchip.com/downloads/aemDocuments/documents/MCU08/ProductDocuments/DataSheets/AVR32LA14-20-28-32-DataSheet-DS40002684.pdf)
 - [QT7 Explained Pro Hardware User Guide](https://ww1.microchip.com/downloads/aemDocuments/documents/OTH/ProductDocuments/UserGuides/QT7XplainedProUserGuide50002725A.pdf)
 - [Touch Sensing Online Documentation](https://onlinedocs.microchip.com/oxy/GUID-1B9D4635-2151-4E5D-9BFB-EE9E513397AC-en-US-16/index.html)
 - [Capacitive Touch Sensor Design Guide AN2934](https://onlinedocs.microchip.com/oxy/GUID-A8A0085D-58D1-4E41-A07D-B93BFDE11AFE-en-US-4/index.html)

## Hardware Used

 - [AVR32LA32 Curiosity Nano Evaluation Kit (EV24D63A)](https://www.microchip.com/en-us/development-tool/ev24d63a)
 - [Curiosity Nano Touch Adapter (AC80T88A)](https://www.microchip.com/en-us/development-tool/ac80t88a)
 - [QT7 Xplained Pro Extension Kit (ATQT7-XPRO)](https://www.microchip.com/en-us/development-tool/atqt7-xpro)
 - USB Type-C® to USB-A 2.0 cable

## Software Used

 - [MPLAB® Tools for VS Code® 1.2.5 or newer](https://www.microchip.com/en-us/tools-resources/develop/mplab-tools-vs-code?utm_source=GitHub&utm_medium=TextLink&utm_campaign=MCU8_PIC32CM-GC00&utm_content=pic32cmgc-freqm-vscode-harmony-github&utm_bu=MCU08)
 - [MPLAB® XC8 Compiler v3.10 or newer](https://www.microchip.com/en-us/tools-resources/develop/mplab-xc-compilers/xc8)
 - [Microchip AVR-Lx Series Device Support v1.3.46 or newer](https://packs.download.microchip.com/)

## Hardware Setup

 The AVR32LA32 Curiosity Nano is mounted on the Curiosity Nano Touch Adapter which has two extension headers. The QT7 Xplained Pro is connected to extension header 1, as shown in the following figure.

 ![avr32la32_qt7](./images/avr32la32_qt7.png)

## Software Setup

MPLAB Tools for VS Code is used for generating software libraries, writing code, and debugging the application. MPLAB Tools for VS Code includes the Microchip Code Configurator (MCC) for generating drivers and libraries for the MCU, making it easy to prototype an application quickly.

## Project Configuration

#### Touch Sensor Setup

To setup the low power touch sensor, the Touch Configurator Plugin in the MCC is used. When the plugin is opened, follow the steps to create the desired touch sensors. In this case, configure three buttons for the scroller in the QT7 Xplained pro. Select all three buttons and create a lump sensor. Then select the lump sensor and configure it as low-power. Configure the required parameters and complete the steps required in the important notes.

 ![avr32la32_lowpowersensor](./images/avr32la32_lowpowersensor.png)

Configure the required parameters and complete the steps required in the important notes.

 ![avr32la32_importantnotes](./images/avr32la32_importantnotes.png)

It is recommended to configure a button and tune it with the help of the data visualizer before configuring it as low power. Once the button is tuned, the data visualizer must be disabled and the button may be configured as low power.

#### Touch Parameters

The touch parameters that affect low power operation are

- Digital oversampling
- Low power measurement period
- Low power drift wakeup period
- Charge Share Delay (CSD)

Higher digital oversampling increases current consumption. Similarly, less frequent low‑power measurement period and drift wakeup period reduce current usage. These parameters should be adjusted according to the application requirements.

Charge Share Delay also influences current consumption. Shorter Charge Share Delay helps to reduce the current. However, the appropriate values depend on the sensor size. Larger sensors typically require longer delays, while smaller sensors can use shorter times, provided the sensor is fully charged and a proper charge transfer is maintained.

#### ADC PreScaler

The ADC should operate at the maximum recommended speed to achieve the lowest possible current consumption.

With the AVR32LA32, the maximum ADC frequency is 2 MHz. Select the appropriate ADC PreScaler based on the system clock to achieve the maximum ADC operating frequency.

#### Operating Clock Frequency and Supply Voltage

A higher system clock frequency increases current consumption as the tasks are completed more quickly. To minimize current usage, configure the system clock to the lowest frequency that still meets the performance requirements of the application.

A higher supply voltage results in increased current consumption.

#### Pin Configuration

Unused pins should not be left floating, as this can lead to current leakage. To prevent this, the Digital Input Buffer must be disabled for all such pins and they should be configured either as OUTPUT and driven LOW, or as an INPUT with an enabled pull‑up resistor. This configuration helps minimize leakage and reduce overall device current.

 ![avr32la32_pins1](./images/avr32la32_pins1.png)
 ![avr32la32_pins2](./images/avr32la32_pins2.png)

#### Configuration Bits

Disable the Watch Dog Timer (WDT) and Brown-Out Reset (BOR).


### Configuration of the example project

| Parameter                     | Value              |
|-------------------------------|--------------------|
| No of buttons                 | 3 + 1 (lumped)     |
| Charge Share Delay            | 10                 |
| Digital oversampling          | 16                 |
| Touch measurement period      | 20 ms              |
| Low-power measurement period  | 128 ms             |
| Low-power drift wake-up period| 2s                 |
| Touch inactivity timeout      | 5s                 |


| Supply Voltage | System Clock | Measured Current |
|----------------|--------------|------------------|
| 1.62V          | 3.33MHz	     | 3.8 uA           |
| 1.8V           | 10MHz        | 2.5 uA           |
| 3.3V           | 20MHz        | 4.6 uA           |
| 5V             | 20MHz        | 7.6 uA           |       

The AVR32LA32 can operate at 1.62 V only when the system clock frequency is below 4 MHz. Since the available prescalers cannot generate an exact 4 MHz clock, a 3.33 MHz clock is used instead. Improved low-current performance is observed at 1.8 V as the system clock runs at 10 MHz. By applying an ADC prescaler of 5, the maximum ADC operating frequency of 2 MHz can be achieved. However, when the system clock is 3.33 MHz, it is not possible to reach the ADC’s maximum operating frequency.


## Operation

Once the desired project is generated, build and program the device. In this example the onboard LED is used to visualize the touch. After the device is programmed, it will stay active and go into sleep after the touch inactivity period. When the slider of the QT7 Xplained Pro is touched, the device will wake up and the LED will glow.

Refer to the Low-Power Measurement section in the Curiosity Nano's user guide to measure the current.

## Conclusion

This code example explains the steps to be followed when creating a low-power touch application. The MCC and the touch configurator plugin make it easy to set up and configure the application.