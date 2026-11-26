
import 'dart:io';

void main(List<String> args) {

  /*
  El jefe de un almacén de ropa ofrece una promoción:
  Si el cliente compra 3 o más trajes, recibe un descuento del 17%.
  De lo contrario, paga el precio normal.
  */

  // 1. DEFINICION

  int cantTrajes;
  double precioTotal, descuento, precioUnidad, subtotal;
  String traje, teclado;

  // 2. ENTRADA

  print("Ingrese el modelo del traje");
  traje = stdin.readLineSync() ?? "";

  print("Ingrese el valor del traje");
  teclado = stdin.readLineSync() ?? "";
  precioUnidad = double.parse(teclado);

  print("Ingrese la cantidad de trajes");
  teclado = stdin.readLineSync() ?? "";
  cantTrajes = int.parse(teclado);

  // 3. PROCESO

  subtotal = cantTrajes * precioUnidad;

  descuento = 0;

  if (cantTrajes >= 3) {
    descuento = subtotal * 0.17;
  }

  precioTotal = subtotal - descuento;

  // 4. SALIDA

  print("Modelo del traje: $traje");
  print("El precio total de la compra es: $precioTotal");
  print("Se aplico el descuento de: $descuento");

}
