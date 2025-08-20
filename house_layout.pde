// house layout


int windowSizeX = 700;
int windowSizeY = 700;


int room_heigth = 500;
int room_width = 500;
  
int startX = (windowSizeX - room_width) / 2;
int startY = (windowSizeY - room_heigth) / 2;
int endX = windowSizeX - startX;
int endY = windowSizeY - startY;

int marginX = startX;
int marginY = startY;

void setup(){
  windowResize(windowSizeX, windowSizeY);
  background(255);
  noLoop();
  smooth();
}

void draw(){  
  // CREATE A WALLS
  // bottom walls
  ellipse(startX, startY+100+(930-490), 3, 3);
  line(startX, endY, endX-70, endY);  
  
  // right walls
  line(endX, startY, endX, endY-300);
  line(endX-10, endY-300, endX-10, endY-60);
  line(endX-10, endY-300, endX, endY-300);
  
  // door
  stroke(255, 0, 0);
  Door d1 = new Door();
  d1.create();
  stroke(0);
}


class Door {
  int startDoorX, endDoorX, doorWidth;
  
  float door_hypothenous_coords(float x){
    return (marginX+marginY) + (-x + 930);
  }
  
  void create(){
    startDoorX = endX - 10;
    endDoorX = endX - 70;
    
    doorWidth = round(sqrt(sq( startDoorX - (startDoorX-20) ) + sq( (endDoorX+10) - endDoorX )));
    
    line(startDoorX, door_hypothenous_coords(startDoorX), startDoorX-20, door_hypothenous_coords(startDoorX-20));
    line(
      startDoorX-20, door_hypothenous_coords(startDoorX-20), 
      endDoorX+10, door_hypothenous_coords(startDoorX-20) + doorWidth - 20 // -20 is controlling for open door
    ); 
    line(endDoorX, door_hypothenous_coords(endDoorX), endDoorX+10, door_hypothenous_coords(endDoorX+10));
    // under span
    //line(
  }
}
