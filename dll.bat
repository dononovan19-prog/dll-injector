#include "pch.h"
#include <windows.h>
#include <iostream>

// Fonction qui s'exécute lors de l'injection
void StartLogic() {
    // Crée une console pour voir ce qui se passe
    AllocConsole();
    FILE* f;
    freopen_s(&f, "CONOUT$", "w", stdout);

    std::cout << "DLL Injectee avec succes !" << std::endl;
    std::cout << "Ceci est la base de ton projet." << std::endl;
}

BOOL APIENTRY DllMain( HMODULE hModule,
                       DWORD  ul_reason_for_call,
                       LPVOID lpReserved
                     )
{
    switch (ul_reason_for_call)
    {
    case DLL_PROCESS_ATTACH:
        // On lance notre logique dans un nouveau thread pour ne pas bloquer le programme
        CreateThread(NULL, 0, (LPTHREAD_START_ROUTINE)StartLogic, NULL, 0, NULL);
        break;
    case DLL_THREAD_ATTACH:
    case DLL_THREAD_DETACH:
    case DLL_PROCESS_DETACH:
        break;
    }
    return TRUE;
}