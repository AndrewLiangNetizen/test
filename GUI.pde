/* =========================================================
 * GUI tab for OmarCity (G4P controls)
 *
 * Every control lives in createGUI(). Each control has a handler
 * further down named <controlName>_<event>. WORKING handlers are
 * marked [WORKS]. Handlers marked [TODO] are empty skeletons for the
 * group to fill in later.
 *
 * IMPORTANT: keep this tab separate from your other code. If a tool
 * regenerates/overwrites it, copy the whole file back in.
 * ========================================================= */

float budget = 100000;   // for the budget feature [TODO]
float totalCost = 0;     // for the cost tracker   [TODO]
float totalTime = 0;     // for the time tracker   [TODO]

public void createGUI(){
  G4P.messagesEnabled(false);
  G4P.setGlobalColorScheme(GCScheme.BLUE_SCHEME);
  G4P.setMouseOverEnabled(false);

  // ---------------- LEFT PANEL: objects ----------------
  titleLabel = new GLabel(this, 15, 8, 300, 34);
  titleLabel.setText("OmarCity");
  titleLabel.setTextAlign(GAlign.LEFT, GAlign.MIDDLE);
  titleLabel.setFont(new Font("Arial", Font.BOLD, 24));
  titleLabel.setOpaque(false);

  objectLabel = new GLabel(this, 15, 50, 300, 20);
  objectLabel.setText("OBJECTS");
  objectLabel.setTextAlign(GAlign.LEFT, GAlign.MIDDLE);
  objectLabel.setFont(new Font("Arial", Font.BOLD, 14));
  objectLabel.setOpaque(false);

  typeLabel = new GLabel(this, 15, 72, 300, 20);
  typeLabel.setText("Pick an object from the menu:");
  typeLabel.setTextAlign(GAlign.LEFT, GAlign.MIDDLE);
  typeLabel.setOpaque(false);

  addBtn = new GButton(this, 15, 130, 300, 28);
  addBtn.setText("Place Selected Object");
  addBtn.addEventHandler(this, "addBtn_click");

  widthLabel = new GLabel(this, 15, 168, 300, 20);
  widthLabel.setText("Object width (px)");
  widthLabel.setTextAlign(GAlign.LEFT, GAlign.MIDDLE);
  widthLabel.setOpaque(false);

  objWidthSlider = new GCustomSlider(this, 15, 188, 300, 40, "grey_blue");
  objWidthSlider.setShowValue(true);
  objWidthSlider.setLimits(100, 5, 300);
  objWidthSlider.setNumberFormat(G4P.INTEGER, 0);
  objWidthSlider.setOpaque(false);
  objWidthSlider.addEventHandler(this, "objWidthSlider_change");

  heightLabel = new GLabel(this, 15, 232, 300, 20);
  heightLabel.setText("Object height (px)");
  heightLabel.setTextAlign(GAlign.LEFT, GAlign.MIDDLE);
  heightLabel.setOpaque(false);

  objHeightSlider = new GCustomSlider(this, 15, 252, 300, 40, "grey_blue");
  objHeightSlider.setShowValue(true);
  objHeightSlider.setLimits(100, 5, 300);
  objHeightSlider.setNumberFormat(G4P.INTEGER, 0);
  objHeightSlider.setOpaque(false);
  objHeightSlider.addEventHandler(this, "objHeightSlider_change");

  rotateLeftBtn = new GButton(this, 15, 302, 145, 28);
  rotateLeftBtn.setText("Rotate Left");
  rotateLeftBtn.addEventHandler(this, "rotateLeftBtn_click");

  rotateRightBtn = new GButton(this, 170, 302, 145, 28);
  rotateRightBtn.setText("Rotate Right");
  rotateRightBtn.addEventHandler(this, "rotateRightBtn_click");

  deleteBtn = new GButton(this, 15, 340, 300, 28);
  deleteBtn.setText("Delete Object (then click it)");
  deleteBtn.addEventHandler(this, "deleteBtn_click");

  statusLabel = new GLabel(this, 15, 380, 300, 90);
  statusLabel.setText("Pick an object from the menu, then click inside the city.");
  statusLabel.setTextAlign(GAlign.LEFT, GAlign.TOP);
  statusLabel.setOpaque(false);

  spaceLabel = new GLabel(this, 15, 480, 300, 24);
  spaceLabel.setText("Space left: 100.0%");
  spaceLabel.setTextAlign(GAlign.LEFT, GAlign.MIDDLE);
  spaceLabel.setFont(new Font("Arial", Font.BOLD, 14));
  spaceLabel.setOpaque(false);

  // created last so the open menu draws on top of the controls below it
  itemDrop = new GDropList(this, 15, 94, 300, 110, 4, 10);
  itemDrop.setItems(itemNames, 0);
  itemDrop.addEventHandler(this, "itemDrop_click");

  // ---------------- RIGHT PANEL: city + project ----------------
  cityLabel = new GLabel(this, 960, 8, 300, 20);
  cityLabel.setText("CITY");
  cityLabel.setTextAlign(GAlign.LEFT, GAlign.MIDDLE);
  cityLabel.setFont(new Font("Arial", Font.BOLD, 14));
  cityLabel.setOpaque(false);

  cityWLabel = new GLabel(this, 960, 32, 300, 20);
  cityWLabel.setText("City width (px)");
  cityWLabel.setTextAlign(GAlign.LEFT, GAlign.MIDDLE);
  cityWLabel.setOpaque(false);

  cityWidthSlider = new GCustomSlider(this, 960, 52, 300, 40, "grey_blue");
  cityWidthSlider.setShowValue(true);
  cityWidthSlider.setLimits(cityX, 100, 600);   // max 600 so it never covers the side panels
  cityWidthSlider.setNumberFormat(G4P.INTEGER, 0);
  cityWidthSlider.setOpaque(false);
  cityWidthSlider.addEventHandler(this, "citySlider_change");

  cityHLabel = new GLabel(this, 960, 98, 300, 20);
  cityHLabel.setText("City height (px)");
  cityHLabel.setTextAlign(GAlign.LEFT, GAlign.MIDDLE);
  cityHLabel.setOpaque(false);

  cityHeightSlider = new GCustomSlider(this, 960, 118, 300, 40, "grey_blue");
  cityHeightSlider.setShowValue(true);
  cityHeightSlider.setLimits(cityY, 100, 700);
  cityHeightSlider.setNumberFormat(G4P.INTEGER, 0);
  cityHeightSlider.setOpaque(false);
  cityHeightSlider.addEventHandler(this, "citySlider_change");

  gridCheck = new GCheckbox(this, 960, 166, 300, 24);
  gridCheck.setText("Show grid");
  gridCheck.setSelected(true);
  gridCheck.setOpaque(false);
  gridCheck.addEventHandler(this, "gridCheck_clicked");

  projectLabel = new GLabel(this, 960, 206, 300, 20);
  projectLabel.setText("PROJECT");
  projectLabel.setTextAlign(GAlign.LEFT, GAlign.MIDDLE);
  projectLabel.setFont(new Font("Arial", Font.BOLD, 14));
  projectLabel.setOpaque(false);

  costLabel = new GLabel(this, 960, 230, 300, 20);
  costLabel.setText("Total cost: $0");
  costLabel.setTextAlign(GAlign.LEFT, GAlign.MIDDLE);
  costLabel.setOpaque(false);

  timeLabel = new GLabel(this, 960, 252, 300, 20);
  timeLabel.setText("Build time: 0 days");
  timeLabel.setTextAlign(GAlign.LEFT, GAlign.MIDDLE);
  timeLabel.setOpaque(false);

  budgetLabel = new GLabel(this, 960, 282, 300, 20);
  budgetLabel.setText("Budget: $100000");
  budgetLabel.setTextAlign(GAlign.LEFT, GAlign.MIDDLE);
  budgetLabel.setOpaque(false);

  budgetSlider = new GCustomSlider(this, 960, 302, 300, 40, "grey_blue");
  budgetSlider.setShowValue(true);
  budgetSlider.setLimits(100000, 0, 1000000);
  budgetSlider.setNumberFormat(G4P.INTEGER, 0);
  budgetSlider.setOpaque(false);
  budgetSlider.addEventHandler(this, "budgetSlider_change");

  checkStreetsBtn = new GButton(this, 960, 356, 300, 28);
  checkStreetsBtn.setText("Check Streets (drains/manholes)");
  checkStreetsBtn.addEventHandler(this, "checkStreetsBtn_click");

  demo1Btn = new GButton(this, 960, 394, 145, 28);
  demo1Btn.setText("Demo 1");
  demo1Btn.addEventHandler(this, "demo1Btn_click");

  demo2Btn = new GButton(this, 1115, 394, 145, 28);
  demo2Btn.setText("Demo 2");
  demo2Btn.addEventHandler(this, "demo2Btn_click");

  screenshotBtn = new GButton(this, 960, 432, 300, 28);
  screenshotBtn.setText("Screenshot");
  screenshotBtn.addEventHandler(this, "screenshotBtn_click");
}

