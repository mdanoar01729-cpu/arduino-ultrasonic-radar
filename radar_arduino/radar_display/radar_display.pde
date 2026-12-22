import processing.serial.*;

final int PORT_INDEX = 0;       // Change to match your Arduino port
final int MAX_DISTANCE = 40;    // cm

Serial port;
int angle = 0;
int distance = 0;

void setup() {
  size(1200, 700);
  textFont(createFont("Arial", 20));
  printArray(Serial.list());

  if (Serial.list().length > PORT_INDEX) {
    port = new Serial(this, Serial.list()[PORT_INDEX], 9600);
    port.bufferUntil('\n');
  } else {
    println("Arduino port not found");
  }
}

void draw() {
  background(0, 15, 50);
  float cx = width / 2;
  float cy = height - 50;
  float radius = 520;
  boolean detected = distance > 0 && distance <= MAX_DISTANCE;

  // Grid
  noFill();
  stroke(0, 150, 180);
  strokeWeight(2);
  for (int i = 1; i <= 4; i++) {
    float d = radius * 2 * i / 4;
    arc(cx, cy, d, d, PI, TWO_PI);
  }
  for (int a = 0; a <= 180; a += 30) {
    line(cx, cy, cx + radius * cos(radians(a)), cy - radius * sin(radians(a)));
  }

  // Sweep line
  stroke(0, 255, 200);
  strokeWeight(5);
  line(cx, cy, cx + radius * cos(radians(angle)), cy - radius * sin(radians(angle)));

  // Detected object
  if (detected) {
    float r = map(distance, 0, MAX_DISTANCE, 0, radius);
    noStroke();
    fill(255, 60, 100);
    ellipse(cx + r * cos(radians(angle)), cy - r * sin(radians(angle)), 18, 18);
  }

  // Text
  fill(0, 255, 180);
  textAlign(CENTER);
  textSize(28);
  text("Green University of Bangladesh", cx, 40);
  textAlign(LEFT);
  textSize(20);
  text("Angle: " + angle + "\u00B0", 30, 80);
  text("Distance: " + (distance > 0 ? distance + " cm" : "--"), 30, 110);
  text("Status: " + (detected ? "Object Detected" : "Clear"), 30, 140);
}

void serialEvent(Serial p) {
  String data = p.readStringUntil('\n');
  if (data == null) return;
  String[] parts = split(trim(data), ',');
  if (parts.length == 2) {
    angle = int(parts[0]);
    distance = int(parts[1]);
  }
}
