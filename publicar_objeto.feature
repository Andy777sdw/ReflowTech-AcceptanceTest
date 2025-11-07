Feature: Publicar objeto en Mink'a

  Scenario: Publicación exitosa
    Given que estoy autenticado
    And completé los campos obligatorios del formulario de publicación
    And subí al menos una imagen
    When presiono "Publicar"
    Then el sistema muestra "Objeto publicado exitosamente"
    And el objeto aparece en mi lista de publicaciones

  Scenario: Falta la categoría
    Given que completé nombre y fotos pero omití la categoría
    When intento publicar
    Then el sistema muestra "Debes seleccionar una categoría"