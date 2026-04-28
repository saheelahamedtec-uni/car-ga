PImage carImage;
int carLane = 1; // 0: Left, 1: Center, 2: Right
int[] lanes = {100, 200, 300}; // லேன்களின் X அச்சுகள்
int carY = 500;

float obsX, obsY, coinX, coinY, fuelX, fuelY;
float speed = 5;
int score = 0;
float fuel = 100; // எரிபொருள் அளவு
boolean gameOver = false;

void setup() {
  size(400, 600);
  
  carImage = loadImage ("car.jpg");
  carImage.resize(40,70);
  resetObstacle();
  resetCoin();
  resetFuel();
}

void draw() {
  if (!gameOver) {
    background(50);
    drawRoad();

    // 1. காரை வரைதல்
    fill(0, 150, 255);
    imageMode(CENTER);
    image(carImage,lanes[carLane],carY) ;

    // 2. தடைகள் (சிவப்பு)
    fill(255, 50, 50);
    rect(obsX, obsY, 45, 45);
    obsY += speed;

    // 3. காயின்கள் (மஞ்சள்)
    fill(255, 255, 0);
    ellipse(coinX, coinY, 25, 25);
    coinY += speed;

    // 4. எரிபொருள் (பச்சை)
    fill(50, 255, 50);
    rect(fuelX, fuelY, 20, 20);
    fuelY += speed;

    // லாஜிக் - தடைகளைத் தாண்டுதல்
    if (obsY > height) { resetObstacle(); score++; speed += 0.1; }
    if (coinY > height) resetCoin();
    if (fuelY > height) resetFuel();

    // எரிபொருள் குறைதல்
    fuel -= 0.1;
    if (fuel <= 0) gameOver = true;

    // மோதல் கண்டறிதல் (Collision)
    if (dist(lanes[carLane], carY, obsX, obsY) < 40) gameOver = true;
    if (dist(lanes[carLane], carY, coinX, coinY) < 35) { score += 10; resetCoin(); }
    if (dist(lanes[carLane], carY, fuelX, fuelY) < 35) { fuel = min(fuel + 30, 100); resetFuel(); }

    displayUI();
  } else {
    showGameOver();
  }
}

void drawRoad() {
  stroke(255, 150);
  strokeWeight(3);
  line(150, 0, 150, height); // லேன் கோடு 1
  line(250, 0, 250, height); // லேன் கோடு 2
}

void displayUI() {
  fill(255);
  textSize(18);
  text("Score: " + score, 20, 30);
  
  // Fuel Bar
  fill(200, 0, 0);
  rectMode(CORNER);
  rect(280, 20, 100, 15);
  fill(0, 255, 0);
  rect(280, 20, fuel, 15);
  fill(255);
  text("Fuel", 240, 33);
}

void keyPressed() {
  if (keyCode == LEFT && carLane > 0) carLane--;
  if (keyCode == RIGHT && carLane < 2) carLane++;
  if (gameOver && (key == 'r' || key == 'R')) restartGame();
}

void resetObstacle() { obsX = lanes[(int)random(3)]; obsY = -100; }
void resetCoin() { coinX = lanes[(int)random(3)]; coinY = -300; }
void resetFuel() { fuelX = lanes[(int)random(3)]; fuelY = -600; }

void showGameOver() {
  textAlign(CENTER);
  fill(255, 0, 0);
  textSize(40);
  text("GAME OVER", width/2, height/2);
  fill(255);
  textSize(20);
  text("Final Score: " + score, width/2, height/2 + 40);
  text("Press 'R' to Restart", width/2, height/2 + 80);
}

void restartGame() {
  score = 0; speed = 5; fuel = 100; carLane = 1; gameOver = false;
  resetObstacle(); resetCoin(); resetFuel();
}
