int counter=0;
int diceOne=0;
int diceTwo=0;
int D=15;
int playerX=350;
int playerY=450;
void setup() {
  size(800, 800);
  textSize(22);
  rectMode(CENTER);
}
void draw() {
  background(0, 219, 255);
  if (diceOne!=0) {
    sortDice();
    fill(1);
    text(diceOne, 345, 400);
    text(diceTwo, 445, 400);
    text("Counter "+counter, 100, 100);
  }
  switch(diceOne) {
  case 1:
    sideOne(playerX, playerY);
    break;
  case 2:
    sideTwo(playerX, playerY);
    break;
  case 3:
    sideThree(playerX, playerY);
    break;
  case 4:
    sideFour(playerX, playerY);
    break;
  case 5:
    sideFive(playerX, playerY);
    break;
  case 6:
    sideSix(playerX, playerY);
    break;
  default:
  }
  switch(diceTwo) {
  case 1:
    sideOne(playerX+100, playerY);
    break;
  case 2:
    sideTwo(playerX+100, playerY);
    break;
  case 3:
    sideThree(playerX+100, playerY);
    break;
  case 4:
    sideFour(playerX+100, playerY);
    break;
  case 5:
    sideFive(playerX+100, playerY);
    break;
  case 6:
    sideSix(playerX+100, playerY);
    break;
  default:
  }
}
void mouseReleased() {
  rollDice();
  counter++;
}
void rollDice() {
  diceOne=(int)random(1, 7);
  diceTwo=(int)random(1, 7);
}
void sortDice() {
  if (diceOne<diceTwo) {
    int tempDice=diceOne;
    diceOne=diceTwo;
    diceTwo=tempDice;
  }
}
float calcPercent(int number) {
  float result;
  result=100*number/(counter*2);
  return result;
}
void sideOne(int x, int y) {
  fill(255);
  rect(x, y, 80, 80, 28);
  fill(1);
  circle(x, y, D);
}
void sideTwo(int x, int y) {
  fill(255);
  rect(x, y, 80, 80, 28);
  fill(1);
  circle(x+20, y+20, D);
  circle(x-20, y-20, D);
}
void sideThree(int x, int y) {
  fill(255);
  rect(x, y, 80, 80, 28);
  fill(1);
  circle(x+20, y+20, D);
  circle(x-20, y-20, D);
  circle(x, y, D);
}
void sideFour(int x, int y) {
  fill(255);
  rect(x, y, 80, 80, 28);
  fill(1);
  circle(x+20, y+20, D);
  circle(x-20, y-20, D);
  circle(x+20, y-20, D);
  circle(x-20, y+20, D);
}
void sideFive(int x, int y) {
  fill(255);
  rect(x, y, 80, 80, 28);
  fill(1);
  circle(x+20, y+20, D);
  circle(x-20, y-20, D);
  circle(x+20, y-20, D);
  circle(x-20, y+20, D);
  circle(x, y, D);
}
void sideSix(int x, int y) {
  fill(255);
  rect(x, y, 80, 80, 28);
  fill(1);
  circle(x+20, y+20, D);
  circle(x-20, y-20, D);
  circle(x+20, y-20, D);
  circle(x-20, y+20, D);
  circle(x-20, y, D);
  circle(x+20, y, D);
}
