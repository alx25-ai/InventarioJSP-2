# Usamos una imagen oficial de Tomcat con JDK 21
FROM tomcat:10.1-jdk21

# Eliminamos las aplicaciones por defecto de Tomcat
RUN rm -rf /usr/local/tomcat/webapps/*

# Copiamos el contenido de tus páginas web al directorio raíz de Tomcat
COPY ["Web Pages/", "/usr/local/tomcat/webapps/ROOT/"]

# Copiamos las clases compiladas y servlets al directorio correcto de Tomcat
COPY ["build/web/WEB-INF/", "/usr/local/tomcat/webapps/ROOT/WEB-INF/"]

# Modificamos el server.xml para que escuche en el puerto dinámico de Render
CMD ["sh", "-c", "sed -i 's/port=\"8080\"/port=\"'\"$PORT\"'\"/g' /usr/local/tomcat/conf/server.xml && catalina.sh run"]
