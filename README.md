# arduino-ultrasonic-radar
Arduino radar with an ultrasonic sensor, servo and live PC display
# Arduino Ultrasonic Radar

A radar-style object detector. A servo rotates an ultrasonic sensor, and
a PC display shows the angle and distance of detected objects.

![Radar setup](radar.jpg)

## Features
- Scans the area using a servo-mounted sensor
- Shows angle, distance and detection status live
- Marks detected objects on a radar-style screen

## Components
- Arduino Uno
- HC-SR04 ultrasonic sensor
- Servo motor
- USB cable and jumper wires

## How to Run
1. Upload `radar_arduino/radar_arduino.ino` to the Arduino
2. Close the Arduino Serial Monitor
3. Set the correct COM port in the display code
4. Run the display code on the PC
