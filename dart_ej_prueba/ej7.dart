void main() {
  List<String> palabras = ['Flutter', 'Dart', 'Android', 'Aplicacion'];
  procesarCadenas(palabras, contarVocales);
}

void procesarCadenas(List palabras, Function(String p) contarVocales) {
  for (var p in palabras) {
    print("$p --> ${contarVocales(p)} vocales");
  }
}

int contarVocales(String p) {
  p = p.toLowerCase();
  int cont = 0;
  for (var i = 0; i < p.length; i++) {
    if (p[i] == 'a' ||
        p[i] == 'e' ||
        p[i] == 'i' ||
        p[i] == 'o' ||
        p[i] == 'u') {
      cont++;
    }
  }
  return cont;
}
