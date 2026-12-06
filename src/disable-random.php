<?php
/**
 * Disable Random
 *
 * @package DisableRandom
 *
 * Plugin Name:  Disable Random
 * Plugin URI:   https://github.com/moonjellydigital/disable-random
 * Description:  Disable random redirects feature in core versions 7.2+.
 * Version:      1.0.0
 * Author:       Camille Spain
 * Author URI:   https://camillespain.com
 * License:      GPL v3 only
 * License URI:  https://www.gnu.org/licenses/gpl-3.0.html
 * Requires PHP: 7.4
 */

add_filter( 'wp_enable_random_content_redirect', '__return_false' );
