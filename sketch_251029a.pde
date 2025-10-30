import processing.serial.*;
Serial myPort;

int ancho = 90;
int largo = 150;
int rectX, rectY;

// Estados
int E1 = 0;
int E2 = 0;
int L1 = 0;
int L2 = 0;

void setup() {
  size(640, 360);
  frameRate(30);
  rectX = width/8;
  rectY = height/8;

  // Cambiar índice si el puerto no es el [1]
  String portName = Serial.list()[1];
  myPort = new Serial(this, portName, 9600);
  myPort.bufferUntil('\n');

  textSize(30);
}

void draw() {
  background(255);
  
  // Etiquetas
  fill(0);
  text("Entradas", rectX+10, rectY-20);
  text("Salidas", rectX+10, rectY+180);
  text("E1", rectX+230, rectY-20);
  text("E2", rectX+430, rectY-20);
  text("L1", rectX+230, rectY+180);
  text("L2", rectX+470, rectY+180);
  
  // Fondos
  fill(200,222,253);
  stroke(0);
  rect(rectX, rectY, largo, ancho);
  rect(rectX, rectY+200, largo, ancho);
  
  // Entradas
  fill(E1 == 1 ? color(0,255,0) : color(255,0,0));
  rect(rectX+200, rectY, ancho, ancho);
  
  fill(E2 == 1 ? color(0,255,0) : color(255,0,0));
  rect(rectX+400, rectY, ancho, ancho);
  
  // Salidas
  fill(L1 == 1 ? color(0,255,0) : color(255,0,0));
  ellipse(rectX+240, rectY+240, ancho, ancho);
  
  fill(L2 == 1 ? color(0,255,0) : color(255,0,0));
  ellipse(rectX+480, rectY+240, ancho, ancho);
}

// --- Leer datos del Arduino ---
void serialEvent(Serial myPort) {
  String data = myPort.readStringUntil('\n');
  if (data != null) {
    data = trim(data);
    String[] valores = split(data, ',');
    if (valores.length == 4) {
      E1 = int(valores[0]);
      E2 = int(valores[1]);
      L1 = int(valores[2]);
      L2 = int(valores[3]);
    }
  }
}

// --- Click del mouse para activar salidas ---
void mousePressed() {
  // L1
  if (dist(mouseX, mouseY, rectX+240, rectY+240) < ancho/2) {
    L1 = 1 - L1;
    if (L1 == 1) myPort.write("L1ON\n");
    else myPort.write("L1OFF\n");
  }
  
  // L2
  if (dist(mouseX, mouseY, rectX+480, rectY+240) < ancho/2) {
    L2 = 1 - L2;
    if (L2 == 1) myPort.write("L2ON\n");
    else myPort.write("L2OFF\n");
  }
}
