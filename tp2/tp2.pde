//variables
int pantalla;
int tiempoinicio;
int contador;
int tiemposalida;
boolean botonapretado;

//vriables de los efectos
float ysubida;
float ytextop1;
float xentrada;
float xtextop2;
float escalaimgp3;
float transparenciaparrafo;
float ylogop4;
float medidalogo;
float opacidadfondonegro;
float pantallanegra;

//imagen y la fuente
PImage imgportada, img2, img3, img4, img5, img6, imglogo;
PFont mifuente;

void setup() {
  size(640, 480);
  mifuente = loadFont("Arial-BoldMT-20.vlw");
  textFont(mifuente); 
  imgportada = loadImage("imagenportada.jpg"); 
  img2 = loadImage("imagen2.jpg"); 
  img3 = loadImage("imagen3.jpg"); 
  img4 = loadImage("imagen4.jpg"); 
  img5 = loadImage("imagen5.jpg"); 
  img6 = loadImage("imagen6.jpg"); 
  imglogo = loadImage("logo.png"); 
  pantalla = 0;
  tiempoinicio = frameCount; 
  botonapretado = false;
  pantallanegra = 0;
}

void draw() {
  contador = frameCount - tiempoinicio;
  background(0); 
  textSize(20); 

  if(pantalla == 0) {
    inicio(); 
  } else if(pantalla == 1) {
    pantalla1(); 
  } else if(pantalla == 2) {
    pantalla2();
  } else if(pantalla == 3) {
    pantalla3(); 
  } else if(pantalla == 4) {
    pantallafinal(); 
  }
}

void inicio() {
  image(imgportada, 0, 0, 640, 480);
  
  if(contador < 120) {
    medidalogo = map(contador, 0, 120, 0, 250);
  } else {
    medidalogo = 250;
  }
  
  float altologo = (medidalogo * imglogo.height) / imglogo.width;
  float poslogox = 320 - medidalogo/2;
  float poslogoy = 130 - altologo/2;
  
  image(imglogo, poslogox, poslogoy, medidalogo, altologo);
  
  fill(0, 150); 
  stroke(200, 0, 0); 
  strokeWeight(2);
  rect(210, 395, 220, 50, 10);
  fill(255); 
  noStroke();
  text("Comenzar Aventura", 235, 425);
  
  if(botonapretado == true) {
    int contadorsalida = frameCount - tiemposalida;
    if(contadorsalida < 60) {
      pantallanegra = map(contadorsalida, 0, 60, 0, 255);
    } else {
      pantallanegra = 255;
      avancepantalla(); 
    }
    fill(0, pantallanegra);
    rect(0, 0, 640, 480);
  }
}

void pantalla1() {
  if(contador < 120) {
    ysubida=map(contador, 0, 120, 480, 240);
    ytextop1=map(contador, 0, 120, -210, 25); 
  } else {
    if(contador <= 480) {
      ysubida = 240;
      ytextop1 = 25;
    } else {
      if(contador <= 600) {
        ysubida=map(contador, 480, 600, 240, 480);
        ytextop1=map(contador, 480, 600, 25, -210);
      } else {
        avancepantalla(); 
      }
    }
  }
  
  image(img2, 0, ysubida, 320, 240);
  image(img3, 320, ysubida, 320, 240);
  
  fill(180, 0, 0, 180); 
  noStroke(); 
  rect(15, ytextop1 - 15, 610, 220, 10); 
  fill(255); 
  text("Radiador Springs\n\nUn pequeño pueblo olvidado en la Ruta 66 donde la vida se toma con más calma y las carreras pasan a un segundo plano. Alli McQueen conoce a Mate, y esta improbable conexión transforma a McQueen que encuentra en una grúa oxidada el ancla que necesitaba para descubrir que el viaje es mucho más importante que la línea de meta.", 30, ytextop1, 580, 205); 
}

