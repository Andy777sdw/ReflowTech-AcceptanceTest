Feature: Generación y uso de QR por objeto

  Scenario: QR generado al publicar
    Given que publiqué un objeto
    When abro la ficha del objeto
    Then veo un QR único disponible para descargar

  Scenario: QR muestra estado del objeto
    Given que un objeto fue marcado como "intercambiado"
    When escaneo el QR o lo abro en la ficha
    Then el sistema muestra el estado "Intercambiado" y la historia del traspaso
