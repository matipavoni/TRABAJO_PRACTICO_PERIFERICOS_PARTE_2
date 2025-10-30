int e1 = 2;
int e2 = 3;
int l1 = 4;
int l2 = 5;

bool estadoL1 = LOW;
bool estadoL2 = LOW;

void setup() {
  pinMode(e1, INPUT_PULLUP);  // Pulsadores físicos
  pinMode(e2, INPUT_PULLUP);
  pinMode(l1, OUTPUT);
  pinMode(l2, OUTPUT);
  Serial.begin(9600);
}

void loop() {
  // --- Leer pulsadores ---
  int entrada1 = !digitalRead(e1); // invertimos por el pull-up
  int entrada2 = !digitalRead(e2);

  // --- Lógica del Ejercicio 3 ---
  // Si se presiona E1 → cambia L1
  if (entrada1 == 1) {
    estadoL1 = !estadoL1;
    digitalWrite(l1, estadoL1);
    delay(300); // antirrebote
  }

  // Si se presiona E2 → cambia L2
  if (entrada2 == 1) {
    estadoL2 = !estadoL2;
    digitalWrite(l2, estadoL2);
    delay(300);
  }

  // --- Enviar estado actual (Ejercicio 1 y 4) ---
  Serial.print(entrada1);
  Serial.print(",");
  Serial.print(entrada2);
  Serial.print(",");
  Serial.print(estadoL1);
  Serial.print(",");
  Serial.println(estadoL2);
  delay(150);

  // --- Leer comandos desde Processing (Ejercicio 2 y 4) ---
  if (Serial.available()) {
    String cmd = Serial.readStringUntil('\n');
    cmd.trim();

    if (cmd == "L1ON") estadoL1 = HIGH;
    else if (cmd == "L1OFF") estadoL1 = LOW;
    else if (cmd == "L2ON") estadoL2 = HIGH;
    else if (cmd == "L2OFF") estadoL2 = LOW;

    digitalWrite(l1, estadoL1);
    digitalWrite(l2, estadoL2);
  }
}
