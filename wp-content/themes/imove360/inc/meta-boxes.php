<?php
/**
 * Lightweight, dependency-free meta box framework.
 * Renders labeled text / textarea / url / image / checkbox / number fields
 * on the post edit screen and saves them as post meta. No ACF, no plugins.
 */
if ( ! defined( 'ABSPATH' ) ) exit;

/**
 * Central field map: post_type (or page-template-<slug>) => box config
 */
function imove360_field_map() {
	return array(

		'imove_feature' => array(
			'title'  => 'Feature Details',
			'fields' => array(
				array( 'id' => 'icon', 'label' => 'Icon Image (small square icon)', 'type' => 'image' ),
				array( 'id' => 'link_text', 'label' => 'Link Text', 'type' => 'text', 'default' => 'View In Detail' ),
				array( 'id' => 'link_url', 'label' => 'Link URL', 'type' => 'url' ),
			),
		),

		'imove_plan' => array(
			'title'  => 'Plan Details',
			'fields' => array(
				array( 'id' => 'price', 'label' => 'Price (e.g. 49)', 'type' => 'text' ),
				array( 'id' => 'price_period', 'label' => 'Billing Period (e.g. /month)', 'type' => 'text', 'default' => '/month' ),
				array( 'id' => 'tagline', 'label' => 'Short Tagline', 'type' => 'text' ),
				array( 'id' => 'features_list', 'label' => 'Plan Features (one per line)', 'type' => 'textarea' ),
				array( 'id' => 'button_text', 'label' => 'Button Text', 'type' => 'text', 'default' => 'Get Started' ),
				array( 'id' => 'button_url', 'label' => 'Button URL', 'type' => 'url' ),
				array( 'id' => 'badge_text', 'label' => 'Badge Text (e.g. POPULAR) — leave empty for none', 'type' => 'text' ),
				array( 'id' => 'is_featured', 'label' => 'Highlight this plan as featured?', 'type' => 'checkbox' ),
			),
		),

		'imove_testimonial' => array(
			'title'  => 'Testimonial Details',
			'fields' => array(
				array( 'id' => 'role', 'label' => 'Role / Company', 'type' => 'text' ),
				array( 'id' => 'rating', 'label' => 'Star Rating (1-5)', 'type' => 'number', 'default' => '5' ),
			),
		),

		'imove_step' => array(
			'title'  => 'Step Details',
			'fields' => array(
				array( 'id' => 'icon', 'label' => 'Icon Image', 'type' => 'image' ),
			),
		),

		'imove_partner' => array(
			'title'  => 'Partner Details',
			'fields' => array(
				array( 'id' => 'link_url', 'label' => 'Website URL', 'type' => 'url' ),
			),
		),

		'imove_team' => array(
			'title'  => 'Team Member Details',
			'fields' => array(
				array( 'id' => 'role', 'label' => 'Role / Title', 'type' => 'text' ),
				array( 'id' => 'social_url', 'label' => 'LinkedIn / Social URL', 'type' => 'url' ),
			),
		),

		// ---- PAGE HERO / SECTION CONTENT (assigned by page template) ----

		'page-template-page-home.php' => array(
			'title'  => 'Home Page Content',
			'fields' => array(
				array( 'id' => 'hero_heading', 'label' => 'Hero Heading', 'type' => 'text', 'default' => 'The Complete CRM For' ),
				array( 'id' => 'hero_heading_highlight', 'label' => 'Hero Heading (highlighted words)', 'type' => 'text', 'default' => 'Auto Transport Brokers' ),
				array( 'id' => 'hero_text', 'label' => 'Hero Paragraph', 'type' => 'textarea' ),
				array( 'id' => 'hero_button1_text', 'label' => 'Hero Button 1 Text', 'type' => 'text', 'default' => 'Contact Us' ),
				array( 'id' => 'hero_button1_url', 'label' => 'Hero Button 1 URL', 'type' => 'url' ),
				array( 'id' => 'hero_button2_text', 'label' => 'Hero Button 2 Text', 'type' => 'text', 'default' => 'Explore Features' ),
				array( 'id' => 'hero_button2_url', 'label' => 'Hero Button 2 URL', 'type' => 'url' ),
				array( 'id' => 'hero_image', 'label' => 'Hero Image', 'type' => 'image' ),

				array( 'id' => 'video_heading', 'label' => 'Video Section Heading — Black Part (before highlight)', 'type' => 'text', 'default' => 'Manage Every Move From' ),
				array( 'id' => 'video_heading_highlight', 'label' => 'Video Section Heading — Coloured Words', 'type' => 'text', 'default' => 'Lead To Delivery' ),
				array( 'id' => 'video_heading_after', 'label' => 'Video Section Heading — Black Part (after highlight)', 'type' => 'text' ),
				array( 'id' => 'video_text', 'label' => 'Video Section Paragraph', 'type' => 'textarea' ),
				array( 'id' => 'video_url', 'label' => 'Video URL (YouTube/Vimeo link, or self-hosted .mp4 URL)', 'type' => 'url' ),
				array( 'id' => 'video_poster', 'label' => 'Video Poster / Thumbnail Image', 'type' => 'image' ),

				array( 'id' => 'features_heading', 'label' => 'Features Section Heading', 'type' => 'text', 'default' => 'Powerful Features' ),
				array( 'id' => 'features_subheading', 'label' => 'Features Section Subheading', 'type' => 'textarea' ),

				array( 'id' => 'pricing_heading', 'label' => 'Pricing Section Heading — Black Part (before highlight)', 'type' => 'text', 'default' => 'Choose The' ),
				array( 'id' => 'pricing_heading_highlight', 'label' => 'Pricing Section Heading — Coloured Words', 'type' => 'text', 'default' => 'Perfect Plan' ),
				array( 'id' => 'pricing_heading_after', 'label' => 'Pricing Section Heading — Black Part (after highlight)', 'type' => 'text', 'default' => 'For Your Business' ),
				array( 'id' => 'pricing_subheading', 'label' => 'Pricing Section Subheading', 'type' => 'textarea' ),

				array( 'id' => 'partners_heading', 'label' => 'Partners Section Heading', 'type' => 'text', 'default' => 'Our Partners' ),

				array( 'id' => 'why_heading', 'label' => '"Why Choose Us" Heading', 'type' => 'text', 'default' => 'Why Choose Us' ),
				array( 'id' => 'why_text', 'label' => '"Why Choose Us" Paragraph', 'type' => 'textarea' ),
				array( 'id' => 'why_point1_title', 'label' => 'Why Us — Point 1 Title', 'type' => 'text', 'default' => 'All-In-One Business Management' ),
				array( 'id' => 'why_point1_text', 'label' => 'Why Us — Point 1 Text', 'type' => 'textarea' ),
				array( 'id' => 'why_point1_icon', 'label' => 'Why Us — Point 1 Icon', 'type' => 'image' ),
				array( 'id' => 'why_point2_title', 'label' => 'Why Us — Point 2 Title', 'type' => 'text', 'default' => 'Automation That Saves Time' ),
				array( 'id' => 'why_point2_text', 'label' => 'Why Us — Point 2 Text', 'type' => 'textarea' ),
				array( 'id' => 'why_point2_icon', 'label' => 'Why Us — Point 2 Icon', 'type' => 'image' ),
				array( 'id' => 'why_point3_title', 'label' => 'Why Us — Point 3 Title', 'type' => 'text', 'default' => 'Built To Scale With Your Business' ),
				array( 'id' => 'why_point3_text', 'label' => 'Why Us — Point 3 Text', 'type' => 'textarea' ),
				array( 'id' => 'why_point3_icon', 'label' => 'Why Us — Point 3 Icon', 'type' => 'image' ),

				array( 'id' => 'leads_heading', 'label' => '"Leads To Deliveries" Heading', 'type' => 'text', 'default' => 'From Leads To Deliveries—Manage Every Step With Confidence' ),
				array( 'id' => 'leads_text', 'label' => '"Leads To Deliveries" Paragraph', 'type' => 'textarea' ),
				array( 'id' => 'stat1_number', 'label' => 'Stat 1 Number', 'type' => 'text', 'default' => 'Lorem+' ),
				array( 'id' => 'stat1_label', 'label' => 'Stat 1 Label', 'type' => 'text', 'default' => 'Deliveries Completed' ),
				array( 'id' => 'stat2_number', 'label' => 'Stat 2 Number', 'type' => 'text', 'default' => 'Lorem+' ),
				array( 'id' => 'stat2_label', 'label' => 'Stat 2 Label', 'type' => 'text', 'default' => 'New Leads' ),

				array( 'id' => 'steps_heading', 'label' => 'Steps Section Heading', 'type' => 'text', 'default' => 'Steps With iMove360' ),
				array( 'id' => 'steps_subheading', 'label' => 'Steps Section Subheading', 'type' => 'textarea' ),

				array( 'id' => 'dashboard_heading', 'label' => 'Dashboard Section Heading — Black Part (before highlight)', 'type' => 'text', 'default' => 'Streamlined Dashboard For' ),
				array( 'id' => 'dashboard_heading_highlight', 'label' => 'Dashboard Section Heading — Coloured Words', 'type' => 'text', 'default' => 'Complete Control' ),
				array( 'id' => 'dashboard_heading_after', 'label' => 'Dashboard Section Heading — Black Part (after highlight)', 'type' => 'text' ),
				array( 'id' => 'dashboard_subheading', 'label' => 'Dashboard Section Subheading', 'type' => 'textarea' ),
				array( 'id' => 'dashboard_box_heading', 'label' => 'Dashboard Box Heading', 'type' => 'text', 'default' => 'One Dashboard. Total Business Visibility' ),
				array( 'id' => 'dashboard_box_text', 'label' => 'Dashboard Box Paragraph', 'type' => 'textarea' ),
				array( 'id' => 'dashboard_point1', 'label' => 'Dashboard Point 1', 'type' => 'text', 'default' => 'Real-Time Business Insights' ),
				array( 'id' => 'dashboard_point2', 'label' => 'Dashboard Point 2', 'type' => 'text', 'default' => 'Centralized Operations' ),
				array( 'id' => 'dashboard_point3', 'label' => 'Dashboard Point 3', 'type' => 'text', 'default' => 'Smart Performance Tracking' ),
				array( 'id' => 'dashboard_point4', 'label' => 'Dashboard Point 4', 'type' => 'text', 'default' => 'Quick Access to Key Tasks' ),
				array( 'id' => 'dashboard_point5', 'label' => 'Dashboard Point 5', 'type' => 'text', 'default' => 'Data-Driven Decision Making' ),
				array( 'id' => 'dashboard_image', 'label' => 'Dashboard Screenshot Image', 'type' => 'image' ),

				array( 'id' => 'testimonials_heading', 'label' => 'Testimonials Section Heading', 'type' => 'text', 'default' => 'Testimonials' ),
				array( 'id' => 'testimonials_subheading', 'label' => 'Testimonials Section Subheading', 'type' => 'textarea' ),

				array( 'id' => 'faq_heading', 'label' => 'FAQ Section Heading', 'type' => 'text', 'default' => 'Frequently Asked Questions' ),
				array( 'id' => 'faq_subheading', 'label' => 'FAQ Section Subheading', 'type' => 'textarea' ),

				array( 'id' => 'articles_heading', 'label' => 'Articles Section Heading', 'type' => 'text', 'default' => 'Articles' ),
				array( 'id' => 'articles_subheading', 'label' => 'Articles Section Subheading', 'type' => 'text', 'default' => 'Turn More Leads Into Successful Moves' ),

				array( 'id' => 'cta_heading', 'label' => 'Bottom CTA Heading', 'type' => 'text', 'default' => 'Turn More Leads Into Successful Moves' ),
				array( 'id' => 'cta_button1_text', 'label' => 'Bottom CTA Button 1 Text', 'type' => 'text', 'default' => 'Get In Touch' ),
				array( 'id' => 'cta_button1_url', 'label' => 'Bottom CTA Button 1 URL', 'type' => 'url' ),
				array( 'id' => 'cta_button2_text', 'label' => 'Bottom CTA Button 2 Text', 'type' => 'text', 'default' => 'Explore Features' ),
				array( 'id' => 'cta_button2_url', 'label' => 'Bottom CTA Button 2 URL', 'type' => 'url' ),
			),
		),

		'page-template-page-about.php' => array(
			'title'  => 'About Us Page Content',
			'fields' => array(
				array( 'id' => 'hero_heading', 'label' => 'Page Title / Hero Heading', 'type' => 'text', 'default' => 'About Us' ),
				array( 'id' => 'hero_text', 'label' => 'Hero Paragraph', 'type' => 'textarea' ),
				array( 'id' => 'hero_image', 'label' => 'Hero Image', 'type' => 'image' ),

				array( 'id' => 'story_heading', 'label' => 'Our Story Heading', 'type' => 'text', 'default' => 'Our Story' ),
				array( 'id' => 'story_text', 'label' => 'Our Story Paragraph', 'type' => 'textarea' ),
				array( 'id' => 'story_image', 'label' => 'Our Story Image', 'type' => 'image' ),

				array( 'id' => 'mission_title', 'label' => 'Mission Title', 'type' => 'text', 'default' => 'Our Mission' ),
				array( 'id' => 'mission_text', 'label' => 'Mission Text', 'type' => 'textarea' ),
				array( 'id' => 'vision_title', 'label' => 'Vision Title', 'type' => 'text', 'default' => 'Our Vision' ),
				array( 'id' => 'vision_text', 'label' => 'Vision Text', 'type' => 'textarea' ),

				array( 'id' => 'stat1_number', 'label' => 'Stat 1 Number', 'type' => 'text', 'default' => '500+' ),
				array( 'id' => 'stat1_label', 'label' => 'Stat 1 Label', 'type' => 'text', 'default' => 'Brokers Served' ),
				array( 'id' => 'stat2_number', 'label' => 'Stat 2 Number', 'type' => 'text', 'default' => '50K+' ),
				array( 'id' => 'stat2_label', 'label' => 'Stat 2 Label', 'type' => 'text', 'default' => 'Loads Managed' ),
				array( 'id' => 'stat3_number', 'label' => 'Stat 3 Number', 'type' => 'text', 'default' => '99%' ),
				array( 'id' => 'stat3_label', 'label' => 'Stat 3 Label', 'type' => 'text', 'default' => 'Customer Satisfaction' ),

				array( 'id' => 'team_heading', 'label' => 'Team Section Heading', 'type' => 'text', 'default' => 'Meet Our Team' ),
				array( 'id' => 'team_subheading', 'label' => 'Team Section Subheading', 'type' => 'textarea' ),

				array( 'id' => 'cta_heading', 'label' => 'Bottom CTA Heading', 'type' => 'text', 'default' => 'Ready To Grow Your Brokerage?' ),
				array( 'id' => 'cta_button_text', 'label' => 'Bottom CTA Button Text', 'type' => 'text', 'default' => 'Contact Us' ),
				array( 'id' => 'cta_button_url', 'label' => 'Bottom CTA Button URL', 'type' => 'url' ),
			),
		),

		'page-template-page-features.php' => array(
			'title'  => 'Features Page Content',
			'fields' => array(
				array( 'id' => 'hero_heading', 'label' => 'Page Title / Hero Heading', 'type' => 'text', 'default' => 'Powerful Features' ),
				array( 'id' => 'hero_text', 'label' => 'Hero Paragraph', 'type' => 'textarea' ),
				array( 'id' => 'hero_image', 'label' => 'Hero Image', 'type' => 'image' ),
				array( 'id' => 'cta_heading', 'label' => 'Bottom CTA Heading', 'type' => 'text', 'default' => 'See Every Feature In Action' ),
				array( 'id' => 'cta_button_text', 'label' => 'Bottom CTA Button Text', 'type' => 'text', 'default' => 'Contact Us' ),
				array( 'id' => 'cta_button_url', 'label' => 'Bottom CTA Button URL', 'type' => 'url' ),
			),
		),

		'page-template-page-pricing.php' => array(
			'title'  => 'Pricing Page Content',
			'fields' => array(
				array( 'id' => 'hero_heading', 'label' => 'Page Title / Hero Heading', 'type' => 'text', 'default' => 'Choose The Perfect Plan For Your Business' ),
				array( 'id' => 'hero_text', 'label' => 'Hero Paragraph', 'type' => 'textarea' ),
				array( 'id' => 'faq_heading', 'label' => 'FAQ Section Heading', 'type' => 'text', 'default' => 'Pricing Questions' ),
				array( 'id' => 'cta_heading', 'label' => 'Bottom CTA Heading', 'type' => 'text', 'default' => 'Still Not Sure Which Plan Fits?' ),
				array( 'id' => 'cta_button_text', 'label' => 'Bottom CTA Button Text', 'type' => 'text', 'default' => 'Talk To Sales' ),
				array( 'id' => 'cta_button_url', 'label' => 'Bottom CTA Button URL', 'type' => 'url' ),
			),
		),

		'page-template-page-contact.php' => array(
			'title'  => 'Contact Page Content',
			'fields' => array(
				array( 'id' => 'hero_heading', 'label' => 'Page Title / Hero Heading', 'type' => 'text', 'default' => 'Get In Touch' ),
				array( 'id' => 'hero_text', 'label' => 'Hero Paragraph', 'type' => 'textarea' ),
				array( 'id' => 'map_embed', 'label' => 'Google Map Embed URL (from Google Maps > Share > Embed)', 'type' => 'url' ),
				array( 'id' => 'office_image', 'label' => 'Office / Location Image', 'type' => 'image' ),
			),
		),
	);
}

