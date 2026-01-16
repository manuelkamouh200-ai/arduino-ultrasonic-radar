# Arduino Ultrasonic Radar System

## Description
This project implements a simple ultrasonic radar system using Arduino.
A servo motor sweeps an ultrasonic sensor across a fixed angle range,
while distance measurements are sent to a computer and visualized in real time using Processing.

## Components Used
- Arduino Uno
- HC-SR04 Ultrasonic Sensor
- Servo Motor
- Breadboard and jumper wires

## How It Works
- The servo motor rotates the ultrasonic sensor from 0° to 180°.
- At each angle, the HC-SR04 measures the distance to nearby objects.
- Angle and distance data are sent via serial communication.
- A Processing sketch reads the data and displays a radar-style visualization.

## Software
- Arduino IDE (for microcontroller control)
- Processing (for real-time visualization)

## Demo
 Video demonstration:  
[https://youtu.be/Z7BELw68khc]
