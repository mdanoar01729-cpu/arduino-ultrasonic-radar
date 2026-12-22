#include <Servo.h>

const int TRIG_PIN  = 10;
const int ECHO_PIN  = 11;
const int SERVO_PIN = 12;

const int MIN_ANGLE = 15;
const int MAX_ANGLE = 165;

Servo radarServo;

void setup() {
  Serial.begin(9600);
  pinMode(TRIG_PIN, OUTPUT);
  pinMode(ECHO_PIN, INPUT);
  radarServo.attach(SERVO_PIN);
  radarServo.write(MIN_ANGLE);
  delay(500);
}

void loop() {
  for (int angle = MIN_ANGLE; angle <= MAX_ANGLE; angle++) {
    scanAt(angle);
  }
  for (int angle = MAX_ANGLE; angle >= MIN_ANGLE; angle--) {
    scanAt(angle);
  }
}

// Sends "angle,distance" to the PC
void scanAt(int angle) {
  radarServo.write(angle);
  delay(30);
  int distance = readDistanceCM();
  Serial.print(angle);
  Serial.print(",");
  Serial.println(distance);
}

// Returns 0 when there is no echo
int readDistanceCM() {
  digitalWrite(TRIG_PIN, LOW);
  delayMicroseconds(2);
  digitalWrite(TRIG_PIN, HIGH);
  delayMicroseconds(10);
  digitalWrite(TRIG_PIN, LOW);

  long duration = pulseIn(ECHO_PIN, HIGH, 25000);
  return duration * 0.0343 / 2;
}
