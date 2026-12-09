//here is my project! :-)
Elevator theElevator;

void setup() {
  size(400, 400);
  theElevator = new Elevator();
}

void keyPressed() {
  if(key == ' ') {
    theElevator.eleMoving = true;  
  }
}

void draw() {
  background(0);
  
  if(theElevator.eleMoving == true){
    theElevator.updateCarAnim();
    /*for(int i = 0; i < 120; i++){
      println("quick timer");
    }*/
  }
  
  if(theElevator.acceleration.y < 0){
      theElevator.resetEle();
      println("end");
  }
  
  theElevator.drawElevator();
}
