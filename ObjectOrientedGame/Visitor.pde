//added a new visitor class so I can work with updated game controls
//need to have:
// - ele waits for visitor to get in and out
// - visitor appearance
// - a way for it to swap layers
class Visitor {
  int xpos;
  float ypos; //more delicate movement
  //will both be relative to 0, 0
  int layer; //0 will be behind/outside ele, 1 will be infront/inside
  
  boolean visitorMoving = false;
  
  Visitor() {
    xpos = 100;
    ypos = 160;
    
    layer = 0;
    
    visitorMoving = true; //its just been made, its coming in
  }
  
  void updateVisitor() { //for moving it into the elevator
    if(visitorMoving == true && xpos < 200) {
      xpos += 1; //moves into view/onscreen from left>right
    } else if (visitorMoving == true && xpos == 200 && layer == 0) { //at the door
      layer = 1;
    } else if (xpos == 340) { //has gotten to their point in the elevator
      visitorMoving = false;
    } else if (visitorMoving == true && layer == 1) { //starting to come in
      xpos += 1;
      ypos += 0.1;
    }
  }
  
  void drawVisitor() {
    fill(0);
    ellipse(xpos, ypos, 50, 50);
  }
}
