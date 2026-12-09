//here is my project! :-)
Elevator theElevator;

void setup() {
  size(400, 400);
  theElevator = new Elevator();
}

void keyPressed() {
  if(key == ' ') {
    theElevator.elevatorMoving = true;
  }
}

void draw() {
  background(0);
  theElevator.drawElevator();
  
  if (theElevator.elevatorMoving == true) {
    theElevator.updateElevator();
  }
  
  if(theElevator.acceleration.y < 0) {
    theElevator.elevatorMoving = false;
    theElevator.resetElevator();
  }
  
}
