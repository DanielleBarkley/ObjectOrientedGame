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
  /*int h = buttons.length/2; //half of buttons = ypos
  int w; //use for xpos adjustments, +20px
  for (int i = buttons.length; i > 0; i--) {
    //if number == odd draw with y*i
    //if number == even draw with y*i and x+20 (if modulus == 0 its even)
    //how do i keep it the same if im on the same row?
    //maybe i just dont increment i if it's even?
    //would mean that it would only be 6 levels total
    if(i % 2 == 0) { //even
      h++; //go down one level
      w = 0; //even, no adjust needed
    } else { //odd
      w = 20; //odd, move 20px right
    }
    buttons[i].drawButton(buttons[i].xpos+w, buttons[i].ypos+(h*20));
    
  }*/
  
}
