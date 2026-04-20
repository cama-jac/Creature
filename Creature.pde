/*
    Description: N/A
    Author: Juan Camacho    
*/

//Creature variables
color BODY_COLOR2 = #FFFFFF;
color BODY_COLOR = #00BFFF;
int CREATURE_SIZE = 80;
int EYE_SIZE = 20;

float x,y;
float newX, newY;

float steps = 0.3;
float speed = 3*steps*steps - 2*steps*steps*steps;

void setup(){
    size(1000,600);

    x = width / 2;
    y = height / 2;
    newX = x;
    newY = y;
}

void draw(){
    background(80);


    //Creature Movement
    x = round(x + speed * (newX-x));
    y = round(y + speed * (newY-y));

    generateCreature(x, y);

}

void generateCreature(float xPos, float yPos){
    
    //Body
    strokeWeight(3);
    stroke(BODY_COLOR2);
    fill(BODY_COLOR);
    circle(xPos, yPos, CREATURE_SIZE);

    //Eyes
    noStroke();
    fill(BODY_COLOR2);
    circle(xPos-20,yPos,EYE_SIZE);
    circle(xPos+20,yPos,EYE_SIZE);
}

void mousePressed(){
    newX = mouseX;
    newY = mouseY;
}