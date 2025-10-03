import processing.sound.*;

PImage[] nanaCat;
PImage[] sillyCat;
color[] pick;
String[] colors;
int numFrames1, f, p, mode, numFrames2;

color red= #FF0808;
color blue= #0A08FF;
color green= #08FF32;
color yellow= #FFDA08;
color brown= #624236;
color orange= #FF591C;

int laugh;
int g;
int timer;
int highScore;
boolean starter;


int i;
int e;
int r;
int score;
int lifes;
int scale;
SoundFile lose;
void setup() {
  highScore=0;
  laugh=0;
  lose = new SoundFile(this, "cat-laugh-meme-1.mp3");
  scale=0;
  starter=true;
  lifes=3;
  score=0;
  i=e=r=0;
  g=0;
  mode=1;
  timer=0;
  size(500, 500);
  numFrames1=50;
  numFrames2=11;
  nanaCat= new PImage[numFrames1];
  sillyCat= new PImage[numFrames2];
  pick= new color[6];
  colors= new String[6];
  pick[0] = blue;
  pick[1] = red;
  pick[2] = green;
  pick[3] = yellow;
  pick[4] = orange;
  pick[5] = brown;


  colors[0] = "Blue";
  colors[1] = "Red";
  colors[2] = "Green";
  colors[3] = "Yellow";
  colors[4] = "Orange";
  colors[5] = "Brown";



  sillyCat[0] =  loadImage("sillyCat/frame_00_delay-0.03s.gif");
  sillyCat[1] =  loadImage("sillyCat/frame_01_delay-0.07s.gif");
  sillyCat[2] =  loadImage("sillyCat/frame_02_delay-0.03s.gif");
  sillyCat[3] =  loadImage("sillyCat/frame_03_delay-0.07s.gif");
  sillyCat[4] =  loadImage("sillyCat/frame_04_delay-0.03s.gif");
  sillyCat[5] =  loadImage("sillyCat/frame_05_delay-0.07s.gif");
  sillyCat[6] =  loadImage("sillyCat/frame_06_delay-0.03s.gif");
  sillyCat[7] =  loadImage("sillyCat/frame_07_delay-0.07s.gif");
  sillyCat[8] =  loadImage("sillyCat/frame_08_delay-0.03s.gif");
  sillyCat[9] =  loadImage("sillyCat/frame_09_delay-0.07s.gif");
  sillyCat[10] =  loadImage("sillyCat/frame_10_delay-0.07s.gif");



  println("ba- ba- ball");
  int i=0;
  while (i<49) {
    nanaCat[i] = loadImage("banana cat dance/frame_"+i+"_delay-0.04s.gif");
    i++;
  }
}


void draw() {
  if (mode==1) {
    startScreen();
  }
  if (mode==2) {

    game();
    colorPicker();

    randomizer();
  }

  if (mode==3) {
    gameOver();
  }
  println(e);
  scale=timer-score/10;
}

void nanaCat() {
  image(nanaCat[f], 0, 0, 500, 500);
  f++;
  if (f==49) {
    f=0;
  }
}


void sillyCat() {
  image(sillyCat[p], 0, 0, 500, 500);
  p++;
  if (p==10) {
    p=0;
  }
}



void startScreen() {

  background(0);
  nanaCat();
  rectMode(CENTER);
  fill(green);
  stroke(blue);
  strokeWeight(10);
  rect(250, 350, 100, 50);
  fill(red);
  textAlign(CENTER);
  textSize(40);
  text("start", 250, 360);
}




void game() {
  if (starter==true) {
    rando();
    starter=false;
  }

  noStroke();

  fill(#766F48);

  rect(125, 250, 250, 500);
  fill(#D8C876);
  textSize(50);
  text("True", 100, 250);

  rect(375, 250, 250, 500);


  fill(#766F48);
  text("False", 400, 250);

  fill(0);
  textSize(20);
  text("Score: "+ score, 50, 50);
  text("Lifes: "+ lifes, 450, 50);

  if (lifes==0) {
    mode=3;
    lose.play();
  }
  if(score>highScore) {
   highScore=score; 
  }
}

void rando() {

  i=int(random(0, 6));
  e=int(random(1, 3));
  r=int(random(0, 6));
  while (r==i) {
    r=int(random(0, 6));
  }
  timer=0;
}

void randomizer() {
  if (timer>=120) {
    i=int(random(0, 6));
    e=int(random(1, 3));
    r=int(random(0, 6));
    while (r==i) {
      r=int(random(0, 6));
    }

   
    damage();
    timer=0;
  }
  timer=timer+1+score/10;
  scale=timer-score/10;
}



void colorPicker() {



  fill(pick[i]);
  textSize(10+scale/2);
  if (e==1) {
    text(colors[i], 250, 250);
  }

  if (e==2) {
    text(colors[r], 250, 250);
  }
}


void mouseClicked() {
  if (mode==2) {
    if (mouseX<250 && e==1) {
      score++;
      rando();
      timer=0;
    } else if (mouseX>250 && e==2) {
      score++;
      rando();
      timer=0;
    } else if (mouseX>250 && e==1) {
      rando();
      lifes--;
    } else if (mouseX<250 && e==2) {
      rando();
      lifes--;
    }
  }
  if (mouseX>200 && mouseX<300 && mouseY>325 && mouseY<375 && mode==3) {
    starter=true;
    mode=1;
    timer=-1;
  }
  if (mouseX>200 && mouseX<300 && mouseY>325 && mouseY<375 & mode==1) {
    mode=2;
    lifes=3;
  }
}


void gameOver() {
  background(0);
  sillyCat();
  fill(green);
  stroke(blue);
  strokeWeight(10);
  rect(250, 350, 100, 50);
  fill(red);
  textSize(40);
  text("Retry", 250, 360);
  text("High Score: "+ highScore, 250, 450);
  
  score=0;

  
}



void damage() {
  fill(red);
  rect(250, 250, 500, 500);
}
