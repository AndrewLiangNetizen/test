class spaceManager {
  city targetCity;
  float gridSize;

  spaceManager(city c, float gridSize){
    this.targetCity = c;
    this.gridSize = gridSize;
  }

  boolean isInsideGrid (float x, float y, float w , float h){
    //finding the corners of the entire city to ensure the area is calculated correctly
    float cityLeft =  (width - targetCity.cityWidth) / 2.0;
    float cityTop = (height - targetCity.cityHeight) / 2.0;
    float cityRight = (cityLeft + targetCity.cityWidth);
    float cityBottom = (cityTop + targetCity.cityHeight);

    return (
      x >= cityLeft && //does the box pass the left
      y >= cityTop && //does the box pass the top
      (x+w) <= cityRight && // is the box passing the right
      (y+h) <= cityBottom // does the box pass the bottom
    );
  }

  // COLLISION DETECTION: true if the two installations' boxes overlap.
  // Boxes that only touch along an edge do NOT count as colliding.
  boolean collides(installations a, installations b){
    return (a.x < b.x + b.instWidth &&
            a.x + a.instWidth > b.x &&
            a.y < b.y + b.instHeight &&
            a.y + a.instHeight > b.y);
  }

  // main file calls it by this name too
  boolean hasColl(installations a, installations b){
    return collides(a, b);
  }

  float calculateRemainingArea(ArrayList<installations> list){
    float totalArea = targetCity.cityWidth * targetCity.cityHeight; 
    float usedArea = 0;

    for (int i =0; i < list.size(); i++){ //looks through every installation and adds their area to used area
      installations inst = list.get(i);
      usedArea += (inst.instWidth * inst.instHeight); 
    }
    float remainingArea = totalArea - usedArea; 

    if (remainingArea == 0) { //if they hit 0 remaining area (how?), just return 0
      return 0;
    }
    return remainingArea;
  }   
}    
