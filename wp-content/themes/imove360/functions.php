<?php
/**
 * iMove360 Theme functions and definitions
 */

if ( ! defined( 'ABSPATH' ) ) exit;

define( 'IMOVE360_VERSION', '1.0.0' );
define( 'IMOVE360_DIR', get_template_directory() );
define( 'IMOVE360_URI', get_template_directory_uri() );

/**
 * Theme setup
 */
function imove360_setup() {
	load_theme_textdomain( 'imove360', IMOVE360_DIR . '/languages' );

	add_theme_support( 'title-tag' );
	add_theme_support( 'post-thumbnails' );
	add_theme_support( 'html5', array( 'search-form', 'comment-form', 'comment-list', 'gallery', 'caption', 'style', 'script' ) );
	add_theme_support( 'custom-logo', array(
		'height'      => 60,
		'width'       => 220,
		'flex-height' => true,
		'flex-width'  => true,
	) );
	add_theme_support( 'automatic-feed-links' );
	add_theme_support( 'responsive-embeds' );
	add_theme_support( 'align-wide' );

	// Featured image sizes used across the site
	add_image_size( 'imove360-card', 500, 350, true );
	add_image_size( 'imove360-hero', 900, 700, true );
	add_image_size( 'imove360-blog', 400, 260, true );

	register_nav_menus( array(
		'primary' => __( 'Primary Menu', 'imove360' ),
		'footer'  => __( 'Footer Menu', 'imove360' ),
		'footer-features' => __( 'Footer Features Menu', 'imove360' ),
	) );
}
add_action( 'after_setup_theme', 'imove360_setup' );

/**
 * Enqueue styles & scripts
 */
function imove360_scripts() {
	wp_enqueue_style( 'imove360-google-fonts', 'https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&family=Inter:wght@400;500;600;700&display=swap', array(), null );

	// Use the file's last-modified time as the version string. This means the
	// browser/host cache/CDN automatically fetches the new file the instant
	// it changes on the server — no more manually bumping a version number
	// (and no more "I updated the code but don't see the change" mysteries).
	$style_file = IMOVE360_DIR . '/assets/css/style.css';
	$style_ver  = file_exists( $style_file ) ? filemtime( $style_file ) : IMOVE360_VERSION;
	wp_enqueue_style( 'imove360-style', IMOVE360_URI . '/assets/css/style.css', array(), $style_ver );

	$header_ver = file_exists( IMOVE360_DIR . '/style.css' ) ? filemtime( IMOVE360_DIR . '/style.css' ) : IMOVE360_VERSION;
	wp_enqueue_style( 'imove360-theme-header', get_stylesheet_uri(), array(), $header_ver );

	$js_file = IMOVE360_DIR . '/assets/js/main.js';
	$js_ver  = file_exists( $js_file ) ? filemtime( $js_file ) : IMOVE360_VERSION;
	wp_enqueue_script( 'imove360-main', IMOVE360_URI . '/assets/js/main.js', array(), $js_ver, true );

	if ( is_singular() && comments_open() && get_option( 'thread_comments' ) ) {
		wp_enqueue_script( 'comment-reply' );
	}

	// Pass dynamic color/customizer values to CSS as variables
	wp_add_inline_style( 'imove360-style', imove360_dynamic_css() );
}
add_action( 'wp_enqueue_scripts', 'imove360_scripts' );

/**
 * Widget areas
 */
function imove360_widgets_init() {
	register_sidebar( array(
		'name'          => __( 'Blog Sidebar', 'imove360' ),
		'id'            => 'blog-sidebar',
		'before_widget' => '<div class="widget %2$s">',
		'after_widget'  => '</div>',
		'before_title'  => '<h3 class="widget-title">',
		'after_title'   => '</h3>',
	) );
}
add_action( 'widgets_init', 'imove360_widgets_init' );

/**
 * Includes
 */
require IMOVE360_DIR . '/inc/customizer.php';
require IMOVE360_DIR . '/inc/custom-post-types.php';
require IMOVE360_DIR . '/inc/meta-boxes.php';
require IMOVE360_DIR . '/inc/template-tags.php';
require IMOVE360_DIR . '/inc/contact-form.php';
require IMOVE360_DIR . '/inc/theme-options-page.php';
require IMOVE360_DIR . '/inc/setup-wizard.php';

/**
 * Excerpt length / more
 */
add_filter( 'excerpt_length', function( $length ) { return 22; } );
add_filter( 'excerpt_more', function() { return '&hellip;'; } );

/**
 * Nicer fallback menu for admins if no menu is assigned yet
 */
function imove360_fallback_menu() {
	echo '<ul id="primary-menu">';
	echo '<li><a href="' . esc_url( home_url( '/' ) ) . '">Home</a></li>';
	echo '<li><a href="' . esc_url( home_url( '/about-us' ) ) . '">About Us</a></li>';
	echo '<li><a href="' . esc_url( home_url( '/features' ) ) . '">Features</a></li>';
	echo '<li><a href="' . esc_url( home_url( '/pricing' ) ) . '">Pricing</a></li>';
	echo '<li><a href="' . esc_url( home_url( '/blog' ) ) . '">Blog</a></li>';
	echo '<li><a href="' . esc_url( home_url( '/contact-us' ) ) . '">Contact Us</a></li>';
	echo '</ul>';
}
