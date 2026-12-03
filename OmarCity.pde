import java.awt.Font; // had to import built in java library since G4P has no built in title/label edits.
import g4p_controls.*; // G4P library: install via Sketch > Import Library > Manage Libraries > "G4P"
import java.util.Iterator;

boolean deleteInst = false; 
boolean drawGrid = true; 
float cityX = 600; 
float cityY = 600; 
float cityArea; 
float rotDeg = 0; // Rotation angle
installations selected = null; 
float offsetX;
float offsetY;
float startX, startY; // where the selected installation was before it was dragged
ArrayList<installations> instList = new ArrayList<installations>();
city cityWalls = new city(cityX, cityY);
Grid grid = new Grid(true,5); 
spaceManager spaceMgr;   // (was called spaceManager(), the same name as its class)
boolean[][] occSpots; 
int columns, rows;
int tileSize = 5;
int gridX, gridY; 

boolean isInstallationSelected = false;  
installations selectedInstallations = null;  //
PImage streetImg, streetLightImg, treeImg, buildingImg;

// What the dropdown menu offers. Index order matches the dropdown.
String[] itemNames = {"Building", "Street", "Streetlight", "Tree"};
int[] itemW = {100, 200, 15, 30};   // default width of each item
int[] itemH = {100, 50, 15, 30};    // default height of each item


void setup(){
  size(1280,720);
  background(255);

  columns = width/ tileSize; 
  rows = height / tileSize;
  occSpots = new boolean [columns][rows];

  spaceMgr = new spaceManager(cityWalls, tileSize);
  loadImages();
  createGUI();      // GUI tab
  customGUI();      // GUI tab
  updateSpaceLabel();
}


