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
  
  boolean elevatorMoving = false;
  boolean doorsOpen = false; //whether or not the elevator door is open
  
  Elevator() {
    //constructor
    position = new PVector(0,0); //using the origin as a reference
    velocity = new PVector(1,1); //using the origin as a reference
    acceleration = new PVector(1,1); //using the origin as a reference
  }
  
  void resetElevator() {
    //reset all values
    position.x = 0; position.y = 0;
    velocity.x = 1; velocity.y = 1;
    acceleration.x = 1; acceleration.y = 1;
  }
  
  void updateElevator() {
    //sine wave that sorta works
    //shaking gets more intense and then slows to a stop (hopefully)
    position.x = 10*sin(velocity.x/50.0);
    velocity.add(acceleration);
    acceleration.y = -0.0001*(acceleration.x*acceleration.x)+10;
    acceleration.x ++;
    //what do i need you to do
    // - velocity moves position
    // - acceleration changes intensity of the velocity
    //OKAY i just need to make it take longer and maybe less intense
    
    //currently trying to change the length without it disappearing
    //i have no clue why its suddenly disappearing and returning?? youre supposed to ease back in
    
    //its not actually slowing back down it's just hitting acc.y == 0 and resetting
    
    //i give up
    //sure you can just shake more intensely each time sure
    
    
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
