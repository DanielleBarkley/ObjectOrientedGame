//buttons class
// - in an array on the side
// - each has an assigned floor 

//array buttons
// - half way through changes the x of where it's drawing?
//    - no actually it should go left>right^<left>right
// - iterate and assign each button a floor corresponding with the index
// - button is lit up while going to that floor?
// - can click if you're on that floor, but it's not gonna light up

class Button {
  int xpos = 70;
  int ypos = 180;
  //should be the starting button's pos
  
  int floorNumber; //you wanna guess what this one is
  boolean clickedButton = false;
  
  Button(int level) {
    floorNumber = level; //assigned passed in number to be the floor number
  }
  
  void drawButton(int xpos, int ypos) {
    if (clickedButton == true) {
      fill(255, 225, 0); //yellow gold button light
    } else {
      fill(200); //grey no light button
    }
    ellipseMode(CENTER);
    ellipse(xpos, ypos, 20, 20);
  }
  
}