void draw(){
  background(255);

  // side panels the GUI sits on (the city is centred between them)
  noStroke();
  fill(235);
  rectMode(CORNER);
  rect(0, 0, 335, height);
  rect(945, 0, width - 945, height);

  cityWalls.drawCity();
  
  if(drawGrid == true){
    grid.drawGrid();
  }
  
  for (int i = 0; i < instList.size(); i++){
    installations currInst = instList.get(i);
    currInst.drawInstallations();
  }

  // yellow box around anything that overlaps something else
  for (int i = 0; i < instList.size(); i++){
    installations currInst = instList.get(i);
    boolean hasCol = false; 
    for (int j = 0; j < instList.size(); j++){
      installations tempInst = instList.get(j);
      if (currInst != tempInst && spaceMgr.collides(currInst,tempInst)){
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

  // ghost preview of the object the user picked in the dropdown (red = doesn't fit)
  if (isInstallationSelected && selectedInstallations != null && overCity()) {
    float px = (mouseX / tileSize) * tileSize;
    float py = (mouseY / tileSize) * tileSize;
    float pw = selectedInstallations.instWidth;
    float ph = selectedInstallations.instHeight;
    imageMode(CORNER);
    if (isWithinWalls(px, py, pw, ph)) {
      tint(255, 150);
    } else {
      tint(255, 80, 80, 150);
    }
    image(selectedInstallations.img, px, py, pw, ph);
    noTint();
  }

  if (frameCount % 15 == 0) {
    updateSpaceLabel();
  }
}

void keyPressed(){
  if (key == 'r' && selected != null){
    selected.rotateInst();
  }
}

void mousePressed() {
  if (overCity() == false) {   // clicks on the side panels belong to the GUI
    return;
  }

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
      selectedInstallations = null;

      float remainingSpace = calculateRemainingSpace();
      float remainingPercentage = (remainingSpace / cityArea) * 100;
      
      if (remainingSpace < 30) {  
        showMessage("Sorry Mayor, we don't have enough space to make that! We only have " + nf(remainingPercentage, 0, 1) + "% of space left!");
      } else {
        showMessage("Placed! Pick another object, or press Place Selected Object to add another.");
      }
    }  
    else { 
      showMessage("Mx. Mayor, keep our cities infastructure within our city, please.");
    }
    return;   // a placement click shouldn't also grab/delete something underneath
  }

  for (int k = instList.size() - 1; k >= 0; k--) {
    installations currInst = instList.get(k);
    if (currInst.isClicked(mouseX, mouseY)) {
      if (deleteInst == true){
        instList.remove(k);
        deleteInst = false;
        showMessage("Object deleted.");
        break;
      }
      selected = currInst;
      selected.isSelected = true;
      startX = currInst.x;
      startY = currInst.y;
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
    int gridX = (int)(selected.x / tileSize);
    int gridY = (int)(selected.y / tileSize);
    gridX = constrain(gridX, 0, columns - 1);
    gridY = constrain(gridY, 0, rows - 1);
    selected.x = gridX * tileSize;
    selected.y = gridY * tileSize;
    boolean hasColl = false;
    for (int i = 0; i < instList.size(); i++) {
      installations tempInst = instList.get(i);
      if (tempInst != selected && spaceMgr.hasColl(selected, tempInst)) {
        hasColl = true;
        break;
      }
    }
    if (hasColl == true) {
      selected.x = startX;   // FIX: go back to where it was before the drag
      selected.y = startY;
      showMessage("You can't fit this here, it collides with your other installations.");
    }
    selected.isSelected = false;
  }
  selected = null;

  // if the city was shrunk, remove anything that no longer fits inside it
  int before = instList.size();
  searchOutsideWalls();
  if (instList.size() < before) {
    showMessage("The city got smaller, so " + (before - instList.size()) + " object(s) outside it were removed.");
  }
}

boolean overCity() {
  return mouseX >= cityWalls.getLeft() && mouseX <= cityWalls.getRight() &&
         mouseY >= cityWalls.getTop() && mouseY <= cityWalls.getBottom();
}

boolean isWithinWalls(float x, float y, float w, float h) {
  // FIX: this used to refer to a "room" from an old furniture project
  float cityL = (width - cityWalls.cityWidth) / 2;
  float cityR = cityL + cityWalls.cityWidth;
  float cityT = (height - cityWalls.cityHeight) / 2;
  float cityB = cityT + cityWalls.cityHeight;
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
    instArea += (i.instWidth / tileSize) * (i.instHeight / tileSize);   // FIX: used the city's width
  }
  
  // Empty space = total space - installation space
  return cityArea - instArea;
}

// ---------- dropdown -> object ----------

// Builds a new installation of the type picked in the dropdown
installations makeInstallation(int type, float w, float h) {
  PImage[] imgs = {buildingImg, streetImg, streetLightImg, treeImg};  // same order as itemNames
  return new installations(0, 0, w, h, 0, false, imgs[type]);
}

// Gets the picked object ready; the next click inside the city places it
void armPlacement() {
  deleteInst = false;
  int type = itemDrop.getSelectedIndex();
  selectedInstallations = makeInstallation(type, objWidthSlider.getValueI(), objHeightSlider.getValueI());
  isInstallationSelected = true;
  showMessage("Click inside the city to place the " + itemNames[type].toLowerCase() + ".");
}

// ---------- images ----------

void loadImages() {
  buildingImg = loadItemImage("building", color(150, 150, 165), "Building");
  streetImg = loadItemImage("road", color(70), "Road");
  streetLightImg = loadItemImage("streetlight", color(255, 215, 80), "Light");
  treeImg = loadItemImage("tree", color(60, 160, 70), "Tree");
}

// Processing can't load .svg files with loadImage(). Order tried:
//  1. data/<name>.png  (BEST: export your SVGs as PNG and drop them in the data folder)
//  2. data/<name>.svg  (drawn once into an image; masks/filters in SVGs may not show)
//  3. a coloured placeholder box so the program still runs
PImage loadItemImage(String base, color fallback, String label) {
  if (new File(dataPath(base + ".png")).exists()) {
    return loadImage(base + ".png");
  }
  if (new File(dataPath(base + ".svg")).exists()) {
    try {
      PShape sh = loadShape(base + ".svg");
      if (sh != null && sh.width > 0) {
        PGraphics pg = createGraphics(256, 256);
        pg.beginDraw();
        pg.shape(sh, 0, 0, 256, 256);
        pg.endDraw();
        return pg;
      }
    } catch (Exception e) {
      println("Couldn't read " + base + ".svg, using a placeholder instead.");
    }
  }
  PGraphics ph = createGraphics(128, 128);
  ph.beginDraw();
  ph.background(fallback);
  ph.fill(255);
  ph.textAlign(CENTER, CENTER);
  ph.textSize(22);
  ph.text(label, 64, 64);
  ph.endDraw();
  return ph;
}
