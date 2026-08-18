<?php
/**
 * Custom Post Types
 * Every repeating block on the site (features, pricing plans, testimonials,
 * FAQs, process steps, partner logos, articles) is a CPT so the client can
 * add / edit / reorder / delete items from the normal WP Dashboard exactly
 * like writing a Post - no code, no plugins.
 */
if ( ! defined( 'ABSPATH' ) ) exit;

function imove360_register_cpts() {

	// FEATURES (used on Home + Features page)
	register_post_type( 'imove_feature', array(
		'labels' => array(
			'name' => 'Features', 'singular_name' => 'Feature', 'add_new_item' => 'Add New Feature',
			'edit_item' => 'Edit Feature', 'menu_name' => 'Features',
		),
		'public' => true, 'show_in_menu' => true, 'menu_icon' => 'dashicons-star-filled',
		'supports' => array( 'title', 'editor', 'thumbnail', 'page-attributes' ),
		'has_archive' => false, 'rewrite' => array( 'slug' => 'feature' ), 'show_in_rest' => true,
	) );

	// PRICING PLANS
	register_post_type( 'imove_plan', array(
		'labels' => array(
			'name' => 'Pricing Plans', 'singular_name' => 'Pricing Plan', 'add_new_item' => 'Add New Plan',
			'edit_item' => 'Edit Plan', 'menu_name' => 'Pricing Plans',
		),
		'public' => true, 'show_in_menu' => true, 'menu_icon' => 'dashicons-tag',
		'supports' => array( 'title', 'page-attributes' ),
		'has_archive' => false, 'rewrite' => array( 'slug' => 'plan' ), 'show_in_rest' => true,
	) );

	// TESTIMONIALS
	register_post_type( 'imove_testimonial', array(
		'labels' => array(
			'name' => 'Testimonials', 'singular_name' => 'Testimonial', 'add_new_item' => 'Add New Testimonial',
			'edit_item' => 'Edit Testimonial', 'menu_name' => 'Testimonials',
		),
		'public' => true, 'show_in_menu' => true, 'menu_icon' => 'dashicons-format-quote',
		'supports' => array( 'title', 'editor', 'thumbnail' ),
		'has_archive' => false, 'rewrite' => array( 'slug' => 'testimonial' ), 'show_in_rest' => true,
	) );

	// FAQ
	register_post_type( 'imove_faq', array(
		'labels' => array(
			'name' => 'FAQs', 'singular_name' => 'FAQ', 'add_new_item' => 'Add New FAQ',
			'edit_item' => 'Edit FAQ', 'menu_name' => 'FAQs',
		),
		'public' => true, 'show_in_menu' => true, 'menu_icon' => 'dashicons-editor-help',
		'supports' => array( 'title', 'editor', 'page-attributes' ),
		'has_archive' => false, 'rewrite' => array( 'slug' => 'faq' ), 'show_in_rest' => true,
	) );

	// PROCESS STEPS ("Steps with iMove360")
	register_post_type( 'imove_step', array(
		'labels' => array(
			'name' => 'Process Steps', 'singular_name' => 'Step', 'add_new_item' => 'Add New Step',
			'edit_item' => 'Edit Step', 'menu_name' => 'Process Steps',
		),
		'public' => true, 'show_in_menu' => true, 'menu_icon' => 'dashicons-list-view',
		'supports' => array( 'title', 'editor', 'page-attributes' ),
		'has_archive' => false, 'rewrite' => array( 'slug' => 'step' ), 'show_in_rest' => true,
	) );

	// PARTNER LOGOS
	register_post_type( 'imove_partner', array(
		'labels' => array(
			'name' => 'Partner Logos', 'singular_name' => 'Partner', 'add_new_item' => 'Add New Partner',
			'edit_item' => 'Edit Partner', 'menu_name' => 'Partner Logos',
		),
		'public' => true, 'show_in_menu' => true, 'menu_icon' => 'dashicons-groups',
		'supports' => array( 'title', 'thumbnail', 'page-attributes' ),
		'has_archive' => false, 'rewrite' => array( 'slug' => 'partner' ), 'show_in_rest' => true,
	) );

	// TEAM MEMBERS (About Us page)
	register_post_type( 'imove_team', array(
		'labels' => array(
			'name' => 'Team Members', 'singular_name' => 'Team Member', 'add_new_item' => 'Add New Team Member',
			'edit_item' => 'Edit Team Member', 'menu_name' => 'Team Members',
		),
		'public' => true, 'show_in_menu' => true, 'menu_icon' => 'dashicons-admin-users',
		'supports' => array( 'title', 'editor', 'thumbnail', 'page-attributes' ),
		'has_archive' => false, 'rewrite' => array( 'slug' => 'team' ), 'show_in_rest' => true,
	) );
}
add_action( 'init', 'imove360_register_cpts' );

/**
 * Make new CPTs sort by menu_order (drag & drop order in the list table)
 * by default, so clients can control display order without editing code.
 */
function imove360_cpt_default_order( $query ) {
	if ( ! is_admin() || ! $query->is_main_query() ) return;
	$ordered_types = array( 'imove_feature', 'imove_plan', 'imove_faq', 'imove_step', 'imove_partner', 'imove_team' );
	if ( isset( $query->query['post_type'] ) && in_array( $query->query['post_type'], $ordered_types, true ) ) {
		$query->set( 'orderby', 'menu_order' );
		$query->set( 'order', 'ASC' );
	}
}
add_action( 'pre_get_posts', 'imove360_cpt_default_order' );

/**
 * Front-end queries for these CPTs should also respect menu_order.
 */
function imove360_get_items( $post_type, $limit = -1 ) {
	return get_posts( array(
		'post_type'      => $post_type,
		'posts_per_page' => $limit,
		'orderby'        => 'menu_order',
		'order'          => 'ASC',
		'post_status'    => 'publish',
	) );
}
