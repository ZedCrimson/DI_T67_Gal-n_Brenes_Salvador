# GymFit (DI_T67) — Resumen de lo realizado

Documentación del empaquetado de **GymFit** (JavaFX 17+, Maven) a partir del trabajo completado en esta entrega.

## 1. JAR ejecutable
Se exportó el proyecto como JAR ejecutable mediante un Artifact de IntelliJ IDEA incluyendo las clases, los recursos FXML de `src/main/resources` (`gymfit.fxml`) y las dependencias necesarias, con `com.gymfit.Launcher` como clase principal.

- **Ruta del JAR:** `out\artifacts\DI_T67_Gal_n_Brenes_Salvador_jar\DI-T67_Gal-n_Brenes_Salvador.jar`
- **Validación realizada:** se comprobó la apertura de la ventana de la aplicación ejecutando:
  ```powershell
  java -jar out\artifacts\DI_T67_Gal_n_Brenes_Salvador_jar\DI-T67_Gal-n_Brenes_Salvador.jar
  ```

## 2. Firma digital
Se definió y preparó la firma del JAR con `jarsigner` usando un *keystore* PKCS#12 (`.p12`) y un alias local (`gymfit-alias`), manteniendo claves y contraseñas fuera del repositorio (en `%USERPROFILE%\.keystores\`) y protegidas en `.gitignore`.

- **Keystore:** almacén protegido por contraseña que guarda claves privadas y certificados.
- **Alias:** identificador dentro del *keystore* que apunta a un par de claves y certificado concreto.
- **`.SF`:** archivo dentro de `META-INF/` con los resúmenes (*hashes*) de las entradas del JAR para detectar alteraciones.
- **`.DSA`:** archivo dentro de `META-INF/` con la firma digital del `.SF` (y el certificado asociado) para verificar autoría e integridad.

```powershell
jarsigner -keystore "$env:USERPROFILE\.keystores\gymfit-keystore.p12" -storetype PKCS12 out\artifacts\DI_T67_Gal_n_Brenes_Salvador_jar\DI-T67_Gal-n_Brenes_Salvador.jar gymfit-alias
jarsigner -verify -verbose -certs out\artifacts\DI_T67_Gal_n_Brenes_Salvador_jar\DI-T67_Gal-n_Brenes_Salvador.jar
```

## 3. Ejecutable EXE con Launch4j
Se pautó la generación del envoltorio nativo en **Launch4j** (guardando el XML de configuración y revisando los fallos de compilación encontrados al construir el *wrapper*):

- Carpeta de salida prevista: `dist\windows\GymFit.exe`.
- JAR de entrada: `out\artifacts\DI_T67_Gal_n_Brenes_Salvador_jar\DI-T67_Gal-n_Brenes_Salvador.jar`.
- Configuración definida: icono (`.ico`), tipo **GUI** en *Header* y versión mínima en *JRE* (`17.0.0`).

## 4. Asistente de instalación con Inno Setup
Se preparó el guion `installer\GymFit.iss` y el archivo `installer\LICENSE.txt` para compilar el instalador en `dist\installer\GymFit-Setup-1.0.0.exe`:

- Copia `GymFit.exe`, el JAR y las librerías/recursos configurados a la carpeta de destino.
- Rellena los metadatos (`AppName`, `AppVersion`, `AppPublisher`).
- Instala por defecto en `Program Files` (`{autopf}\GymFit`) permitiendo elegir la ruta, mostrar `LICENSE.txt` y visualizar el progreso.

## 5. Paquete Linux (.deb)
Dado que el desarrollo se realizó en Windows, se documentó el procedimiento con `checkinstall` para ejecutar en Linux (empaquetando el JAR en `/opt/gymfit/` y el lanzador en `/usr/local/bin/gymfit` con `sudo checkinstall --type=debian --pkgname=gymfit --pkgversion=1.0.0 -y ./install.sh`), junto con los comandos de gestión:

| Acción | Comando |
| :--- | :--- |
| Instalar | `sudo dpkg -i gymfit_1.0.0-1_all.deb` |
| Desinstalar | `sudo apt-get remove gymfit` |
| Limpiar | `sudo apt-get clean` |
| Purgar | `sudo apt-get purge gymfit` |