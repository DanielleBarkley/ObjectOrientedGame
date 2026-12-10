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
  int rightDoorxPos = 280; //where right door's top-right anchor is when closed
  int leftDoorxPos = 120; //where right door's top-left anchor is when closed
  
  boolean elevatorMoving = false;
  boolean doorsOpen = false; //whether or not the elevator door is open
  boolean opening = false; //are they in the process of opening
  boolean closing = false; //are they in the process of closing
  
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
    position.x = 2*sin(velocity.x/50.0);
    velocity.add(acceleration);
    acceleration.y = -0.0001*(acceleration.x*acceleration.x)+2;
    acceleration.x ++;
    //what do i need you to do
    // - velocity moves position
    // - acceleration changes intensity of the velocity
    //OKAY i just need to make it take longer and maybe less intense
  }
  
  void updateDoors(int newFloor) {
    if (opening == true) { //we're opening the doors
      //check both doors
      if (rightDoorxPos == 360) {
        //if the top-right anchor is fully extended
        opening = false;
        doorsOpen = true; //the doors are open
      } else {
        rightDoorxPos += 1;
        leftDoorxPos -= 1;
      }
      
    } else if (closing == true) { //we're closing the doors
      //check both doors
      if (rightDoorxPos == 280) { //every time we run this (after the doors start closed) we want it to move
        //if the top-right anchor is fully extended
        closing = false;
        doorsOpen = false; // the doors are closed
        //here is where we'd actually switch the number
        elevatorMoving = true; //closed, we can move!
        goToFloor(newFloor); //NOW we can change the currentFloor
      } else {
        rightDoorxPos -= 1;
        leftDoorxPos += 1;
      }
    }
  }
  
  void goToFloor(int inputFloor) {
    //i need you to only switch the image AFTER the ele doors have closed
    currentFloor = inputFloor; //set current floor to the one on the pressed button
    elevatorMoving = true; //start moving the elevator
  }

  void drawElevator() {
    rectMode(CORNERS);
    noStroke();
    fill(150); //grey doors
      //right door
      rect(rightDoorxPos, 80, rightDoorxPos-80, 340);
      //left door
      rect(leftDoorxPos, 80, leftDoorxPos+80, 340);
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