// Anything that needs to run once after createGUI()
public void customGUI(){
}

// Shows a message in the status box (and the console)
void showMessage(String msg) {
  println(msg);
  if (statusLabel != null) {
    statusLabel.setText(msg);
  }
}

void updateSpaceLabel() {
  float remaining = calculateRemainingSpace();
  float pct = constrain((remaining / cityArea) * 100, 0, 100);
  spaceLabel.setText("Space left: " + nf(pct, 0, 1) + "%");
}

// =========================================================
//  HANDLERS THAT WORK
// =========================================================

// [WORKS] choosing something in the dropdown gets that object ready to place
public void itemDrop_click(GDropList source, GEvent event) {
  if (event != GEvent.SELECTED) return;
  int type = source.getSelectedIndex();
  objWidthSlider.setValue(itemW[type]);    // start from that object's normal size
  objHeightSlider.setValue(itemH[type]);
  armPlacement();
}

// [WORKS] button version, so the same item can be placed again
public void addBtn_click(GButton source, GEvent event) {
  if (event == GEvent.CLICKED) {
    armPlacement();
  }
}

// [WORKS] the width/height sliders change the object that is about to be placed
public void objWidthSlider_change(GCustomSlider source, GEvent event) {
  float w = max(tileSize, round(source.getValueF() / tileSize) * tileSize);  // snap to the 5px grid
  if (selectedInstallations != null) {
    selectedInstallations.instWidth = w;
  }
}

