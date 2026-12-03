class Grid{
  boolean visible; //for gui
  float size;
 
  Grid(boolean v, float s) {
    this.visible = v;
    this.size = s;
  }
 
  // Draws the grid over the city only (not over the GUI panels)
  void drawGrid(){
    stroke(255, 0, 0, 90);
    strokeWeight(0.5);
    float left = cityWalls.getLeft();
    float top = cityWalls.getTop();
    for(int i = 0; i <= int(cityWalls.cityWidth / size); i++) {
      line(left + i*size, top, left + i*size, top + cityWalls.cityHeight);
    }
    for(int i = 0; i <= int(cityWalls.cityHeight / size); i++) {
      line(left, top + i*size, left + cityWalls.cityWidth, top + i*size);
    }
  }  
}
