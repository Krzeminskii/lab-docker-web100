# Obraz bazowy z systemem Ubuntu w najnowszej wersji
FROM ubuntu:latest

LABEL author="Jan Krzemiński <s101605@pollub.edu.pl>"

# Aktualizacja pakietów i instalacja Apache2
# Połączenie poleceń w jednym RUN i wyczyszczenie cache'u, aby zmniejszyć liczbę warstw i rozmiar obrazu
RUN apt-get update && apt-get upgrade -y && \
    apt-get install -y apache2 && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*
# Skopiowanie pliku index.html do katalogu serwera
COPY index.html /var/www/html/index.html
# Wskazanie, że kontener będzie nasłuchiwał na porcie 80
EXPOSE 80
# Uruchomienie serwera Apache w trybie pierwszoplanowym, by kontener nie zakończył działania
CMD [ "apache2ctl","-D","FOREGROUND" ]