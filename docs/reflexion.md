# Reflexión - Mis Finanzas

**Estudiante:** Jeremy Gutiérrez

En mi opinión, este proyecto fue una buena experiencia porque pude aprender más sobre cómo se desarrolla una aplicación móvil y cómo funciona el almacenamiento de datos. Aunque al principio algunas cosas se me hicieron un poco complicadas, mientras fui avanzando pude entender mejor cómo funcionaba cada parte de la aplicación.

Una de las cosas que aprendí fue la diferencia entre el estado de la interfaz y los datos persistentes. Por lo que entendí, el estado de la interfaz es básicamente lo que estamos viendo o utilizando en la aplicación en ese momento, como cuando cambiamos de mes o utilizamos algún filtro. En cambio, los datos persistentes son los que se quedan guardados aunque cerremos la aplicación. Para esto utilicé Hive, algo que me pareció bastante útil porque permite guardar la información sin tener que utilizar internet.

Para evitar errores con las cantidades, utilicé validaciones que no permiten ingresar números negativos, letras, cantidades en cero o más de dos decimales. También aprendí que guardar las cantidades en centavos ayuda a evitar errores en los cálculos. En cuanto a los movimientos duplicados, entendí que cada movimiento tiene su propio identificador y que al editarlo se debe modificar el mismo registro en vez de crear otro.

Uno de los problemas que tuve durante el proyecto fue cuando realicé las pruebas automatizadas. Me apareció un error relacionado con Hive porque no estaba inicializado correctamente para las pruebas. Tuve que modificar el código de las pruebas para utilizar un directorio temporal. Luego volví a ejecutar el comando `flutter test` y pude comprobar que las 13 pruebas pasaron correctamente. Aunque fue un poco complicado, me sirvió para aprender que no basta con que una aplicación funcione a simple vista, sino que también es importante realizar pruebas.

Si tuviera la oportunidad de seguir trabajando en esta aplicación, me gustaría añadir una opción para crear una cuenta y guardar una copia de seguridad en la nube. Pienso que sería bastante útil porque, si una persona pierde su celular o compra uno nuevo, podría recuperar su información. También mantendría la opción de utilizar la aplicación sin internet.

En general, considero que fue un proyecto que me ayudó a adquirir más experiencia en la programación móvil. Todavía tengo muchas cosas que aprender, pero me siento satisfecho con el resultado y con lo que pude aprender durante el proceso.