function imove360_register_meta_boxes() {
	$map = imove360_field_map();
	foreach ( $map as $context => $box ) {
		if ( strpos( $context, 'page-template-' ) === 0 ) {
			add_meta_box( 'imove360_' . md5( $context ), $box['title'], 'imove360_render_meta_box', 'page', 'normal', 'high', array( 'context' => $context ) );
		} else {
			add_meta_box( 'imove360_' . $context, $box['title'], 'imove360_render_meta_box', $context, 'normal', 'high', array( 'context' => $context ) );
		}
	}
}
add_action( 'add_meta_boxes', 'imove360_register_meta_boxes' );

/**
 * Only show the page-template meta box when that template is actually selected.
 */
function imove360_maybe_hide_page_boxes() {
	global $post, $pagenow;
	if ( ! $post || 'page' !== $post->post_type ) return;
	if ( ! in_array( $pagenow, array( 'post.php', 'post-new.php' ), true ) ) return;

	$template = get_page_template_slug( $post->ID );
	$map = imove360_field_map();
	foreach ( $map as $context => $box ) {
		if ( strpos( $context, 'page-template-' ) === 0 && $context !== 'page-template-' . $template ) {
			remove_meta_box( 'imove360_' . md5( $context ), 'page', 'normal' );
		}
	}
}
add_action( 'add_meta_boxes', 'imove360_maybe_hide_page_boxes', 20 );

