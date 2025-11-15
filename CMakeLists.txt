cmake_minimum_required(VERSION 3.25)
project(SlkProjectWin CXX)

# Wymaganie C++20 (używamy C++20 ze względu na stabilność cross-kompilacji)
set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED True)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# Włącz FetchContent
include(FetchContent)

FetchContent_Declare(
        raylib
        GIT_REPOSITORY https://github.com/raysan5/raylib.git
        GIT_TAG master # Użyj master dla najnowszych zmian
)

# Włącz raylib w projekcie
FetchContent_MakeAvailable(raylib)

# Dodaj plik źródłowy
add_executable(app src/main.cpp)

# Nagłówki z include/ (jeśli masz tam swoje pliki nagłówkowe)
target_include_directories(app PRIVATE include)

# Linkuj z raylib
target_link_libraries(app PRIVATE raylib)

# Opcjonalnie: Ustawienie na Windows (tylko jeśli toolchain jest używany)
if (WIN32)
    # Ta właściwość ukrywa konsolę w Windows, jeśli kompilujemy GUI
    set_target_properties(app PROPERTIES
            WIN32_EXECUTABLE TRUE
    )
endif ()