void pantalla2() {
  if(contador < 120) {
    xentrada = map(contador, 0, 120, 640, 0);
    xtextop2 = map(contador, 0, 120, -640, 30);
  } else {
    if(contador <= 480) {
      xentrada = 0;
      xtextop2 = 30;
    } else {
      if(contador <= 600) {
        xentrada = map(contador, 480, 600, 0, -640);
        xtextop2 = map(contador, 480, 600, 30, 740);
      } else {
        avancepantalla(); 
      }
    }
  }
  
  image(img4, xentrada, 240, 640, 240);
  
  fill(180, 0, 0, 180); 
  noStroke(); 
  rect(xtextop2 - 15, 10, 610, 220, 10);
  fill(255); 
  text("El mentor y el Aprendiz\n\nMás que una carrera, una lección de vida. Con el espectacular cañón de Ornament Valley de fondo, Doc Hudson guía a Rayo McQueen a través del polvo. El viejo maestro le demuestra al joven bólido que la verdadera grandeza y el control se forjan en la tierra, lejos de las luces y la fama de la Copa Pistón.", xtextop2, 20, 580, 200);
}

void pantalla3() {
  if(contador < 120) {
    escalaimgp3 = map(contador, 0, 120, 0, 1);
    transparenciaparrafo = 0;
  } else {
    if(contador < 180) {
      escalaimgp3 = 1;
      transparenciaparrafo = map(contador, 120, 180, 0, 255);
    } else {
      if(contador <= 480) {
        escalaimgp3 = 1;
        transparenciaparrafo = 255;
      } else {
        if(contador <= 600) {
          escalaimgp3=map(contador, 480, 600, 1, 0);
          transparenciaparrafo=map(contador, 480, 600, 255, 0);
        } else {
          avancepantalla(); 
        }
      }
    }
  }

  float anchoactual = 320 * escalaimgp3; 
  float altoactual = 480 * escalaimgp3;   
  float posimgx = 160 - anchoactual/2;
  float posimgy = 240 - altoactual/2;
  
  image(img5, posimgx, posimgy, anchoactual, altoactual);
  
  float transpfondounico = map(transparenciaparrafo, 0, 255, 0, 180);
  
  fill(180, 0, 0, transpfondounico); 
  noStroke();
  rect(335, 40, 290, 300, 10);
  fill(255, transparenciaparrafo); 
  text("A por la Copa Piston!\n\nCon el motor afinado y la mente enfocada, Mcqueen sale a la pista y demuestra todo lo aprendido en el camino. Por supuesto todo su equipo de Radiador Springs lo acompaña desde los pits.", 345, 50, 270, 280);
}

void pantallafinal() {
  if(contador < 120) {
    opacidadfondonegro = map(contador, 0, 120, 255, 0); 
    ylogop4=map(contador, 0, 120, 580, 120);
  } else {
    opacidadfondonegro = 0;
    ylogop4 = 120;
  }
  
  image(img6, 0, 0, 640, 480);
  
  medidalogo = 250; 
  float altologo = (medidalogo * imglogo.height) / imglogo.width;
  float poslogox = 320 - medidalogo/2;
  float poslogoy = ylogop4 - altologo/2;
  
  image(imglogo, poslogox, poslogoy, medidalogo, altologo);
  
  fill(0, opacidadfondonegro);
  noStroke();
  rect(0, 0, 640, 480);
  
  fill(0, 150); 
  stroke(200, 0, 0); 
  strokeWeight(2);
  rect(210, 395, 220, 50, 10); 
  fill(255); 
  noStroke();
  text("REINICIAR", 270, 425);
}

void avancepantalla() {
  pantalla = pantalla + 1; 
  tiempoinicio = frameCount; 
}

//accion del boton

void mousePressed() { 
  if(pantalla == 0) {
    if(botonapretado == false) {
      if(mouseX > 215 && mouseX < 425) {
        if(mouseY > 390 && mouseY < 450) {
          botonapretado = true; 
          tiemposalida = frameCount;
        }
      }
    }
  } else {
    if(pantalla == 4) { 
      if(mouseX > 215 && mouseX < 425) {
        if(mouseY > 390 && mouseY < 450) {
          pantalla = 0;
          tiempoinicio = frameCount;
          botonapretado = false;
          pantallanegra = 0;
        }
      }
    }
  }
}
