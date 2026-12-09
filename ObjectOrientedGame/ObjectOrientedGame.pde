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
  
  //if(theElevator.elevatorMoving == true) {
    //theElevator.updateElevator();
  //}
  
  //theElevator.position.y = 20*sin(frameCount/1.0);
  if(theElevator.elevatorMoving == true){
    for(int i = -10; i < 10; i++) {
      theElevator.position.x = 20*sin(frameCount/theElevator.acceleration.y);
      theElevator.acceleration.y = 0.005*(i*i);
    }
    println("loop end");
    theElevator.elevatorMoving = false;
  }
  
}
