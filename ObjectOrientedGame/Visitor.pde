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
    ypos = 140;
    
    layer = 0;
    
    visitorMoving = true; //its just been made, its coming in
  }
  
  void updateVisitor() { //for moving it into the elevator
    if(visitorMoving == true && xpos < 200) {
      xpos += 1; //moves into view/onscreen from left>right
    } else if (visitorMoving == true && xpos == 200 && layer == 0) { //at the door
      layer = 1;
    } else if (xpos == 330) { //has gotten to their point in the elevator
      visitorMoving = false;
    } else if (visitorMoving == true && layer == 1) { //starting to come in
      xpos += 1;
      ypos += 0.08;
    }
  }
  
  void drawVisitor() {
    noStroke();
    fill(0);
    ellipse(xpos, ypos, 40, 60); //head
    rectMode(CORNERS);
    rect(xpos-18, ypos+32, xpos+18, ypos+110); //body
    rect(xpos-18, ypos+110, xpos-12, ypos+200);//left leg
    rect(xpos+18, ypos+110, xpos+12, ypos+200);//right leg
    triangle(xpos-18, ypos+190, //left foot
             xpos-18, ypos+200,
             xpos-45, ypos+200);
    triangle(xpos+12, ypos+180, //right foot
             xpos+12, ypos+200,
             xpos+35, ypos+210);
    fill(160, 120, 80); //brown brief case
    rect(xpos+5, ypos+95, xpos+45, ypos+125);
    fill(0);
    ellipse(xpos-22, ypos+110, 25, 25); //left hand
    ellipse(xpos+22, ypos+90, 25, 25); //right hand, on brief case
    fill(255);
    ellipse(xpos-7, ypos-2, 6, 16); //left eye
    ellipse(xpos+7, ypos-2, 6, 16); //right eye
  }
}
