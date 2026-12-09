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
  
  theElevator.position.x = 10*sin(frameCount/500.0*theElevator.acceleration.y);
  theElevator.acceleration.y = 0.005*(frameCount*frameCount);
  //TECHNICALLY THIS DOES GET THE SPEED UP AND SLOW DOWN
  //i just need it with these variables
  //ok so frame count is helping me move it each frame, so instead
  //i could write a func in which it's called every frame
  
}
