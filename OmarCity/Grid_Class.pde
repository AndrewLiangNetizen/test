class Grid{
  boolean visible; //for gui
  float size;
 
  Grid(boolean v, float s) {
    this.visible = v;
    this.size = s;
  }
 
  void drawGrid(){
    stroke(255,0,0);
    strokeWeight(0.5);
    for(int i = 0; i <= int(width/size); i++) {
      line(i*size, 0, i*size, height);
    }
    for(int i = 0; i <= int(height/size); i++) {
      line(0, i*size, width, i*size);
    }
  }  
}
