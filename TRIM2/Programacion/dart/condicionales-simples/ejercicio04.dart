
import 'dart:io';

void main(List<String> args) {

  /*
  Hacer un algoritmo que imprima el nombre de un artículo
  */

  // 1. DEFINICION VBLES

  String nombreArticulo;
  String teclado = "";
  int clave;
  double precioOriginal, precioDescuento, descuento, subtotal;

  // 2. ENTRADA ALG

  print("Cual es el nombre del articulo?");
  nombreArticulo = stdin.readLineSync() ?? "";

  print("Cual es el precio del articulo?");
  teclado = stdin.readLineSync() ?? "";
  precioOriginal = double.parse(teclado);

  print("Cual es la CLAVE?");
  teclado = stdin.readLineSync() ?? "";
  clave = int.parse(teclado);

  // 3. PROCESO

  descuento = 0.1; // clave = 1

  if (clave == 2) {
    descuento = 0.2;
  }

  subtotal = precioOriginal * descuento;
  precioDescuento = precioOriginal - subtotal;

  // 4. SALIDA

  print("El precio del articulo $nombreArticulo es: $precioDescuento");

}
