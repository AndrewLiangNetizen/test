import g4p_controls.*;
import java.awt.Font; // had to import built in java library since G4P has no built in title/label edits.


void setup(){
  surface.setVisible(false); //removes that annoying tiny window processing makes
  size(1280,720);
  createGUI();
  
    MainProgram.setVisible(false);

  //this is ONLY for Start Window
  MainTitle.setFont(new Font("SansSerif", Font.BOLD, 200)); // sets font to SanSerif and Sets fontSize to 200, change by chaning the final value.
  StartButton.setFont(new Font("SansSerif", Font.BOLD, 30));
  DemoButton.setFont(new Font("SansSerif", Font.BOLD, 30));

}


void draw(){
  noLoop();

}
