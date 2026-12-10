Elevator theElevator;
Button[] buttons = new Button[12]; //array for elevator buttons
Visitor aVisitor;
int numberOfGoal; //the random floor the player needs to reach
int newFloor; //to pass in when the currentFloor changes
boolean hasVisitor = false; //if theres already a visitor in the ele or not
boolean endConditionMet = false; //whether or not the game end condition has been met 
boolean gameStartState = true;

//floors
PImage parking_lot_12;
PImage space_11;
PImage windows_field_10;
PImage apartment_9;
PImage forest_8;
PImage sea_7;
PImage library_6;
PImage kitchen_5;
PImage hotel_4;
PImage ball_pit_3;
PImage sky_2;
PImage concert_1;

//other assets
PImage office;
PImage restart_button;
PImage office_above_indicator;
PImage office_below_indicator;
PImage game_start_dialogue;

void setup() {
  size(400, 400);
  theElevator = new Elevator();
  imageMode(CENTER);
  
  //load floors
  parking_lot_12 = loadImage("parking_lot_12.png");
  space_11 = loadImage("space_11.png");
  windows_field_10 = loadImage("windows_field_10.png");
  apartment_9 = loadImage("apartment_9.jpg"); apartment_9.resize(300, 400);
  forest_8 = loadImage("forest_8.jpg");
  sea_7 = loadImage("sea_7.jpg");
  library_6 = loadImage("library_6.png");
  kitchen_5 = loadImage("kitchen_5.jpg");
  hotel_4 = loadImage("hotel_4.jpg");
  ball_pit_3 = loadImage("ball_pit_3.jpg");
  sky_2 = loadImage("sky_2.png");
  concert_1 = loadImage("concert_1.jpg"); //concert_1.resize(400, 300);
  
  //load other assets
  office = loadImage("office.jpg");
  restart_button = loadImage("restart button.jpg");
  office_above_indicator = loadImage("office_above_indicator.jpg");
  office_below_indicator = loadImage("office_below_indicator.jpg");
  game_start_dialogue = loadImage("game_start_dialogue.jpg");
  
  //create/fill buttons array
  for (int i = buttons.length; i > 0; i--) {
    buttons[i-1] = new Button(i); //create new button
    //give it the floor number of the current index so we hopefully end with twelve
  }
  
  numberOfGoal = int(random(1, 12)); //deciding which is the goal floor
  println(numberOfGoal + ": goal floor");
  
}

void mousePressed() {
  //check if we're in game start state
  if (gameStartState) {
    gameStartState = false;
  }
  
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
      //check if elevator is already moving? can only click if not
      if (theElevator.elevatorMoving == false) {
        if (buttons[i-1].clickedButton == false) {
            buttons[i-1].clickedButton = true;
        }
          gameStartState = false; //game has started
          newFloor = i; 
          if (hasVisitor == false || aVisitor.visitorMoving == false) { //no need to wait for the visitor to get in
            theElevator.closing = true;
          } else { //visitor is moving, tell draw function
            
          }
          //each time we visit a new floor, a chance to get a visitor is rolled
          
      }
      break; //breaks for-loop, no longer checking all the button pos to compare (cause we found the button we clicked)
    }
  }
  
  //if we're on the game end screen
  if(endConditionMet && mouseX < 275 && 125 < mouseX && mouseY < 280 && 240 < mouseY) {
    //if the restart button is on screen and the mouse is over it
    restartGame();
  }
  
}

void draw() {
  background(0);
  
  imageMode(CENTER);
  
  if (theElevator.currentFloor == numberOfGoal) {
    image(office, 200, 200);
  } else if(theElevator.currentFloor == 12) {
    image(parking_lot_12, 200, 200);
  } else if(theElevator.currentFloor == 11) {
    image(space_11, 200, 200);
  } else if(theElevator.currentFloor == 10) {
    image(windows_field_10, 200, 200);
  } else if(theElevator.currentFloor == 9) {
    image(apartment_9, 200, 200);
  } else if(theElevator.currentFloor == 8) {
    image(forest_8, 200, 200);
  } else if(theElevator.currentFloor == 7) {
    image(sea_7, 200, 200);
  } else if(theElevator.currentFloor == 6) {
    image(library_6, 200, 200);
  } else if(theElevator.currentFloor == 5) {
    image(kitchen_5, 200, 200);
  } else if(theElevator.currentFloor == 4) {
    image(hotel_4, 200, 200);
  } else if(theElevator.currentFloor == 3) {
    image(ball_pit_3, 200, 200);
  } else if(theElevator.currentFloor == 2) {
    image(sky_2, 200, 200);
  } else if(theElevator.currentFloor == 1) {
    image(concert_1, 200, 200);
  }
  
  //visitor is behind/outside the ele
  if(aVisitor != null && aVisitor.layer == 0) {
    aVisitor.updateVisitor();
    aVisitor.drawVisitor();
  }
  
  //give player/user the indicator if they werent correct
  if(theElevator.currentFloor < numberOfGoal) {
    imageMode(CORNERS);
    image(office_above_indicator, 220, 220, 260, 260);
  } else if (theElevator.currentFloor > numberOfGoal) {
    imageMode(CORNERS);
    image(office_below_indicator, 220, 220, 260, 260);
  }
  
  //elevator moving? play the shake anim
  if (theElevator.elevatorMoving == true) {
    fill(0);
    rect(0, 0, 400, 400); //when moving, have a backdrop so player cant see the image
    theElevator.updateElevator();
  } else if (theElevator.elevatorMoving == false) { //opens the doors if the elevator has stopped moving
    if(theElevator.opening != true && theElevator.doorsOpen != true) { //if the doors arent already opening AND the doors arent already open
      theElevator.opening = true;
    }
  }
  
  theElevator.drawElevator();
  theElevator.updateDoors(newFloor);
  
  //visitor is infront/inside the ele
  if(aVisitor != null && aVisitor.layer == 1) {
    aVisitor.updateVisitor();
    aVisitor.drawVisitor();
  }
  
  //check for game over
  if(numberOfGoal == theElevator.currentFloor) {
    endConditionMet = true; //game has been won!!
    if (theElevator.doorsOpen == true) {
      gameEnd();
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
    //ALSO means that we're at a new floor, so I can roll for visitor chance in here
    int chance = int(random(1, 10)); //lets just say 1/10 chance
    if (chance == 1 && aVisitor == null && theElevator.currentFloor != 11) {
      aVisitor = new Visitor();
      println("we've got a visitor!");
    }
  }
  
  //if we're just starting the game
  if(gameStartState) {
    rectMode(CORNERS);
    fill(0, 50);
    imageMode(CORNERS);
    image(game_start_dialogue, 0, 280, 400, 400);
  }
}

void gameEnd() {
  //wow something fancy to show it happened
  //i want to have this display an end screen with the option to restart
  rectMode(CORNERS);
  fill(0, 100); //black, 20 opacity
  rect(0, 0, 400, 400);
  imageMode(CORNERS);
  image(restart_button, 140, 240, 260, 280);
  
}
void restartGame() {
  endConditionMet = false; //game has no longer been won
  gameStartState = true;
  aVisitor = null;
  theElevator = new Elevator(); //just for good measure
  numberOfGoal = int(random(1, 12)); //deciding which is the goal floor
  println(numberOfGoal + ": goal floor");
  //reset buttons
    for (int i = buttons.length; i != 0; i--) {
      buttons[i-1].clickedButton = false; //so the buttons arent lit up anymore
    }
}
