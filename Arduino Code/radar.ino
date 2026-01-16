#include <Servo.h>
int servo = 3;
Servo myservo;
int trig = 5;
int echo = 4;
unsigned long start;
unsigned long current;
long duration;
float dist;

void setup() {
  myservo.attach(servo);
  pinMode(trig, OUTPUT);
  pinMode(echo, INPUT);
  Serial.begin(9600);
  start = millis();

}

void loop() {

  for (int i = 0; i <= 180; i=i+1) {
    myservo.write(i);
    delay(15);
    dist = distance();
    Serial.print(i);
    Serial.print(',');
    Serial.println(dist);
  }

  for (int i = 180; i >= 0; i=i-1) {
    myservo.write(i);
    delay(15);
    dist = distance();
    Serial.print(i);
    Serial.print(',');
    Serial.println(dist);
  }
}


float distance(){
  digitalWrite(trig, LOW);
  delayMicroseconds(2);
  digitalWrite(trig, HIGH);
  delayMicroseconds(10);
  digitalWrite(trig, LOW);
  duration = pulseIn(echo, HIGH);
  dist = (duration*.0343)/2;

  return dist;
}