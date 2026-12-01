class city{
  float cityWidth;
  float cityHeight;
  ArrayList<installations> instList;
  boolean showGrid;
  boolean showBudget;
  boolean showOutlines;
 
 
  city(float w, float h){
    cityWidth = w;
    cityHeight = h;
    instList = new ArrayList<installations>();
    showGrid = true;
    showBudget = true;
    showOutlines = true;
  }
 
  void clearCity(){
    instList.clear();

  }
 
  void drawCity (){
  fill(175);
  rectMode(CORNER);
  rect((width - cityWidth)/2, (height - cityHeight)/2, cityWidth, cityHeight);
  if (showGrid == true){
    drawGrid();
    }
  }
 
  void resize(float newCityW, float newCityH){
    cityWidth = newCityW;
    cityHeight = newCityH;

  }
 
 
  void toggleGrid(){
  showGrid = !showGrid;
  }
 
 
   void drawGrid(){
    stroke (200);
    for (int i = 0; i < width; i+=10){
      line(i, 0, i, height);
    }
    for (int j = 0; j < height; j+= 10){
      line (0, j, width, j);
    }
  }
}
