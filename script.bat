echo "Criando as imagens..."

docker build -t raonicorreia/projeto-backend:1.0 ./backend/.
docker build -t raonicorreia/projeto-database:1.0 ./database/.

echo "Realizando push das imagens..."

docker push raonicorreia/projeto-backend:1.0
docker push raonicorreia/projeto-database:1.0

echo "Criando serviços do cluster kubernetes..."

kubectl apply -f ./services.yml

echo "Criando deployments do cluster kubernetes..."

kubectl apply -f ./deployment.yml