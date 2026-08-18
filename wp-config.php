<?php
define( 'WP_CACHE', true );

/**
 * The base configuration for WordPress
 *
 * The wp-config.php creation script uses this file during the installation.
 * You don't have to use the web site, you can copy this file to "wp-config.php"
 * and fill in the values.
 *
 * This file contains the following configurations:
 *
 * * Database settings
 * * Secret keys
 * * Database table prefix
 * * Localized language
 * * ABSPATH
 *
 * @link https://wordpress.org/support/article/editing-wp-config-php/
 *
 * @package WordPress
 */

// ** Database settings - You can get this info from your web host ** //
/** The name of the database for WordPress */
define( 'DB_NAME', 'u533806958_cDOXd' );

/** Database username */
define( 'DB_USER', 'u533806958_mKsqN' );

/** Database password */
define( 'DB_PASSWORD', 'hy1TArXSiF' );

/** Database hostname */
define( 'DB_HOST', '127.0.0.1' );

/** Database charset to use in creating database tables. */
define( 'DB_CHARSET', 'utf8' );

/** The database collate type. Don't change this if in doubt. */
define( 'DB_COLLATE', '' );

/**#@+
 * Authentication unique keys and salts.
 *
 * Change these to different unique phrases! You can generate these using
 * the {@link https://api.wordpress.org/secret-key/1.1/salt/ WordPress.org secret-key service}.
 *
 * You can change these at any point in time to invalidate all existing cookies.
 * This will force all users to have to log in again.
 *
 * @since 2.6.0
 */
define( 'AUTH_KEY',          'vY+gs+T@p<{m*rC0`:|_CdRGxk6H.Z;<O.-M>lpvNi F0xF@8PjL>WzkyFsj6jAR' );
define( 'SECURE_AUTH_KEY',   '+9}9x7mx[?*8x7 SbXJ*eJ{,0F+m/1(*{&nwYE8HnwK}~^13XpeP$OOMfB ^ZV3O' );
define( 'LOGGED_IN_KEY',     '7@ #/6^fhoH8+Z5<)k.Z[KV6H(@<Uj.;.O]5=[yqETknc;S<j,?;>WtG*0YtUI5 ' );
define( 'NONCE_KEY',         ')Kk.Knq+~GPe~!&n$ {.utlqbU+5zd{weKmv#8*W2z*3at[VCaWa<<6ZH`d)75C#' );
define( 'AUTH_SALT',         'E*Ty<-o`H:|.C[-DLUB<V]{,iaoc]7jWf}kAp4?]$YUW. $xr:7pnZ%K<$na7[6a' );
define( 'SECURE_AUTH_SALT',  'seWgr{^L:XiG&,=(jaL5]TPZW+Hqm%UiF!;k?eX#XJS=FK9|g9DuaKur.3y%S&uH' );
define( 'LOGGED_IN_SALT',    'g95m4`3/|zJ-3xRukYW(8y9(^D5SS@%$0-;.v<.tkvi(rwvm`u_[xs=!YwMtR{GR' );
define( 'NONCE_SALT',        '[e|eY^|ZntzJv9XfDOlwF&/#_-E^Mg=3Xu6q{ vVJ?oa;{O/lz|D&Ec_I-GZ>QQ|' );
define( 'WP_CACHE_KEY_SALT', 'JFI?{bcT:<O!G:y6{n Tqk/fa/A9op6YGA&h_4O.~VPv?@~.bBU&UQ;yoVR),htM' );


/**#@-*/

/**
 * WordPress database table prefix.
 *
 * You can have multiple installations in one database if you give each
 * a unique prefix. Only numbers, letters, and underscores please!
 */
$table_prefix = 'wp_';


/* Add any custom values between this line and the "stop editing" line. */



/**
 * For developers: WordPress debugging mode.
 *
 * Change this to true to enable the display of notices during development.
 * It is strongly recommended that plugin and theme developers use WP_DEBUG
 * in their development environments.
 *
 * For information on other constants that can be used for debugging,
 * visit the documentation.
 *
 * @link https://wordpress.org/support/article/debugging-in-wordpress/
 */
if ( ! defined( 'WP_DEBUG' ) ) {
	define( 'WP_DEBUG', false );
}

define( 'FS_METHOD', 'direct' );
define( 'COOKIEHASH', '526c865c235445f6801facb4dc16bc7d' );
define( 'WP_AUTO_UPDATE_CORE', 'minor' );
/* That's all, stop editing! Happy publishing. */

/** Absolute path to the WordPress directory. */
if ( ! defined( 'ABSPATH' ) ) {
	define( 'ABSPATH', __DIR__ . '/' );
}

/** Sets up WordPress vars and included files. */
require_once ABSPATH . 'wp-settings.php';
