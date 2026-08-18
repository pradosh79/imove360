<?php
/**
 * Custom Contact Form handler — no Contact Form 7 / WPForms needed.
 * Form is rendered in template-parts/contact-form.php and posts to
 * admin-post.php, which is handled here and emails the site admin.
 */
if ( ! defined( 'ABSPATH' ) ) exit;

function imove360_handle_contact_form() {
	if ( ! isset( $_POST['imove360_contact_nonce'] ) || ! wp_verify_nonce( $_POST['imove360_contact_nonce'], 'imove360_contact_submit' ) ) {
		wp_die( 'Security check failed. Please go back and try again.' );
	}

	// Honeypot spam trap (hidden field real users never fill in)
	if ( ! empty( $_POST['imove360_website'] ) ) {
		wp_safe_redirect( add_query_arg( 'imove_contact', 'spam', wp_get_referer() ) );
		exit;
	}

	$first_name = isset( $_POST['first_name'] ) ? sanitize_text_field( wp_unslash( $_POST['first_name'] ) ) : '';
	$last_name  = isset( $_POST['last_name'] ) ? sanitize_text_field( wp_unslash( $_POST['last_name'] ) ) : '';
	$email      = isset( $_POST['email'] ) ? sanitize_email( wp_unslash( $_POST['email'] ) ) : '';
	$phone      = isset( $_POST['phone'] ) ? sanitize_text_field( wp_unslash( $_POST['phone'] ) ) : '';
	$subject    = isset( $_POST['subject'] ) ? sanitize_text_field( wp_unslash( $_POST['subject'] ) ) : 'New website enquiry';
	$message    = isset( $_POST['message'] ) ? sanitize_textarea_field( wp_unslash( $_POST['message'] ) ) : '';

	$errors = array();
	if ( empty( $first_name ) ) $errors[] = 'first_name';
	if ( empty( $email ) || ! is_email( $email ) ) $errors[] = 'email';
	if ( empty( $message ) ) $errors[] = 'message';

	if ( ! empty( $errors ) ) {
		wp_safe_redirect( add_query_arg( 'imove_contact', 'error', wp_get_referer() ) . '#contact-form' );
		exit;
	}

	// Store the enquiry in the database too (visible under Contact Enquiries)
	wp_insert_post( array(
		'post_type'   => 'imove_enquiry',
		'post_title'  => $first_name . ' ' . $last_name . ' — ' . $subject,
		'post_status' => 'private',
		'meta_input'  => array(
			'_imove360_email'   => $email,
			'_imove360_phone'   => $phone,
			'_imove360_message' => $message,
		),
	) );

	$to      = get_theme_mod( 'header_email', get_option( 'admin_email' ) );
	$mail_subject = 'New Website Enquiry: ' . $subject;
	$body    = "Name: {$first_name} {$last_name}\nEmail: {$email}\nPhone: {$phone}\nSubject: {$subject}\n\nMessage:\n{$message}";
	$headers = array( 'Content-Type: text/plain; charset=UTF-8', 'Reply-To: ' . $email );

	wp_mail( $to, $mail_subject, $body, $headers );

	wp_safe_redirect( add_query_arg( 'imove_contact', 'success', wp_get_referer() ) . '#contact-form' );
	exit;
}
add_action( 'admin_post_nopriv_imove360_contact', 'imove360_handle_contact_form' );
add_action( 'admin_post_imove360_contact', 'imove360_handle_contact_form' );

/**
 * Store enquiries as a simple, private CPT the client can view in wp-admin.
 */
function imove360_register_enquiry_cpt() {
	register_post_type( 'imove_enquiry', array(
		'labels' => array( 'name' => 'Contact Enquiries', 'singular_name' => 'Enquiry' ),
		'public' => false, 'show_ui' => true, 'show_in_menu' => true,
		'menu_icon' => 'dashicons-email-alt', 'supports' => array( 'title' ),
		'capability_type' => 'page',
	) );
}
add_action( 'init', 'imove360_register_enquiry_cpt' );
