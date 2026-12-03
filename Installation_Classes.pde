class installations{
  float instWidth;
  float instHeight;
  float x;
  float y;
  int rotDeg;
  boolean isSelected;
  PImage img;
 
  installations(float x, float y, float instWidth, float instHeight, int rotations, boolean isSelect, PImage image){
    this.x = x;
    this.y = y;
    this.instWidth = instWidth;
    this.instHeight = instHeight;
    this.rotDeg = rotations;
    this.isSelected = isSelect;
    this.img = image;
  }
 
  void rotateInst(){
    rotDeg = (rotDeg + 90)%360;
    float centerX = x +  instWidth / 2;
    float centerY = y + instHeight /2;
    float tempNum = instWidth;
    instWidth = instHeight;
    instHeight = tempNum;
 
    x = centerX - instWidth / 2;
    y = centerY - instHeight / 2;   // FIX: was instWidth / 2
    keepInWalls(cityWalls);
  }
 
  void drawInstallations(){
    noFill();
    strokeWeight(0);
    pushMatrix();
    translate(x+ instWidth / 2, y + instHeight / 2);
    rotate(radians(rotDeg));
    imageMode(CENTER);
    if (rotDeg == 0 || rotDeg == 180){
      image(img, 0, 0, instWidth, instHeight);
    }
    else{
      image(img, 0, 0, instHeight, instWidth);
    }
   
    if (isSelected == true){   // black outline around the object being moved
      noFill();
      stroke(0);
      strokeWeight(1.5);
      rectMode(CENTER);
      if (rotDeg == 0 || rotDeg == 180){
        rect(0, 0, instWidth, instHeight);   // FIX: used to draw the image a second time
      }
      else{
        rect(0, 0, instHeight, instWidth);
      }
    }
    popMatrix();  
  }

  boolean isClicked(float mousex, float mousey) { // check if mouse is over an installation when clicked
    return (mousex > x && mousex < x + instWidth && mousey > y && mousey < y + instHeight);
  }
  
  void keepInWalls(city cityWalls) { // keeps installation in the city
    // left and top edge of city
    float cityX = (width - cityWalls.cityWidth) / 2;
    float cityY = (height - cityWalls.cityHeight) / 2;

    // constrain left and top edges 
    if (x < cityX){
      x = cityX;
    }
    if (y < cityY){
      y = cityY;
    }

    // constrain right and bottom edges
    if (x + instWidth > cityX + cityWalls.cityWidth){
      x = cityX + cityWalls.cityWidth - instWidth;
    }
    if (y + instHeight > cityY + cityWalls.cityHeight){
      y  = cityY + cityWalls.cityHeight - instHeight;
    }
  }
  
  // used while dragging (this method was missing)
  void moveTo(float nX, float nY) {
    this.x = nX;
    this.y = nY;
    keepInWalls(cityWalls);
  }

  void relocate(float nX, float nY) {
    this.x = nX;
    this.y = nY;
    keepInWalls(cityWalls);
  }
}
