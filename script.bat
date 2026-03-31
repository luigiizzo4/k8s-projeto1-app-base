echo "Criando as imagens..."

docker build -t luigiizzo4/projeto-backend:1.0 backend/.
docker build -t luigiizzo4/projeto-database:1.0 database/.

echo "Imagens criadas com sucesso!"

docker push luigiizzo4/projeto-backend:1.0
docker push luigiizzo4/projeto-database:1.0

echo "Criando serviços no Kubernetes..."

kubectl apply -f ./services.yml

echo "Criando deployments no Kubernetes..."

kubectl apply -f ./deployment.yml