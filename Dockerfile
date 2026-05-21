# Utilise une image officielle Python (version légère)
FROM python:3.11-slim

# Définit le répertoire de travail
WORKDIR /app

# Copie le fichier requirements.txt
COPY requirements.txt .

# Installe les dépendances
RUN pip install --no-cache-dir -r requirements.txt

# Copie le code source
COPY . .

# Expose le port 5000
EXPOSE 5000

# Commande pour démarrer l'application
CMD ["python", "app.py"]