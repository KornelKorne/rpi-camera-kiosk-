# Raspberry Pi Camera Kiosk 

System bezobsługowego podglądu kamer IP na Raspberry Pi oparty na serwerze strumieni `go2rtc` oraz przeglądarce Chromium w trybie Kiosk.

## Funkcjonalności
- **Szybkie przełączanie:** Klawisze `A`, `B`, `C`, `D` (lub `1`, `2`, `3`, `4`) natychmiast zmieniają widok pełnoekranowy na wybraną kamerę.
- **Ochrona przed zapętleniem:** Zabezpieczenie przed wielokrotnym wciskaniem tego samego przycisku.
- **Automatyczny watchdog:** Serwer `go2rtc` działa jako usługa systemowa (`systemd`), a przeglądarka chroniona jest pętlą autorestartu.
- **Czyszczenie pamięci:** Strona automatycznie odświeża się co 6 godzin, zapobiegając wyciekom RAM.

## Struktura plików w repozytorium
- `kamery.html` – Główny odtwarzacz wideo z obsługą klawiatury i optymalizacją bufora.
- `start_kamery.sh` – Skrypt pętli czuwającej nad uruchomieniem Chromium.
- `go2rtc.service` – Konfiguracja usługi systemowej dla serwera strumieni.
