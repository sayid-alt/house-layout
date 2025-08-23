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
    
    for (float i = x+10; i < x + windowWidth; i = i+10){
      float e = -65; // for udjusting the point
      line(i, topSlopeWallRight(i+e), i, topSlopeWallRight(i+e) + windowHeight);
    }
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

class Mirror extends Walls{
  public float mirrorWidth, mirrorHeight, dependenceX, dependenceY;

  Mirror(float w, float h){
    mirrorWidth = w;
    mirrorHeight = h;
    dependenceX = 250 + marginX;
    dependenceY = topSlopeWallRight(dependenceX);
  }
  
  void create(float x, float y){
    quad(
      x, y+1, x+mirrorWidth, topSlopeWallRight(x+mirrorWidth)+1,
      x+mirrorWidth, topSlopeWallRight(x+mirrorWidth)+mirrorHeight, x, y+mirrorHeight
    );
    quad(
      x+2, y+1+2, x+mirrorWidth-2, topSlopeWallRight(x+mirrorWidth)+1+2,
      x+mirrorWidth-2, topSlopeWallRight(x+mirrorWidth)+mirrorHeight-2, x+2, y+mirrorHeight-2
    );
  }
}

class Television extends Walls{
  public float tvWidth, tvHeight, dependenceX, dependenceY;
  
  Television(float w, float h){
    tvWidth = w;
    tvHeight = h;
    
    dependenceX = endX - 10;
    dependenceY = endY - 300;
  }
  
  void create(float x, float y){
    rect(x, y, tvWidth, tvHeight);
    beginShape();
    vertex(dependenceX - 10, y + (tvHeight / 2));
    vertex(dependenceX - 40, y + (tvHeight / 2)- 20);
    endShape();
    
    beginShape();
    vertex(dependenceX - 10, y + (tvHeight / 2));
    vertex(dependenceX - 40, y + (tvHeight / 2) + 20);
    endShape();
  }
}

class Desk extends Walls{
   public float deskWidth, deskHeight;
   
   public float dependenceX = 250 + marginX;
   public float dependenceY = topSlopeWallRight(dependenceX);
   
   public float deskX = dependenceX + 10;
   public float deskY = dependenceY + 10;
   
   Desk(float w, float h){
     deskWidth = w;
     deskHeight = h;
   }
   
   void create(){
     float x = this.deskX;
     float y = this.deskY;
     quad(
       x, y, x+deskWidth, y,
       x+deskWidth, y+deskHeight, x, y+deskHeight
     );
   }
}

class Laptop extends Desk {
  float laptopWidth, laptopHeight;
  
  float laptopX = deskX + deskWidth;
  float laptopY = deskY + deskHeight;
  
  Laptop (float w, float h){
    super(w, h);
    laptopWidth = w;
    laptopHeight = h;
  }
  
  float[] screen(float x, float y) {
    rect(x, y, this.laptopWidth, this.laptopHeight);
    
    float screenDependency[] = {x, y+this.laptopHeight};
    return screenDependency;
  }
  
  void keyboard(float x, float y) {
    // create keyboard
    float keyboardOverflow = 2; // number overflow line to make an illusion of 2D keyboard
    quad(
      x, y, x + this.laptopWidth, y,
      x + this.laptopWidth + keyboardOverflow, y+this.laptopHeight, x - keyboardOverflow, y+this.laptopHeight
    );
  }
  
  void create() {
    // create a screen shape
    float screenDependency[] = this.screen(this.laptopX, this.laptopY);
    float keyboardX = screenDependency[0];
    float keyboardY = screenDependency[1];
    this.keyboard(keyboardX, keyboardY);
  }
}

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
  desk.create();
  
  // // define window object with initial value width, height = 120, 20
  Window window = new Window(120, 5);
  
  // this calculate the start x, y coordinate of the window
  // dependenceX is the dependent point of window will be referenced to
  float windowX = window.dependenceX + 80;
  
  // because the line is sloping, using the topSlopeWallRight() 
  // to determine where the y coordinates to be placed based on windowX
  float windowY = window.topSlopeWallRight(windowX-50); // -50 is udjusting
  window.create(windowX, windowY);
  
  // CREATE A MIRROR
  // declare mirror build object, with user-defined paramatere w, g = 30, 10
  Mirror mirror = new Mirror(30, 10);
  
  // define x, y point of mirror
  float mirrorX = mirror.dependenceX + 30;
  float mirrorY = mirror.topSlopeWallRight(mirrorX);
  
  // draw a mirror
  mirror.create(mirrorX, mirrorY);
  
  // CREATE A TV
  Television tv = new Television(10, 150);
  float tvX = tv.dependenceX-10;
  float tvY = tv.dependenceY + 20;
  tv.create(tvX, tvY);
  
  // CREATE LAPTOP
  Laptop laptop = new Laptop(30, 10);
  laptop.create();
  
  // door
  Door d1 = new Door();
  d1.create();
}
