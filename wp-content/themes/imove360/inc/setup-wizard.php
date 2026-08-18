<?php
/**
 * Runs once when the theme is activated: creates the required pages with
 * the correct templates, sets the homepage, and builds the main menu —
 * so the client has a working site immediately, no manual setup.
 */
if ( ! defined( 'ABSPATH' ) ) exit;

function imove360_create_page_if_missing( $title, $slug, $template ) {
	$existing = get_page_by_path( $slug );
	if ( $existing ) {
		if ( $template ) update_post_meta( $existing->ID, '_wp_page_template', $template );
		return $existing->ID;
	}
	$id = wp_insert_post( array(
		'post_title'   => $title,
		'post_name'    => $slug,
		'post_status'  => 'publish',
		'post_type'    => 'page',
	) );
	if ( $template && ! is_wp_error( $id ) ) {
		update_post_meta( $id, '_wp_page_template', $template );
	}
	return $id;
}

function imove360_activate_setup() {
	if ( get_option( 'imove360_setup_done' ) ) return;

	$home_id     = imove360_create_page_if_missing( 'Home', 'home', 'page-home.php' );
	$about_id    = imove360_create_page_if_missing( 'About Us', 'about-us', 'page-about.php' );
	$features_id = imove360_create_page_if_missing( 'Features', 'features', 'page-features.php' );
	$pricing_id  = imove360_create_page_if_missing( 'Pricing', 'pricing', 'page-pricing.php' );
	$contact_id  = imove360_create_page_if_missing( 'Contact Us', 'contact-us', 'page-contact.php' );
	$blog_id     = imove360_create_page_if_missing( 'Blog', 'blog', '' );

	// Static front page + posts page
	update_option( 'show_on_front', 'page' );
	update_option( 'page_on_front', $home_id );
	update_option( 'page_for_posts', $blog_id );

	// Build the primary + footer menu
	if ( ! wp_get_nav_menu_object( 'Main Menu' ) ) {
		$menu_id = wp_create_nav_menu( 'Main Menu' );
		$items = array(
			array( 'title' => 'Home', 'object_id' => $home_id ),
			array( 'title' => 'About Us', 'object_id' => $about_id ),
			array( 'title' => 'Features', 'object_id' => $features_id ),
			array( 'title' => 'Pricing', 'object_id' => $pricing_id ),
			array( 'title' => 'Blog', 'object_id' => $blog_id ),
			array( 'title' => 'Contact Us', 'object_id' => $contact_id ),
		);
		foreach ( $items as $item ) {
			wp_update_nav_menu_item( $menu_id, 0, array(
				'menu-item-title'     => $item['title'],
				'menu-item-object-id' => $item['object_id'],
				'menu-item-object'    => 'page',
				'menu-item-type'      => 'post_type',
				'menu-item-status'    => 'publish',
			) );
		}
		$locations = get_theme_mod( 'nav_menu_locations', array() );
		$locations['primary'] = $menu_id;
		$locations['footer']  = $menu_id;
		set_theme_mod( 'nav_menu_locations', $locations );
	}

	// Seed a handful of sample items so sections aren't empty on first run
	imove360_seed_cpt( 'imove_feature', array(
		array( 'Lead Management & Distribution', 'Capture and organize leads while automatically assigning them to the right agent.' ),
		array( 'Quote & Order Creation', 'Generate quotes and orders in seconds with standardized pricing.' ),
		array( 'Email Templates', 'Save time with reusable, branded templates for every stage of the move.' ),
		array( 'Payment Processing', 'Accept and process secure payments directly through the platform.' ),
		array( 'Dispatch Integration', 'Connect carriers and dispatch loads without leaving your dashboard.' ),
		array( 'Analytics & Reporting', 'Track performance with real-time reports across your whole business.' ),
	) );

	imove360_seed_cpt( 'imove_faq', array(
		array( 'How long does setup take?', 'Most brokers are fully onboarded within a few business days.' ),
		array( 'Can I import my existing data?', 'Yes, our team helps migrate leads, orders and contacts at no extra cost.' ),
		array( 'Is there a contract?', 'Plans are billed monthly with no long-term commitment required.' ),
		array( 'Do you offer support?', 'Every plan includes email support; higher tiers include priority phone support.' ),
	) );

	imove360_seed_cpt( 'imove_step', array(
		array( 'Capture & Manage Leads', 'Bring every lead into one place automatically.' ),
		array( 'Create Quotes & Confirm Orders', 'Turn leads into confirmed, priced orders fast.' ),
		array( 'Schedule & Dispatch', 'Assign carriers and schedule pickups with ease.' ),
		array( 'Track Progress & Communicate', 'Keep customers updated automatically at every step.' ),
		array( 'Complete, Analyze & Grow', 'Close out orders and use reporting to grow your business.' ),
	) );

	if ( ! get_page_by_path( 'starter', OBJECT, 'imove_plan' ) ) {
		imove360_seed_plan( 'Starter', '49', 'For small brokerages just getting started', "Lead Management\nUp to 3 Users\nEmail Support", false, '' );
		imove360_seed_plan( 'Professional', '99', 'For growing teams that need more power', "Everything in Starter\nUp to 10 Users\nDispatch Integration\nPriority Support", true, 'POPULAR' );
		imove360_seed_plan( 'Enterprise', '199', 'For established brokerages at scale', "Everything in Professional\nUnlimited Users\nCustom Reporting\nDedicated Account Manager", false, '' );
	}

	update_option( 'imove360_setup_done', 1 );
}
add_action( 'after_switch_theme', 'imove360_activate_setup' );

function imove360_seed_cpt( $post_type, $items ) {
	$existing = get_posts( array( 'post_type' => $post_type, 'posts_per_page' => 1, 'post_status' => 'any' ) );
	if ( ! empty( $existing ) ) return;
	$order = 0;
	foreach ( $items as $item ) {
		wp_insert_post( array(
			'post_type'    => $post_type,
			'post_title'   => $item[0],
			'post_content' => $item[1],
			'post_status'  => 'publish',
			'menu_order'   => $order++,
		) );
	}
}

function imove360_seed_plan( $title, $price, $tagline, $features, $featured, $badge ) {
	$id = wp_insert_post( array(
		'post_type'   => 'imove_plan',
		'post_title'  => $title,
		'post_status' => 'publish',
	) );
	if ( is_wp_error( $id ) ) return;
	update_post_meta( $id, '_imove360_price', $price );
	update_post_meta( $id, '_imove360_price_period', '/month' );
	update_post_meta( $id, '_imove360_tagline', $tagline );
	update_post_meta( $id, '_imove360_features_list', $features );
	update_post_meta( $id, '_imove360_button_text', 'Get Started' );
	update_post_meta( $id, '_imove360_is_featured', $featured ? '1' : '' );
	update_post_meta( $id, '_imove360_badge_text', $badge );
}
