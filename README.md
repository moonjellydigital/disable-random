# Disable Random

A WordPress must-use plugin that disables the [`/random/` endpoint](https://make.wordpress.org/core/2026/11/05/your-content-is-going-to-get-more-random/) in core versions 7.2 and newer. The plugin does nothing on older versions. This plugin fully disables the feature on a single site or multisite network; it does not give users options to configure the random endpoint or its permalinks.

## Using the Plugin

Install and activate the plugin by adding the `disable-random.php` file located in this repo's `src/` directory to your `wp-content/mu-plugins` directory.

If the plugin is installed after the site upgrades to WordPress 7.2 or newer, you will need to flush the permalinks to get `yoursite.com/random/` to 404.

For general information on using must-use plugins see [Must-Use Plugins](https://developer.wordpress.org/advanced-administration/plugins/mu-plugins/) in the Advanced Administration Handbook on WordPress.org.

## Development

This repo uses [wp-env](https://developer.wordpress.org/block-editor/reference-guides/packages/packages-env/).

### Requirements

Your environment will need the following installed:

- [Node.js](https://nodejs.org/en/download) version 24 or later with npm. If you use `nvm` and your `.bashrc` is not configured to automatically switch versions, run `nvm use` inside the repo directory to pick the version from `.nvmrc`.
- [Docker Desktop](https://docs.docker.com/desktop/), [Docker CE](https://docs.docker.com/engine/install/), or another Docker-compatible daemon.
- [Composer](https://getcomposer.org/doc/00-intro.md#introduction).
- Bash to run the tests. Bash is the default shell on Linux and WSL (Windows Subsystem for Linux). On MacOS, you can install Bash with Homebrew by running `brew install bash`.

### First-time Setup

```sh
composer install
npm install
npm run env:setup
```

This installs dependencies, starts WordPress, and adds the Disable Random plugin to the `wp-content/mu-plugins` directory.

- Site location: <http://localhost:8888>
- Admin location: <http://localhost:8888/wp-admin>
- Admin username: `admin`
- Admin password: `password`

### `npm` Scripts

| Command                | Description                                        |
|------------------------|----------------------------------------------------|
| `npm run env:setup`    | Set up environment for the first time              |
| `npm run env:start`    | Start the existing environment                     |
| `npm run env:status`   | Show environment status and ports                  |
| `npm run env:stop`     | Stop the existing environment without deleting it  |
| `npm run env:reset`    | Reset database (run `npm run env:setup` afterward) |
| `npm run lint:php`     | Runs phpcs without auto-fixing errors              |
| `npm run lint:php:fix` | Runs phpcs with auto-fix                           |
| `npm run test`         | Run the test script                                |

### Debugging and Logging

Debugging and script debugging are on. PHP notices, warnings, and errors can be viewed in `wp-content/debug.log`. To tail `debug.log`, run:

```sh
npm run env -- run cli tail -f wp-content/debug.log
```

## License

[GPL v3.0](./LICENSE)
