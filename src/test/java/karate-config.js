function fn() {
  var env = karate.env; // obtener la variable de entorno del sistema
  karate.log('karate.env system property was:', env);

  if (!env) {
    env = 'dev'; // entorno por defecto
  }

  var config = {
    env: env,
    baseUrl: 'https://restful-booker.herokuapp.com'
  }

  // Tiempos de espera globales
  karate.configure('connectTimeout', 5000);
  karate.configure('readTimeout', 5000);
  return config;
}