Feature: Filtrar por cercanía (barrio/distrito)

  Scenario: Búsqueda por radio con permisos
    Given que concedí permisos de ubicación
    When configuro radio a 3 km y busco objetos
    Then obtengo resultados dentro del radio de 3 km

  Scenario: Ubicación manual si deniegas permisos
    Given que denegué permisos de ubicación
    When ingreso "San Juan de Lurigancho" como referencia y busco
    Then el sistema usa la referencia para calcular cercanía