function imove360_render_meta_box( $post, $box ) {
	$context = $box['args']['context'];
	$fields  = imove360_field_map()[ $context ]['fields'];
	wp_nonce_field( 'imove360_save_meta_' . $context, 'imove360_meta_nonce' );
	wp_enqueue_media();
	echo '<table class="form-table imove360-meta-table">';
	foreach ( $fields as $field ) {
		$value = get_post_meta( $post->ID, '_imove360_' . $field['id'], true );
		if ( '' === $value && isset( $field['default'] ) ) $value = '';
		echo '<tr><th style="width:280px;text-align:left;vertical-align:top;padding:10px 10px 10px 0;"><label for="imove360_' . esc_attr( $field['id'] ) . '">' . esc_html( $field['label'] ) . '</label></th><td style="padding:10px 0;">';
		imove360_render_field( $field, $value, $field['default'] ?? '' );
		echo '</td></tr>';
	}
	echo '</table>';
}

function imove360_render_field( $field, $value, $default = '' ) {
	$id   = 'imove360_' . $field['id'];
	$name = $id;
	$placeholder = $default ? ' placeholder="' . esc_attr( $default ) . '"' : '';

	switch ( $field['type'] ) {
		case 'textarea':
			echo '<textarea id="' . esc_attr( $id ) . '" name="' . esc_attr( $name ) . '" rows="4" style="width:100%;max-width:600px;"' . $placeholder . '>' . esc_textarea( $value ) . '</textarea>';
			break;
		case 'checkbox':
			echo '<input type="checkbox" id="' . esc_attr( $id ) . '" name="' . esc_attr( $name ) . '" value="1" ' . checked( $value, '1', false ) . ' />';
			break;
		case 'number':
			echo '<input type="number" min="1" max="5" id="' . esc_attr( $id ) . '" name="' . esc_attr( $name ) . '" value="' . esc_attr( $value ) . '"' . $placeholder . ' />';
			break;
		case 'url':
			echo '<input type="url" id="' . esc_attr( $id ) . '" name="' . esc_attr( $name ) . '" value="' . esc_attr( $value ) . '" style="width:100%;max-width:600px;" placeholder="https://" />';
			break;
		case 'image':
			$img_url = $value ? wp_get_attachment_image_url( $value, 'medium' ) : '';
			echo '<div class="imove360-image-field">';
			echo '<input type="hidden" class="imove360-image-id" id="' . esc_attr( $id ) . '" name="' . esc_attr( $name ) . '" value="' . esc_attr( $value ) . '" />';
			echo '<div class="imove360-image-preview" style="margin-bottom:8px;">' . ( $img_url ? '<img src="' . esc_url( $img_url ) . '" style="max-width:200px;height:auto;border:1px solid #ddd;border-radius:4px;" />' : '' ) . '</div>';
			echo '<button type="button" class="button imove360-upload-image">' . ( $img_url ? 'Change Image' : 'Select Image' ) . '</button> ';
			echo '<button type="button" class="button imove360-remove-image" style="' . ( $img_url ? '' : 'display:none;' ) . '">Remove</button>';
			echo '</div>';
			break;
		default: // text
			echo '<input type="text" id="' . esc_attr( $id ) . '" name="' . esc_attr( $name ) . '" value="' . esc_attr( $value ) . '" style="width:100%;max-width:600px;"' . $placeholder . ' />';
	}
}

