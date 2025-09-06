FROM odoo:16.0

USER root

# Installation des dépendances système
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        build-essential \
        python3-dev \
        libxslt1-dev \
        libldap2-dev \
        libsasl2-dev \
        libssl-dev \
        python3-pip \
        && rm -rf /var/lib/apt/lists/*

# Installation des dépendances Python
COPY requirements.txt .
RUN pip3 install --no-cache-dir -r requirements.txt

# Copier les modules personnalisés
COPY ./custom-addons /mnt/extra-addons

# Configurer les permissions
RUN chown -R odoo: /mnt/extra-addons

USER odoo

# Exposer le port Odoo
EXPOSE 8069

# Point d'entrée personnalisé
COPY entrypoint.sh /
ENTRYPOINT ["/entrypoint.sh"]
CMD ["odoo"]