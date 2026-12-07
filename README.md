<p align="center"><img src="docs/assets/banner.png" alt="robuust/laravel-cloud-frankenphp"></p>

# Laravel Cloud FrankenPHP

A base image for development and CI with FrankenPHP, PHP 8.5, Composer 2 and Node.js 26. Laravel Cloud uses its own managed image for deployments.

```dockerfile
FROM ghcr.io/robuust/laravel-cloud-frankenphp:php8.5-node26
```

The image copies the project's build context to `/app/user` and installs dependencies using Composer and the Yarn version declared by the project. Build from the project root with `composer.lock`, `yarn.lock`, and a `.dockerignore` that excludes credentials, installed dependencies and local build artifacts.

For browser-based acceptance tests, use the variant with Chromium, ChromeDriver, and the PostgreSQL client:

```dockerfile
FROM ghcr.io/robuust/laravel-cloud-frankenphp:php8.5-node26-test AS test
```

GitHub Actions publishes both variants for `linux/amd64` and `linux/arm64` when `main` changes.
