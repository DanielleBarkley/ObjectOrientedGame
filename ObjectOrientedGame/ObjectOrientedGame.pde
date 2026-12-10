Elevator theElevator;
Button[] buttons = new Button[12]; //array for elevator buttons
int numberOfFloor; //the random floor the player needs to reach

//notes
// - whatever the goal floor is will be compared in the elevator for if it should display its default exterior or the goal exterior
// - 

void setup() {
  size(400, 400);
  theElevator = new Elevator();
  
  //create/fill buttons array
  for (int i = buttons.length; i > 0; i--) {
    buttons[i-1] = new Button(i); //create new button
    //give it the floor number of the current index so we hopefully end with twelve
  }
}

void keyPressed() {
  if(key == ' ') {
    theElevator.elevatorMoving = true;
  }
}

void mousePressed() {
  //check with a loop whether or not it clicked one of the buttons, and which one
  int h = -1;
  int w;
  for (int i = buttons.length; i > 0; i--) {
    if(i % 2 == 0) { //even
      h +=1; //go down one level
      w = 0; //even, no adjust needed
    } else { //odd
      w = 20; //odd, move 20px right
    }
    if(mouseX < buttons[i-1].xpos+18+w && buttons[i-1].xpos-18+w < mouseX && mouseY < buttons[i-1].ypos+18+(h*20) && buttons[i-1].ypos-18+(h*20) < mouseY) {
      //now button lights up (cause we found the button we clicked)
      //check if elevator is already moving? if so then no click
      if (theElevator.elevatorMoving == false) {
        if (buttons[i-1].clickedButton == false) {
            buttons[i-1].clickedButton = true;
        }
          theElevator.closing = true;
      }
      break; //breaks for-loop, no longer checking all the button pos to compare (cause we found the button we clicked)
    }
  }
  
}

void draw() {
  background(0);
  theElevator.drawElevator();
  theElevator.updateDoors();
  
  //elevator moving? play the shake anim
  if (theElevator.elevatorMoving == true) {
    theElevator.updateElevator();
  } else { //opens the doors if the elevator has stopped moving
    if(theElevator.opening != true && theElevator.doorsOpen != true) { //if the doors arent already opening AND the doors arent already open
      theElevator.opening = true;
    }
  }
  
  //order of business first, draw the buttons
  int h = -1; //half of buttons = ypos
  int w; //use for xpos adjustments, +20px
  for (int i = buttons.length; i != 0; i--) { //drawing top-left>bottom-right
    if(i % 2 == 0) { //even
      h +=1; //go down one level
      w = 0; //even, no adjust needed
    } else { //odd
      w = 20; //odd, move 20px right
    }
    buttons[i-1].drawButton(buttons[i-1].xpos+w, buttons[i-1].ypos+(h*20));
  }
  
  //stops elevator from speeding up again after slowing to a stop
  if(theElevator.acceleration.y < 0) {
    theElevator.elevatorMoving = false;
    theElevator.resetElevator();
  }
}

void restartGame() {
  theElevator = new Elevator();
}
