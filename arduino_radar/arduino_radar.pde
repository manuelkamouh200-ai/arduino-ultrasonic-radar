import processing.serial.*;

Serial myPort;
int angle = 0;
float distance = 0;

void setup() {
  size(1500, 775);
  background(0);
  stroke(0, 255, 0);
  strokeWeight(3);

  println(Serial.list());
  myPort = new Serial(this, Serial.list()[0], 9600);
}

void serialEvent(Serial myPort) {
  String data = myPort.readStringUntil('\n');
  if (data != null) {
    data = trim(data);
    String[] parts = split(data, ',');
    if (parts.length == 2) {
      angle = int(parts[0]);
      distance = float(parts[1]);
    }
  }
}

void draw() {
  back();
  float r;
  translate(width / 2, height);

  float rad = radians(angle);

  if (distance >= 25) {
    r = 750;
  } else {
    r = map(distance, 0, 25, 0, 750);
  }

  stroke(255, 0, 0);
  line(0, 0,
       750 * cos(rad),
      -750 * sin(rad));

  stroke(0, 255, 0);
  line(0, 0,
       r * cos(rad),
      -r * sin(rad));

  resetMatrix();
  fill(0, 255, 0);
  textSize(20);
  text("Angle: " + angle + "°", 10, 25);

  if (distance >= 25) {
    distance = 25;
  }
  text("Distance: " + distance + " cm", 10, 50);
}

void back() {
  fill(0, 0, 0, 7);
  noStroke();
  rect(0, 0, width, height);

  stroke(0, 150, 0);
  strokeWeight(3);

  for (float i = 750; i > 0; i -= 750 / 5) {
    noFill();
    ellipse(width / 2, height, i * 2, i * 2);
  }

  float r = 750;
  for (float i = 0; i <= PI; i += PI / 6) {
    line(width / 2, height,
         width / 2 + r * cos(i),
         height - r * sin(i));
  }

  fill(0, 255, 0);
  text("5cm",  (width / 2) + 5 + (750 / 5),     height - 5);
  text("10cm", width / 2 + 5 + 750 * 2 / 5,     height - 5);
  text("15cm", width / 2 + 5 + 750 * 3 / 5,     height - 5);
  text("20cm", width / 2 + 5 + 750 * 4 / 5,     height - 5);
  text("25cm", width / 2 + 5 + 750,             height - 5);

  fill(0);
  rect(0, 0, 170, 80);
}
