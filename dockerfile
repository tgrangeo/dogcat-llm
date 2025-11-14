FROM pytorch/pytorch:latest

# Packages que tu as installés à la main
RUN apt-get update && apt-get install -y \
    curl \
    git \
    vim \
    && rm -rf /var/lib/apt/lists/*

# Copie fichiers modifiés si besoin
# COPY ./chemin/local /chemin/dans/container

# Définir le working directory
WORKDIR /workspace

# Commande par défaut
CMD ["bash"]