function imove360_save_meta( $post_id ) {
	if ( defined( 'DOING_AUTOSAVE' ) && DOING_AUTOSAVE ) return;
	if ( ! isset( $_POST['imove360_meta_nonce'] ) ) return;

	$post_type = get_post_type( $post_id );
	$context   = $post_type;
	if ( 'page' === $post_type ) {
		$template = get_page_template_slug( $post_id );
		$context  = 'page-template-' . $template;
	}

	$map = imove360_field_map();
	if ( ! isset( $map[ $context ] ) ) return;
	if ( ! wp_verify_nonce( $_POST['imove360_meta_nonce'], 'imove360_save_meta_' . $context ) ) return;
	if ( ! current_user_can( 'edit_post', $post_id ) ) return;

	foreach ( $map[ $context ]['fields'] as $field ) {
		$key = '_imove360_' . $field['id'];
		if ( 'checkbox' === $field['type'] ) {
			update_post_meta( $post_id, $key, isset( $_POST[ 'imove360_' . $field['id'] ] ) ? '1' : '' );
			continue;
		}
		if ( ! isset( $_POST[ 'imove360_' . $field['id'] ] ) ) continue;
		$raw = wp_unslash( $_POST[ 'imove360_' . $field['id'] ] );
		if ( 'textarea' === $field['type'] ) {
			$clean = sanitize_textarea_field( $raw );
		} elseif ( 'url' === $field['type'] ) {
			$clean = esc_url_raw( $raw );
		} elseif ( 'image' === $field['type'] ) {
			$clean = absint( $raw );
		} elseif ( 'number' === $field['type'] ) {
			$clean = absint( $raw );
		} else {
			$clean = sanitize_text_field( $raw );
		}
		update_post_meta( $post_id, $key, $clean );
	}
}
add_action( 'save_post', 'imove360_save_meta' );

