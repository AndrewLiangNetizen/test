// The city "lot" that everything is placed on. It is always centred in the window.
// (This class was missing from the project, so the code never compiled.)
class city {
  float cityWidth;
  float cityHeight;

  city(float w, float h) {
    this.cityWidth = w;
    this.cityHeight = h;
  }

  float getLeft()   { return (width - cityWidth) / 2; }
  float getTop()    { return (height - cityHeight) / 2; }
  float getRight()  { return getLeft() + cityWidth; }
  float getBottom() { return getTop() + cityHeight; }

  void drawCity() {
    rectMode(CORNER);
    fill(214, 232, 207);   // light green "empty lot"
    stroke(0);
    strokeWeight(2);
    rect(getLeft(), getTop(), cityWidth, cityHeight);
  }
}
