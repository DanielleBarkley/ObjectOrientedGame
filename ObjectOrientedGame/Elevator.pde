//elevator class branch save test?
//OKAY elevator class for:
// - animations
// - elevator appearance
// - time in elevator between floors
// - should elevator floors be tracked in here?
// - floor image & indicator
// - randomizing which floor is the winning one

class Elevator {
  PVector position;
  PVector velocity;
  PVector acceleration;
  //vectors for the elevator shaking/moving animation
  
  int currentFloor; //current floor the elevator is on, as a number
  
  boolean doorsClosed = false; //whether or not the elevator door is open
  boolean eleMoving = false;
  
  Elevator() {
    //constructor
    position = new PVector(0, 0); //using the origin as a reference
    velocity = new PVector(0.1, 0.1); //what direction it's moving in (added to position)
    acceleration = new PVector(1, 1); //how fast it's moving (increasing velocity)
  }
  
  void resetEle() {
    //reset everything back to starting values
    //gets called once ele is done moving
    eleMoving = false;
    position.x = 0; position.y = 0;
    velocity.x = 1; velocity.y = 1;
    acceleration.x = 1; acceleration.y = 1;
  }
  
  void updateCarAnim() {
    position.x = 0; position.y = 0;
    /*for(int i = 0; i < 120; i++){
      println("quick timer");
    }*/
      velocity.x = 1; velocity.y = 1;
      //println("elevator move anim"); //it IS running
      
      //method 2
      // - makes everything slide
      //velocity.x = (int(random(-2, 1))+(acceleration.y)*2); //give random direction between -1 and 1
      //velocity.y = (int(random(-2, 1)));
      
      //method 1
      // - makes everything shake violently
      //velocity.x = (int(random(-2, 1))*(acceleration.x)*0.5);
      //velocity.y = (int(random(-2, 1))*(acceleration.y)*0.5);
      
      //method 2
      /*int xdec = (int(random(-1, 1)));
      if(xdec == 1) {
        velocity.x = (int(random(-2, 1))+(acceleration.x)*2);
      } else {
        velocity.x = (int(random(-2, 1))-(acceleration.x)*2);
      }
      int ydec = (int(random(-1, 1)));
      if(ydec == 1) {
        velocity.y = (int(random(-2, 1))+(acceleration.y)*2);
      } else {
        velocity.y = (int(random(-2, 1))-(acceleration.y)*2);
      }*/
      
      position.x = constrain(position.x, -10, 10); //constrain
      position.y = constrain(position.y, -10, 10); //constrain
      
      acceleration.y = (((-0.0001*(acceleration.x*acceleration.x)+0.1))); //will eventually bring i back to 0, ending the loop
      position.add(velocity); //update position
      acceleration.x += 1;
      
      //WE TRY AGAIN
      
  }

  void drawElevator() {
    rectMode(CORNERS);
    noStroke();
    fill(178, 144, 110); //wood walls? beige :)
    //i gotta carve out the doorway from 120, 90 to 280, 340 (as per my drawring)
    // - upper pannel
      rect(position.x+40, position.y+20, position.x+360, position.y+80);
    // - left pannel
      rect(position.x+40, position.y+80, position.x+120, position.y+340);
    // - right pannel
      rect(position.x+280, position.y+80, position.x+360, position.y+340);
    //wall left
      quad(position.x-40, position.y-20, //left-upper corner, overshoot
           position.x+40, position.y+20, //right-upper corner, no overshoot
           position.x+40, position.y+340, //right-lower corner, no overshoot
           position.x-40, position.y+400); //left-lower corner, overshoot
    //wall right
      quad(position.x+360, position.y+20, //left-upper corner, no overshoot
           position.x+440, position.y-20, //right-upper corner, overshoot
           position.x+440, position.y+400, //right-lower corner, overshoot
           position.x+360, position.y+340); //left-lower corner, no overshoot
    fill(220); //grey cieling
      //ceiling
      quad(position.x-40, position.y-20, //upper-left corner, overshoot
           position.x+40, position.y+20, //lower-left corner, no overshoot
           position.x+360, position.y+20, //lower-right corner, no overshoot
           position.x+440, position.y-20); //upper-right corner, overshoot
    fill(185, 177, 159); //marble floors
      quad(position.x+40, position.y+340, //inner-left corner, no overshoot
           position.x-80, position.y+420, //outer-left corner, overshoot
           position.x+480, position.y+420, //outer-right corner, overshoot
           position.x+360, position.y+340); //inner-right corner, no overshoot
  }
}
