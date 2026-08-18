<?php
/**
 * Theme Customizer — global, site-wide settings.
 * Page-specific text/images live in per-page meta boxes (inc/meta-boxes.php)
 * so the client edits homepage content on the Home page, etc.
 */
if ( ! defined( 'ABSPATH' ) ) exit;

function imove360_customize_register( $wp_customize ) {

	/* ---------- COLORS ---------- */
	$wp_customize->add_section( 'imove360_colors', array(
		'title'    => __( 'Brand Colors', 'imove360' ),
		'priority' => 30,
	) );

	$color_fields = array(
		'color_primary'   => array( '#F5A623', 'Primary (Orange) — Buttons' ),
		'color_highlight' => array( '#A65E2E', 'Heading Highlight Text (e.g. brown accent words)' ),
		'color_dark'      => array( '#1B2233', 'Dark Navy' ),
		'color_dark2'     => array( '#2A3247', 'Dark Navy — Secondary' ),
		'color_text'      => array( '#5A6270', 'Body Text' ),
		'color_light_bg'  => array( '#FFF8EE', 'Light Section Background' ),
	);
	foreach ( $color_fields as $id => $data ) {
		$wp_customize->add_setting( $id, array( 'default' => $data[0], 'sanitize_callback' => 'sanitize_hex_color', 'transport' => 'postMessage' ) );
		$wp_customize->add_control( new WP_Customize_Color_Control( $wp_customize, $id, array(
			'label' => $data[1], 'section' => 'imove360_colors', 'settings' => $id,
		) ) );
	}

	/* ---------- HEADER TOP BAR ---------- */
	$wp_customize->add_section( 'imove360_header', array(
		'title'    => __( 'Header Settings', 'imove360' ),
		'priority' => 35,
	) );
	$header_fields = array(
		'header_email'       => array( 'text', 'Top Bar Email', 'info@imove360.com' ),
		'header_phone'       => array( 'text', 'Top Bar Phone', '+1 (800) 386-3606' ),
		'header_cta_text'    => array( 'text', 'Header Button Text', 'Contact Us' ),
		'header_cta_url'     => array( 'url', 'Header Button URL', '' ),
		'header_facebook'    => array( 'url', 'Facebook URL', '' ),
		'header_twitter'     => array( 'url', 'Twitter / X URL', '' ),
		'header_linkedin'    => array( 'url', 'LinkedIn URL', '' ),
		'header_instagram'   => array( 'url', 'Instagram URL', '' ),
	);
	foreach ( $header_fields as $id => $data ) {
		$wp_customize->add_setting( $id, array( 'default' => $data[2], 'sanitize_callback' => 'text' === $data[0] ? 'sanitize_text_field' : 'esc_url_raw' ) );
		$wp_customize->add_control( $id, array( 'label' => $data[1], 'section' => 'imove360_header', 'type' => $data[0] ) );
	}

	/* ---------- FOOTER ---------- */
	$wp_customize->add_section( 'imove360_footer', array(
		'title'    => __( 'Footer Settings', 'imove360' ),
		'priority' => 40,
	) );
	$footer_fields = array(
		'footer_tagline'  => array( 'text', 'Footer Tagline', 'The Complete CRM For Auto Transport Brokers' ),
		'footer_address'  => array( 'text', 'Address', '' ),
		'footer_email'    => array( 'text', 'Email', 'info@imove360.com' ),
		'footer_phone'    => array( 'text', 'Phone', '+1 (800) 386-3606' ),
		'footer_copyright'=> array( 'text', 'Copyright Text', '© ' . date( 'Y' ) . ' iMove360. All Rights Reserved.' ),
	);
	foreach ( $footer_fields as $id => $data ) {
		$wp_customize->add_setting( $id, array( 'default' => $data[2], 'sanitize_callback' => 'sanitize_text_field' ) );
		$wp_customize->add_control( $id, array( 'label' => $data[1], 'section' => 'imove360_footer', 'type' => $data[0] ) );
	}

	// Site Icon / Logo already provided by core 'custom-logo' support (Customize > Site Identity)
}
add_action( 'customize_register', 'imove360_customize_register' );

/**
 * Output brand colors as CSS custom properties, editable live from Customizer.
 */
function imove360_dynamic_css() {
	$primary  = get_theme_mod( 'color_primary', '#F5A623' );
	$highlight= get_theme_mod( 'color_highlight', '#A65E2E' );
	$dark     = get_theme_mod( 'color_dark', '#1B2233' );
	$dark2    = get_theme_mod( 'color_dark2', '#2A3247' );
	$text     = get_theme_mod( 'color_text', '#5A6270' );
	$lightbg  = get_theme_mod( 'color_light_bg', '#FFF8EE' );

	return ":root{
		--imove-primary: {$primary};
		--imove-highlight: {$highlight};
		--imove-dark: {$dark};
		--imove-dark2: {$dark2};
		--imove-text: {$text};
		--imove-light-bg: {$lightbg};
	}";
}
