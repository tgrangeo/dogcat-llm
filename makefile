# Nom de ton image
IMAGE_NAME = pytorch
TAG = dogcat-llm

# Construire l'image
build:
	docker build -t $(IMAGE_NAME):$(TAG) .

# Lancer le container avec GPU et bash
run:
	docker run --gpus all -it $(IMAGE_NAME):$(TAG) bash

# Lister les containers
ps:
	docker ps

# Supprimer tous les containers arrêtés
clean-containers:
	docker rm -f $$(docker ps -aq)

# Supprimer l'image
clean-image:
	docker rmi $(IMAGE_NAME):$(TAG)

# Tout nettoyer
clean: clean-containers clean-image

# Supprimer tout ce qui n'est pas utilisé (images, containers, volumes, réseaux)
prune:
	docker system prune -af --volumes
