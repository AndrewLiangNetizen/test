
import java.awt.Font; // had to import built in java library since G4P has no built in title/label edits.

boolean deleteInst = false; 
boolean drawGrid = true; 
float cityX = 600; 
float cityY = 600; 
float cityArea; 
float rotDeg = 0; // Rotation angle
installations selected = null; 
float offsetX;
float offsetY;
ArrayList<installations> instList = new ArrayList<installations>();
city cityWalls = new city(cityX, cityY);
Grid grid = new Grid(true,5); 
boolean[][] occSpots; 
int columns, rows;
int tileSize = 5;
int gridX, gridY; 

boolean isInstallationSelected = false;  
installations selectedInstallations = null;  //
PImage streetImg, streetLightImg, treeImg, buildingImg;


void setup(){
  surface.setVisible(false); //removes that annoying tiny window processing makes
  size(1280,720);
  background(255);

  columns = width/ tileSize; 
  rows = height / tileSize;
  occSpots = new boolean [columns][rows];
  
}


void draw(){
  background(255);
  cityWalls.drawCity();
  
  if(drawGrid == true){
   grid.drawGrid();
  }
  
  for (int i = 0; i < instList.size(); i++){
    installations currInst = instList.get(i);
    currInst.drawInstallations();
  }
  
  for (int i = 0; i < instList.size(); i++){
    installations currInst = instList.get(i);
    boolean hasCol = false; 
    for (int j = 0; j < instList.size(); j++){
      installations tempInst = instList.get(j);
      if (currInst != tempInst && spaceManager.collides(currInst,tempInst)){
        hasCol = true;
        break; 
      }
    }
    if (hasCol && currInst != selected){
      stroke(255,255,0);
      strokeWeight(2);
      noFill();
      rectMode(CORNER);
      rect(currInst.x, currInst.y, currInst.instWidth, currInst.instHeight);
    } 
   }
  }
  
  void keyPressed(){
    if (key == 'r' && selected != null){
      selected.rotateInst();
    }
  }
  void mousePressed() {
  int gridX = mouseX / tileSize;
  int gridY = mouseY / tileSize;
  
  float adjustX = gridX * tileSize;
  float adjustY = gridY * tileSize;

  if (isInstallationSelected == true) {
    float instW = selectedInstallations.instWidth;
    float instH = selectedInstallations.instHeight;
    
    if (isWithinWalls(adjustX, adjustY, instW, instH) == true) {
      selectedInstallations.x = adjustX;
      selectedInstallations.y = adjustY;
      instList.add(selectedInstallations);  
      isInstallationSelected = false;  
      

      float remainingSpace = calculateRemainingSpace();
      float remainingPercentage = (remainingSpace / cityArea) * 100;
      
      
      if (remainingSpace < 30) {  
        println("Sorry Mayor, we don't have enough space to make that! We only have " + nf(remainingPercentage, 0, 1) + "% of space left!");
      }    
    }  
    else { 
      println("Mx. Mayor, keep our cities infastructure within our city, please.");
    }
  }

  for (int k = instList.size() - 1; k >= 0; k--) {
    installations currInst = instList.get(k);
    if (currInst.isClicked(mouseX, mouseY)) {
      if (deleteInst == true){
        instList.remove(k);
        deleteInst = false;
        break;
      }
      selected = currInst;
      offsetX = mouseX - currInst.x;
      offsetY = mouseY - currInst.y;
      break;
    }
  }
 }
void mouseDragged() {
  if (selected != null) {
    selected.moveTo(mouseX - offsetX, mouseY - offsetY);
  }
}

void mouseReleased() {
  if (selected != null) {
    float OGX = selected.x;
    float OGY = selected.y;
    int gridX = (int)(selected.x / tileSize);
    int gridY = (int)(selected.y / tileSize);
    gridX = constrain(gridX, 0, columns - 1);
    gridY = constrain(gridY, 0, rows - 1);
    selected.x = gridX * tileSize;
    selected.y = gridY * tileSize;
    boolean hasColl = false;
    for (int i = 0; i < instList.size(); i++) {
      installations tempInst = instList.get(i);
      if (tempInst != selected && spaceManager.hasColl(selected, tempInst)) {
        hasColl = true;
        break;
      }
    }
    if (hasColl == true) {
      selected.x = OGX;
      selected.y = OGY;
      println("You can't fit this here, it collides with your other installations.");
    }
  }
  selected = null;
}

boolean isWithinWalls(float x, float y, float w, float h) {
  float cityL = (width - room.rwidth) / 2;
  float cityR = roomLeft + room.rwidth;
  float cityT = (height - room.rheight) / 2;
  float cityB = roomTop + room.rheight;
  return x >= cityL && y >= cityT && (x + w) <= cityR && (y + h) <= cityB;
}

void searchOutsideWalls() {
  Iterator<installations> it = instList.iterator();
  while (it.hasNext()) {
    installations currInst = it.next();
    if (!isWithinWalls(currInst.x, currInst.y, currInst.instWidth, currInst.instHeight)) {
      it.remove(); 
    }
  }
}

float calculateRemainingSpace() {
  cityArea = (cityWalls.cityWidth / tileSize) * (cityWalls.cityHeight/ tileSize);
  float instArea = 0;
  for (installations i : instList) {
    instArea += (cityWalls.cityWidth / tileSize) * (i.instHeight / tileSize);
  }
  
  // Empty space = total space - furniture space
  return cityArea - instArea;
}







  
  
