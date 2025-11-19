FROM pytorch/pytorch:latest

# Packages que tu as installés à la main
RUN apt-get update && apt-get install -y \
    curl \
    git \
    vim \
    unzip \
    && rm -rf /var/lib/apt/lists/*

# Copie fichiers modifiés si besoin
COPY ./src/* /workspace
COPY kaggle.json /root/.kaggle/kaggle.json

RUN chmod +x /workspace/eval.py

# dataset
RUN pip install kaggle
RUN chmod 600 /root/.kaggle/kaggle.json
RUN kaggle datasets download -d bhavikjikadara/dog-and-cat-classification-dataset -p /workspace/data
RUN unzip /workspace/data/dog-and-cat-classification-dataset.zip -d /workspace/data && \
    rm /workspace/data/dog-and-cat-classification-dataset.zip

# Définir le working directory
WORKDIR /workspace

# Commande par défaut
CMD ["bash"]

