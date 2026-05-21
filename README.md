# Build l'image Docker
docker build -t my-python-app .

# Lance le conteneur en mappant le port 5000
docker run -p 5000:5000 my-python-app

# Vérifiez que Minikube est démarré 
minikube start

# Chargez l'image dans Minikube 
minikube image load my-python-app

# Vérifiez que l'image est disponible dans Minikube
minikube image ls

# Appliquez le manifest
kubectl apply -f pod-my-node-app.yaml

# Vérifiez que le Pod est en cours d'exécution  -> bug : le pod ne s'execute pas 
kubectl get pods

# Accédez au Pod (via port-forwarding)
kubectl port-forward my-node-app-pod 3000:3000