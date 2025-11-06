@echo off
setlocal enabledelayedexpansion

echo === Recorriendo todas las carpetas (recursivo) ===

for /r %%D in (.) do (
    if exist "%%D\*.html" (
        echo 📂 Procesando carpeta: %%D
        pushd "%%D"
        for %%F in (*.html) do (
            echo Ejecutando tidy en %%F ...
	    echo Ejecutando tidy en %%F ... >> reporte_tidy.txt
	    :: tidy -qe "%%F" 2>> reporte_tidy.txt
	    tidy -m -indent -wrap 0 -utf8 "%%F"
        )
        popd
    )
)

echo.
echo ✅ Proceso recursivo completado.
pause


