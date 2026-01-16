# Orgullo de Albuquerque - Non E-Commerce

A modern, static website celebrating Hispanic heritage and pride in Albuquerque, New Mexico.

## Features

- Beautiful, responsive design with Southwestern color palette
- Hispanic heritage history and culture sections
- PayNow wallet donation support (no shopping cart)
- Lightweight nginx-based deployment
- Helm chart for Kubernetes deployment

## Quick Start

### Local Development

```bash
# Serve locally with Python
cd app
python -m http.server 8080

# Or with Docker
docker build -t non-e-commerce .
docker run -p 8080:80 non-e-commerce
```

### Kubernetes Deployment

```bash
# Deploy with Helm
helm install non-e-commerce ./helm \
  --namespace non-e-commerce \
  --create-namespace

# Or upgrade existing
helm upgrade non-e-commerce ./helm \
  --namespace non-e-commerce
```

## Configuration

Edit `helm/values.yaml` to configure:

- `ingress.hosts[0].host` - Your domain name
- `donation.walletAddress` - Your PayNow wallet address

## Project Structure

```
non-e-commerce/
├── app/
│   └── index.html          # Main static site
├── helm/
│   ├── Chart.yaml
│   ├── values.yaml
│   └── templates/
│       ├── _helpers.tpl
│       ├── deployment.yaml
│       ├── service.yaml
│       └── ingress.yaml
├── .github/
│   └── workflows/
│       └── ci-cd.yml       # GitHub Actions pipeline
├── Dockerfile
└── README.md
```

## Tech Stack

- HTML5/CSS3/JavaScript (vanilla)
- Nginx Alpine (container)
- Helm (Kubernetes packaging)
- GitHub Actions (CI/CD)

## Customization

### Update Wallet Address

Edit `app/index.html` and replace `YOUR-PAYNOW-WALLET-ADDRESS-HERE` with your actual wallet address.

### Change Colors

The color scheme uses CSS custom properties in `:root`. Edit these in `app/index.html`:

```css
:root {
    --terracotta: #C75B39;
    --turquoise: #40E0D0;
    --sunset-gold: #E8A83E;
    --desert-sand: #F4E4C9;
    --deep-earth: #3D2914;
    --sage: #9CAF88;
    --chile-red: #C41E3A;
}
```

## License

Made with amor in the Land of Enchantment.
