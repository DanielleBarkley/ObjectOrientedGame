//here is my project! :-)
Elevator theElevator;
Button[] buttons = new Button[12]; //array for elevator buttons

void setup() {
  size(400, 400);
  theElevator = new Elevator();
  
  //create/fill buttons array
  for (int i = buttons.length; i > 0; i--) {
    buttons[i-1] = new Button(i); //create new button
    //give it the floor number of the current index so we hopefully end with twelve
  }
}

void mousePressed() {
  //check with a loop whether or not it clicked one of the buttons, and which one
  int h = -1;
  int w;
  for (int i = buttons.length; i > 0; i--) {
    println("check loop running");
    if(i % 2 == 0) { //even
      h +=1; //go down one level
      w = 0; //even, no adjust needed
    } else { //odd
      w = 20; //odd, move 20px right
    }
    if(mouseX < buttons[i-1].xpos+18+w && buttons[i-1].xpos-18+w < mouseX && mouseY < buttons[i-1].ypos+18+(h*20) && buttons[i-1].ypos-18+(h*20) < mouseY) {
      println("button clicked");
      if (buttons[i-1].clickedButton == false) {
        buttons[i-1].clickedButton = true;
      } else {
        buttons[i-1].clickedButton = false;
      }
      break;
    }
  }
  
}

void keyPressed() {
  if(key == ' ') {
    theElevator.elevatorMoving = true;
  }
}

void draw() {
  background(0);
  theElevator.drawElevator();
  
  //add working ele code later
  
  //order of business first, draw the buttons
  int h = -1; //half of buttons = ypos
  int w; //use for xpos adjustments, +20px
  for (int i = buttons.length; i != 0; i--) { //drawing top-left>bottom-right
    //if number == odd draw with y*i
    //if number == even draw with y*i and x+20 (if modulus == 0 its even)
    //how do i keep it the same if im on the same row?
    //maybe i just dont increment i if it's even?
    //would mean that it would only be 6 levels total
    if(i % 2 == 0) { //even
      h +=1; //go down one level
      w = 0; //even, no adjust needed
    } else { //odd
      w = 20; //odd, move 20px right
    }
    buttons[i-1].drawButton(buttons[i-1].xpos+w, buttons[i-1].ypos+(h*20));
    
  }
  
}
