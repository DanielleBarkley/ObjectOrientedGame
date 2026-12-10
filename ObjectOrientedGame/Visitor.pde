//added a new visitor class so I can work with updated game controls
//need to have:
// - ele waits for visitor to get in and out
// - visitor appearance
// - a way for it to swap layers
class Visitor {
  int xpos;
  int ypos;
  //will both be relative to 0, 0
  int layer = 0; //0 will be behind/outside ele, 1 will be infront/inside
  
  boolean visitorMoving = false;
  
  Visitor() {
    xpos = 0;
    ypos = 0;
  }
  
  void updateVisitor() { //for moving it across the screen
    
  }
  
  void drawVisitor() {
    fill(200);
    ellipse(xpos+300, ypos+200, 50, 50);
  }
}
