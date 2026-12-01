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
  y = centerY - instWidth / 2;
  // lockInCity(city);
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
   
    if (isSelected == true){
      stroke(0);
      strokeWeight(1.5);
      rectMode(CENTER);
      if (rotDeg == 0 || rotDeg == 180){
        image(img, 0, 0, instWidth, instHeight);
        }
      else{
         image(img, 0, 0, instHeight, instWidth);
        }

    }
   popMatrix();
      
   
  }
}