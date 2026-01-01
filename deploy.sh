#!/bin/bash
set -e

# Déployer l'infrastructure
echo "🚀 Déploiement de l'infrastructure..."
cd terraform
terraform init -upgrade
#terraform destroy -auto-approve
terraform apply -auto-approve

# Récupérer les IPs
WEB_IP=$(terraform output -raw web_frontend_public_ip)
STREAMER_IP=$(terraform output -raw video_streamer_private_ip)
DOMAIN=$(terraform output -raw domain)

echo "🌐 Web IP: $WEB_IP"
echo "📹 Streamer IP: $STREAMER_IP"
echo "🌍 Domaine: $DOMAIN"

# Tester la résolution DNS
if nslookup "$DOMAIN" > /dev/null 2>&1; then
    USE_DOMAIN=true
    echo "✅ Résolution DNS OK"
else
    USE_DOMAIN=false
    echo "⚠️ DNS non résolu, on utilisera l'IP publique"
fi

# Configurer les serveurs
echo "⚙️ Configuration des serveurs..."
cd ..
eval "$(ssh-agent -s)"
pwd
# Add main key for web frontend access
EXTERNAL_KEY=$(find terraform -name "*external*.pem" -type f | head -1)
INTERNAL_KEY=$(find terraform -name "*internal*.pem" -type f | head -1)

# Find SSH keys
EXTERNAL_KEY=$(find terraform -name "*external*.pem" -type f | head -1)
INTERNAL_KEY=$(find terraform -name "*internal*.pem" -type f | head -1)

if [ -z "$EXTERNAL_KEY" ] || [ -z "$INTERNAL_KEY" ]; then
    echo "❌ Clés SSH non trouvées"
    echo "External key: $EXTERNAL_KEY"
    echo "Internal key: $INTERNAL_KEY"
    echo "🔍 Fichiers disponibles:"
    ls -la terraform/*.pem
    exit 1
fi

echo "🔑 Clé principale: $EXTERNAL_KEY"
echo "🔑 Clé interne: $INTERNAL_KEY"

# Add keys to SSH agent
ssh-add "$EXTERNAL_KEY"
ssh-add "$INTERNAL_KEY"

# Test SSH connectivity
echo "🔍 Test connectivité SSH..."
ssh -i "$EXTERNAL_KEY" -o ConnectTimeout=10 -o StrictHostKeyChecking=no ubuntu@$WEB_IP "echo 'Web frontend accessible'" || {
    echo "❌ Impossible de se connecter au web frontend"
    exit 1
}

# Déploiement frontend
echo "📦 Déploiement Web Frontend..."
ansible-playbook -i ansible/inventory.ini ansible/playbooks/web_frontend.yml

# Certificat SSL si domaine dispo
if [ "$USE_DOMAIN" = true ]; then
    echo "🔒 Déploiement certificat SSL..."
    ansible-playbook -i ansible/inventory.ini ansible/playbooks/deploy-certificate.yml
    echo "✅ HTTPS prêt: https://$DOMAIN"
else
    echo "⚠️ Certificat SSL non déployé (pas de domaine)"
    echo "➡️ Utilise plutôt: http://$WEB_IP"
fi

# Déploiement streamer
echo "📹 Déploiement Video Streamer..."
ansible-playbook -i ansible/inventory.ini ansible/playbooks/video_streamer.yml

echo "✅ HTTPS prêt: https://$DOMAIN"
echo "✅ Déploiement terminé !"