public void objHeightSlider_change(GCustomSlider source, GEvent event) {
  float h = max(tileSize, round(source.getValueF() / tileSize) * tileSize);
  if (selectedInstallations != null) {
    selectedInstallations.instHeight = h;
  }
}

// [WORKS] city size sliders (items that end up outside are removed when the mouse is released)
public void citySlider_change(GCustomSlider source, GEvent event) {
  cityWalls.cityWidth = round(cityWidthSlider.getValueF() / 10) * 10;    // multiples of 10 keep the city lined up with the 5px grid
  cityWalls.cityHeight = round(cityHeightSlider.getValueF() / 10) * 10;
}

// [WORKS] grid on/off
public void gridCheck_clicked(GCheckbox source, GEvent event) {
  drawGrid = source.isSelected();
}

// [WORKS] arm the delete tool, then click an installation in the city
public void deleteBtn_click(GButton source, GEvent event) {
  if (event != GEvent.CLICKED) return;
  isInstallationSelected = false;
  selectedInstallations = null;
  deleteInst = true;
  showMessage("Click an object in the city to delete it.");
}

// =========================================================
//  SKELETON HANDLERS (buttons/sliders exist, logic still to be written)
// =========================================================

// [TODO] rotate buttons -- intentionally not hooked up yet.
// Hint: the rotation code already exists as installations.rotateInst(); you need a
// way to remember which installation is selected after the mouse is released.
public void rotateLeftBtn_click(GButton source, GEvent event) {
  if (event != GEvent.CLICKED) return;
  showMessage("Rotate Left isn't built yet.");
}

public void rotateRightBtn_click(GButton source, GEvent event) {
  if (event != GEvent.CLICKED) return;
  showMessage("Rotate Right isn't built yet.");
}

// [TODO] cost & time tracker + budget: update totalCost / totalTime when objects are
// added/removed, then call costLabel.setText(...) and timeLabel.setText(...).
public void budgetSlider_change(GCustomSlider source, GEvent event) {
  budget = source.getValueF();
  budgetLabel.setText("Budget: $" + (int)budget);
  // TODO: compare totalCost with budget and warn the mayor if over.
}

// [TODO] street viability: look for manholes/drains on streets in instList.
public void checkStreetsBtn_click(GButton source, GEvent event) {
  if (event != GEvent.CLICKED) return;
  showMessage("Street check isn't built yet.");
}

// [TODO] demo buttons: fill instList with a premade city.
public void demo1Btn_click(GButton source, GEvent event) {
  if (event != GEvent.CLICKED) return;
  showMessage("Demo 1 isn't built yet.");
}

public void demo2Btn_click(GButton source, GEvent event) {
  if (event != GEvent.CLICKED) return;
  showMessage("Demo 2 isn't built yet.");
}

// [TODO] screenshot: e.g. get(left, top, w, h).save("city.png") using cityWalls.
public void screenshotBtn_click(GButton source, GEvent event) {
  if (event != GEvent.CLICKED) return;
  showMessage("Screenshot isn't built yet.");
}

// Variable declarations (G4P Builder style)
GLabel titleLabel, objectLabel, typeLabel, widthLabel, heightLabel, statusLabel, spaceLabel;
GLabel cityLabel, cityWLabel, cityHLabel, projectLabel, costLabel, timeLabel, budgetLabel;
GButton addBtn, rotateLeftBtn, rotateRightBtn, deleteBtn;
GButton checkStreetsBtn, demo1Btn, demo2Btn, screenshotBtn;
GCustomSlider objWidthSlider, objHeightSlider, cityWidthSlider, cityHeightSlider, budgetSlider;
GDropList itemDrop;
GCheckbox gridCheck;
