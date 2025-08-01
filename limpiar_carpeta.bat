@echo off
pushd "C:\Users\juane\Downloads\temp" && (
    del /q /s *.*
    for /d %%i in (*) do rd /s /q "%%i"
    popd
    echo Contenido de la carpeta C:\Users\juane\Downloads\temp limpiado.
) || (
    echo Error: No se pudo acceder a la carpeta C:\Users\juane\Downloads\temp.
)
