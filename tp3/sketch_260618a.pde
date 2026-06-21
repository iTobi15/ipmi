//https://youtu.be/48y7CWasirw

// variables globales
PImage img;

// tamaño de la ilusion
float tamx = 40; 
float tamy = 10;
float posx = 80;   
float posy = 90;  
float anchocentro = 240; 
float altocentro = 240;  
float angulo = 0;

// variables modificables
boolean mostrarcentro = true;
boolean invertir = false; 

void setup() {
  size(800, 400); 
  noStroke();
  noCursor(); 
  img = loadImage("05.png"); 
}

void draw() {
  background(200);
  image(img, 0, 0, 400, 400);
  
// blanco o negro
  if (mouseX > pmouseX) {
    invertir = true;  
  } else if (mouseX < pmouseX) {
    invertir = false; 
  }

// ilusion
  push(); 
  translate(400, 0); 
  
// genero el fondo de la ilusion
  creargrilla(0, 0, 400, 400, tamx, tamy, invertir, false);

// centro y movimiento
  if (mostrarcentro) {
    push();
    float centrox = posx + (anchocentro / 2);
    float centroy = posy + (altocentro / 2);
    translate(centrox, centroy);
    rotate(radians(angulo)); 
    
    creargrilla(-anchocentro / 2, -altocentro / 2, anchocentro, altocentro, tamy, tamx, invertir, true);
    
    pop();
  }
  pop();

// calculo velocidad
  float velmouse = dist(mouseX, mouseY, pmouseX, pmouseY);
  
// mapeo tamaño y velocidad
  float tamcursor = map(velmouse, 0, 50, 10, 45);
  
  if (tamcursor > 45) {
    tamcursor = 45;
  } else if (tamcursor < 10) {
    tamcursor = 10;
  }
  
  fill(0);
  circle(mouseX, mouseY, tamcursor);
}

void mousePressed() {
  mostrarcentro = false; 
}

void mouseReleased() {
  mostrarcentro = true;
}

void keyPressed() {
  if (key == 'a' || key == 'A') { angulo -= 2; }
  if (key == 'd' || key == 'D') { angulo += 2; }
  
  if (key == 'r' || key == 'R') {
    mostrarcentro = true;
    invertir = false;
    angulo = 0;
  }
}

//depende del color de la grilla del centro decide cambiar el fondo
void creargrilla(float iniciox, float inicioy, float totalancho, float totalalto, float wcelda, float hcelda, boolean inv, boolean escentro) {
  for (float y = inicioy; y < inicioy + totalalto; y += hcelda) {
    for (float x = iniciox; x + wcelda <= iniciox + totalancho; x += wcelda) {
      color c = definircolor(x, y, wcelda, hcelda, inv);
      
      if (escentro) {
        if (c == color(0)) {
          c = color(255); 
        } else {
          c = color(0);
        }
      }
      
      dibujarcelda(x, y, wcelda, hcelda, c);
    }
  }
}

//rectangulos ubicacion
void dibujarcelda(float x, float y, float w, float h, color c) {
  push();
  translate(x + w/2, y + h/2); 
  fill(c);
  rectMode(CENTER);            
  rect(0, 0, w, h);
  pop();
}

//define si el color es blanco o negro
color definircolor(float x, float y, float w, float h, boolean inv) {
  int col = int(x / w);
  int row = int(y / h);
  
  boolean esblanco = ((col + row) % 2 == 0);
  
  if (inv) {
    esblanco = !esblanco;
  }
  
  if (esblanco) {
    return color(255); 
  } else {
    return color(0);   
  }
}