/**
 * Helper to fetch a meta value with fallback default, used everywhere in templates.
 */
function imove360_meta( $key, $post_id = null, $default = '' ) {
	if ( ! $post_id ) $post_id = get_the_ID();
	$val = get_post_meta( $post_id, '_imove360_' . $key, true );
	return ( '' !== $val && null !== $val ) ? $val : $default;
}

/**
 * Media uploader JS for the image fields above (no plugin, uses core wp.media)
 */
function imove360_admin_meta_assets( $hook ) {
	if ( ! in_array( $hook, array( 'post.php', 'post-new.php' ), true ) ) return;
	wp_enqueue_media();
	wp_add_inline_script( 'jquery-core', "
	jQuery(document).ready(function($){
		$(document).on('click', '.imove360-upload-image', function(e){
			e.preventDefault();
			var button = $(this);
			var wrap = button.closest('.imove360-image-field');
			var frame = wp.media({ title: 'Select Image', multiple: false, library: { type: 'image' } });
			frame.on('select', function(){
				var attachment = frame.state().get('selection').first().toJSON();
				wrap.find('.imove360-image-id').val(attachment.id);
				var url = attachment.sizes && attachment.sizes.medium ? attachment.sizes.medium.url : attachment.url;
				wrap.find('.imove360-image-preview').html('<img src=\"'+url+'\" style=\"max-width:200px;height:auto;border:1px solid #ddd;border-radius:4px;\" />');
				wrap.find('.imove360-remove-image').show();
				button.text('Change Image');
			});
			frame.open();
		});
		$(document).on('click', '.imove360-remove-image', function(e){
			e.preventDefault();
			var wrap = $(this).closest('.imove360-image-field');
			wrap.find('.imove360-image-id').val('');
			wrap.find('.imove360-image-preview').html('');
			$(this).hide();
			wrap.find('.imove360-upload-image').text('Select Image');
		});
	});
	" );
}
add_action( 'admin_enqueue_scripts', 'imove360_admin_meta_assets' );
