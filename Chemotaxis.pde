/* Global Variable Declarations */
  int BackgroundColor = 120; /* Color */
  int BacteriaCount = 8; /* Counts how much bacteria is in play */
  
  Bacteria[] Pac; /* Pac is now a Bacteria */

/* Global Variable Initializations */

void setup()
/* Sets up */

{
  size(700,400);
  strokeWeight(2);
  frameRate(120);
  background(BackgroundColor);

  /* Loops & Gives Bacteria to the Array */
  Pac = new Bacteria[BacteriaCount];
    for(int LoopCount = 0 ; LoopCount < Pac.length ; LoopCount++)
    {
      Pac[LoopCount] = new Bacteria();
    }
  
  ;
}

void draw() 
/* Sets up a draw loop */

{
  background(BackgroundColor);
  
  /* Loops & Gives Function to the Colony Array Bacteria */
  for(int LoopCount = 0 ; LoopCount < Pac.length ; LoopCount++)
  {
    Pac[LoopCount].Move();
    Pac[LoopCount].Show();
  }
}

class Bacteria
/* Sets up the X and Y */
{
  int BacteriaX, BacteriaY;
  
  Bacteria()
  {
    BacteriaX = 350;
    BacteriaY = 200;
  }
  
  void Move() 
  {

    // MouseTracking
    if(mouseX < BacteriaX)
    {
      BacteriaX += (int)(Math.random()*2)-1;
    } 
    else if (mouseX > BacteriaX) 
    {
      BacteriaX += (int)(Math.random()*2);
    }
    
    if(mouseY < BacteriaY)
    {
      BacteriaY += (int)(Math.random()*2)-1;
    } 
    else if (mouseY > BacteriaY) 
    {
      BacteriaY += (int)(Math.random()*2);
    }
    
  }
  void Show()
  {
    ellipse(BacteriaX,BacteriaY,20,20);
  }
}
