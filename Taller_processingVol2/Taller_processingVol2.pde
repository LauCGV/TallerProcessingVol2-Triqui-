//Importar librerías
import controlP5.*;


//Declaración de variables globales
PFont fuente1;
PImage fondo;
PGraphics lienzo;
ControlP5 cp5;
Textfield nombreInput, edadInput;
String errorNombre = "";
String errorEdad = "";
int pantalla = 0;
int turno = 1; // 1 = X, 2 = O
int c1=0, c2=0, c3=0, c4=0, c5=0, c6=0, c7=0, c8=0, c9=0;
boolean fin = false, empezar = false;
String mensaje = "";
boolean nombreConfirmado = false;
String nombreGuardado = "";


void setup() {
  //size(1000,800); //Medidas exactas
  fullScreen(); //Pantalla completa
  background(#FCB0EC);
  //Cargar documentos
  fuente1 = createFont("CASTELLAR", 50);
  cp5 = new ControlP5(this);

  nombreInput = cp5.addTextfield("nombre")
    .setPosition(width*0.35, height*0.3)
    .setSize(int(width*0.3), 40)
    .setFont(createFont("Arial", 20))
    .setAutoClear(false)
    .setVisible(false);

  edadInput = cp5.addTextfield("edad")
    .setPosition(width*0.35, height*0.45)
    .setSize(int(width*0.3), 40)
    .setFont(createFont("Arial", 20))
    .setAutoClear(false)
    .setVisible(false);
  textAlign(CENTER, CENTER);
  textSize(50);
}

void draw() {
  if (pantalla == 0) {
    background(#FFA7EB);
    textFont(fuente1);
    text("Menú de opciones", width*0.3, height*0.2);
    fill(#FF0000);
    rect(width*0.35, height*0.5, width*0.1, height*0.1);
    fill(#FF0000);
    rect(width*0.55, height*0.5, width*0.1, height*0.1);
    nombreInput.setVisible(false);
    edadInput.setVisible(false);
  } else {
    if (pantalla ==1) {
      background(255);
      fill(255,0,0);
      rect(width*0.9, height*0.9, width*0.05, height*0.05);
      textSize(20);
      fill(0);
      text("Salir", width*0.93, height*0.93);
      fill(255,0,0);
      rect(width*0.9, height*0.8, width*0.05, height*0.05);
      fill(0);
      text("Empezar", width*0.93, height*0.83);
      // Dibujar líneas del tablero
      fill(0);
      strokeWeight(3);
      line(width*0.333, 0, width*0.333, height);
      line(width*0.666, 0, width*0.666, height);
      line(0, height*0.333, width, height*0.333);
      line(0, height*0.666, width, height*0.666);

      // Dibujar fichas X y O
      textSize(250);
      switch (c1) {
      case 1:
        text("X", width*0.15, height*0.15);
        break;
      case 2:
        text("O", width*0.15, height*0.15);
        break;
      }

      switch (c2) {
      case 1:
        text("X", width*0.5, height*0.15);
        break;
      case 2:
        text("O", width*0.5, height*0.15);
        break;
      }

      switch (c3) {
      case 1:
        text("X", width*0.85, height*0.15);
        break;
      case 2:
        text("O", width*0.85, height*0.15);
        break;
      }

      switch (c4) {
      case 1:
        text("X", width*0.15, height*0.5);
        break;
      case 2:
        text("O", width*0.15, height*0.5);
        break;
      }

      switch (c5) {
      case 1:
        text("X", width*0.5, height*0.5);
        break;
      case 2:
        text("O", width*0.5, height*0.5);
        break;
      }

      switch (c6) {
      case 1:
        text("X", width*0.85, height*0.5);
        break;
      case 2:
        text("O", width*0.85, height*0.5);
        break;
      }

      switch (c7) {
      case 1:
        text("X", width*0.15, height*0.85);
        break;
      case 2:
        text("O", width*0.15, height*0.85);
        break;
      }

      switch (c8) {
      case 1:
        text("X", width*0.5, height*0.85);
        break;
      case 2:
        text("O", width*0.5, height*0.85);
        break;
      }

      switch (c9) {
      case 1:
        text("X", width*0.85, height*0.85);
        break;
      case 2:
        text("O", width*0.85, height*0.85);
        break;
      }

      // Verificar ganador o empate
      if (fin == false) {
        if ((c1==turno && c2==turno && c3==turno) ||
          (c4==turno && c5==turno && c6==turno) ||
          (c7==turno && c8==turno && c9==turno) ||
          (c1==turno && c4==turno && c7==turno) ||
          (c2==turno && c5==turno && c8==turno) ||
          (c3==turno && c6==turno && c9==turno) ||
          (c1==turno && c5==turno && c9==turno) ||
          (c3==turno && c5==turno && c7==turno)) {
          fin = true;
          if (turno == 1) {
            mensaje = "¡Gana X!";
          } else {
            mensaje = "¡Gana O!";
          }
        } else {
          if (c1!=0 && c2!=0 && c3!=0 && c4!=0 && c5!=0 && c6!=0 && c7!=0 && c8!=0 && c9!=0) {
            fin = true;
            mensaje = "¡Empate!";
          }
        }
      }

      // Mostrar mensaje si terminó
      if (fin == true) {
        fill(0);
        rect(width*0.4, height*0.4, width*0.35, height*0.35);
        fill(255);
        textSize(50);
        text(mensaje, width*0.55, height*0.55);
      }
      nombreInput.setVisible(false);
      edadInput.setVisible(false);
    } else {
      if (pantalla == 2) {
        background(#A1D7EA);
        fill(0);
        rect(width*0.9, height*0.9, width*0.05, height*0.05);

        // Activar visibilidad de los inputs
        nombreInput.setVisible(true);
        edadInput.setVisible(true);

        fill(0);
        textSize(30);
        textAlign(LEFT);
        text("Nombre:", width*0.25, height*0.33);
        text("Edad:", width*0.25, height*0.48);

        // Verificar si hay errores
        String nombreTexto = nombreInput.getText();
        int edadTexto = int(edadInput.getText());

          fill(0);
          textSize(30);
          textAlign(CENTER);
          text("Hola, " + nombreTexto + ", tienes " + edadTexto + " años de edad.", width/2, height*0.7);
      }
    }
  }
}

void mouseClicked() {
  if (mouseX >= width*0.35 && mouseX <= width*0.35+width*0.1 && mouseY >= height*0.5 && mouseY <= height*0.5+height*0.1 && pantalla == 0) {
    pantalla = 1;
    c1 = 0;
    c2 = 0;
    c3 = 0;
    c4 = 0;
    c5 = 0;
    c6 = 0;
    c7 = 0;
    c8 = 0;
    c9 = 0;
    mensaje = "";
    fin = false;
    empezar = false;
  }
  if (mouseX >= width*0.55 && mouseX <= width*0.55+width*0.1 && mouseY >= height*0.5 && mouseY <= height*0.5+height*0.1 && pantalla == 0) {
    pantalla = 2;
  }
  if (mouseX >= width*0.9 && mouseX <= width*0.9+ width*0.05 && mouseY>= height*0.9 && mouseY <= height* 0.95 && (pantalla == 1 || pantalla == 2)) {
    pantalla = 0;
  }

  if (mouseX >= width*0.9 && mouseX <= width*0.9+ width*0.05 && mouseY>= height*0.8 && mouseY <= height* 0.85 ) {
    empezar = true;
    return;
  }

  if (fin == false && pantalla == 1 && empezar) {
    int columna = int(mouseX / (width / 3));
    int fila = int(mouseY / (height / 3));
    int pos = fila * 3 + columna + 1;

    switch(pos) {
    case 1:
      if (c1 == 0) {
        c1 = turno;
        if (turno == 1) {
          turno = 2;
        } else {
          turno = 1;
        }
      }
      break;

    case 2:
      if (c2 == 0) {
        c2 = turno;
        if (turno == 1) {
          turno = 2;
        } else {
          turno = 1;
        }
      }
      break;

    case 3:
      if (c3 == 0) {
        c3 = turno;
        if (turno == 1) {
          turno = 2;
        } else {
          turno = 1;
        }
      }
      break;

    case 4:
      if (c4 == 0) {
        c4 = turno;
        if (turno == 1) {
          turno = 2;
        } else {
          turno = 1;
        }
      }
      break;

    case 5:
      if (c5 == 0) {
        c5 = turno;
        if (turno == 1) {
          turno = 2;
        } else {
          turno = 1;
        }
      }
      break;

    case 6:
      if (c6 == 0) {
        c6 = turno;
        if (turno == 1) {
          turno = 2;
        } else {
          turno = 1;
        }
      }
      break;

    case 7:
      if (c7 == 0) {
        c7 = turno;
        if (turno == 1) {
          turno = 2;
        } else {
          turno = 1;
        }
      }
      break;

    case 8:
      if (c8 == 0) {
        c8 = turno;
        if (turno == 1) {
          turno = 2;
        } else {
          turno = 1;
        }
      }
      break;

    case 9:
      if (c9 == 0) {
        c9 = turno;
        if (turno == 1) {
          turno = 2;
        } else {
          turno = 1;
        }
      }
      break;
    }
  }
}
