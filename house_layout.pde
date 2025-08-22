// house layout
int windowSizeX = 700;
int windowSizeY = 700;

float room_heigth = 500;
float room_width = 500;
  
float startX = (windowSizeX - room_width) / 2;
float startY = (windowSizeY - room_heigth) / 2;
float endX = windowSizeX - startX;
float endY = windowSizeY - startY;

float marginX = startX;
float marginY = startY;

void setup(){
  windowResize(windowSizeX, windowSizeY);
  background(255);
  noLoop();
  smooth();
}

void draw(){  
  // CREATE A WALLS
  // bottom walls
  Walls w = new Walls();
  w.createBottomSide();
  w.createRightSide();
  w.createTopSide();
  w.createLeftSide();
  
  
  // square bed
  Bed bed = new Bed(250, 245);
  float bedX = bed.topLeftBedX;
  float bedY = bed.topLeftBedY;
  ellipse(bedX, bedY, 3, 3);
  bed.create(bedX, bedY);
  
  // create a pillow
  Pillow pillow1 = new Pillow(100, 50);
  Pillow pillow2 = new Pillow(100, 50);
  
  float pillow1X = pillow1.topLeftBedX + 15;
  float pillow1Y = pillow1.topLeftBedY + 10;
  pillow1.create(pillow1X, pillow1Y);
  
  float pillow2X = pillow1X + pillow1.pillowWidth + 20;
  float pillow2Y = pillow1Y;
  pillow2.create(pillow2X, pillow2Y);
  
  // create a roll pillow
  Pillow roll1 = new Pillow(20, 100);
  float spanTopRoll = 20;
  float roll1X = (bed.topLeftBedX + bed.bedWidth)/2 + roll1.pillowWidth;
  float roll1Y = bed.topLeftBedY + pillow1.pillowHeight + spanTopRoll;
  roll1.create(roll1X, roll1Y);
  
  Pillow roll2 = new Pillow(20, 100);
  float roll2X = roll1X + roll1.pillowWidth + 10;
  float roll2Y = roll1Y;
  roll2.create(roll2X, roll2Y);
  
  // Study Desk
  
  // define desk object with initial value width, height = 100, 50
  Desk desk = new Desk(100, 50);
  float deskX = desk.dependenceX + 10;
  float deskY = desk.dependenceY + 10;
  desk.create(deskX, deskY);
  
  // // define window object with initial value width, height = 120, 20
  Window window = new Window(120, 5);
  
  // this calculate the start x, y coordinate of the window
  // dependenceX is the dependent point of window will be referenced to
  float windowX = window.dependenceX + 80;
  
  // because the line is sloping, using the topSlopeWallRight() 
  // to determine where the y coordinates to be placed based on windowX
  float windowY = window.topSlopeWallRight(windowX-50); // -50 is udjusting
  window.create(windowX, windowY);
  
  // door
  Door d1 = new Door();
  d1.create();
}

class Walls{
  int spanTopLeftSide = 150;
  
  // calculate the Y line by X as a input
  // the length of line Y will become slope from two points
  float topSlopeWallRight(float x){
    return (marginY) + (-0.04*x) + 20;
  }
  
  // calculate the Y line by X as a input
  // the length of line Y will become slope from two points
  float topSlopeWallLeft(float x){
    return marginY + (0.04*(x)) + 140;
  }
  
  void createBottomSide(){
    ellipse(startX, startY+100+(930-490), 3, 3);
    line(startX, endY, endX-70, endY);  
  }
  
  void createRightSide(){
    line(endX, startY, endX, endY-300);
    line(endX-10, endY-300, endX-10, endY-60);
    line(endX-10, endY-300, endX, endY-300);
  }
  
  void createTopSide(){
    beginShape();
    vertex(endX, startY);
    vertex((marginX + endX)/2, topSlopeWallRight((marginX + endX)/2));
    vertex((marginX + endX)/2, (startY+200) - 50);
    vertex(startX, topSlopeWallLeft(startX)); // -10 udjusting position
    endShape();
  }
  
  void createLeftSide(){
    line(startX, topSlopeWallLeft(startX), startX, endY);
  }
}

class Window extends Walls{
  float windowWidth, windowHeight, dependenceX, dependenceY;
  
  Window(float w, float h) {
    windowWidth = w;
    windowHeight = h;
    dependenceX = 250 + marginX;
    dependenceY = topSlopeWallRight(dependenceX);
  }
  
  void create(float x, float y){
    quad(
      x, y, x+windowWidth, topSlopeWallRight(x+windowWidth-75),
      x+windowWidth, topSlopeWallRight(x+windowWidth-80)+windowHeight, x, y+windowHeight
    );
  }
}

class Desk extends Walls{
   float dependenceX, dependenceY, deskWidth, deskHeight;
   
   Desk(float w, float h){
     deskWidth = w;
     deskHeight = h;
     dependenceX = 250 + marginX;
     dependenceY = topSlopeWallRight(dependenceX);
   }
   
   void create(float x, float y){
     quad(
       x, y, x+deskWidth, y,
       x+deskWidth, y+deskHeight, x, y+deskHeight
     );
   }
   
}

class Bed extends Walls{
  float bedLeftSpan, 
        bedTopSpan, topLeftBedX, 
        topLeftBedY, topRightBedX, 
        topRightBedY,bottomLeftBedX, 
        bottomLeftBedY,  bottomRightBedX, 
        bottomRightBedY, bedWidth, bedHeight;
  
  Bed(float bedW, float bedH){
    bedWidth = bedW;
    bedHeight = bedH;
    
    bedLeftSpan = 10;
    bedTopSpan = 10 + spanTopLeftSide; // 1spanTopLeftSide is the last Y poin from the startY
    topLeftBedX = startX+bedLeftSpan;
    topLeftBedY = startY+bedTopSpan;
    topRightBedX = (marginX + endX)/2 + 25;
    topRightBedY = startY+bedTopSpan;
    bottomLeftBedX = (marginX + endX)/2 + 25;
    bottomLeftBedY = endY-50;
    bottomRightBedX = startX+bedLeftSpan;
    bottomRightBedY =  endY-50;
  }

  void create(float x, float y){
    quad(
      x, y, x+bedWidth, y, 
      x+bedWidth, y+bedHeight, x, y+bedHeight
    );
  };
}

class Pillow extends Bed{
  float pillowWidth;
  float pillowHeight;
  
  Pillow(float w, float h){
    super(w, h);
    pillowWidth = w;
    pillowHeight = h;
  }
  
  @Override
  void create(float x, float y){
      quad(
        x, y, x+pillowWidth, y,
        x+pillowWidth, y+pillowHeight, x, y+pillowHeight
      );
    }
}

class Door {
  float startDoorX, endDoorX, doorWidth;
  
  float doorSlopeCoords(float x){
    // calculated from the lines formula
    return (marginX+marginY) + (-x + 930);
  }
  
  void create(){
    startDoorX = endX - 10;
    endDoorX = endX - 70;
    
    doorWidth = round(sqrt(sq( startDoorX - (startDoorX-20) ) + sq( (endDoorX+10) - endDoorX )));
    
    line(startDoorX, doorSlopeCoords(startDoorX), startDoorX-20, doorSlopeCoords(startDoorX-20));
    line(
      startDoorX-20, doorSlopeCoords(startDoorX-20), 
      endDoorX+10, doorSlopeCoords(startDoorX-20) + doorWidth - 20 // -20 is controlling for open door
    ); 
    line(endDoorX, doorSlopeCoords(endDoorX), endDoorX+10, doorSlopeCoords(endDoorX+10));
    // under span
    //line(
  }
}
