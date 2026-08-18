<div id="contact-form" class="contact-form-wrap">
	<?php
	if ( isset( $_GET['imove_contact'] ) ) {
		if ( 'success' === $_GET['imove_contact'] ) {
			echo '<div class="form-notice form-success">Thanks! Your message has been sent — we\'ll be in touch shortly.</div>';
		} elseif ( 'error' === $_GET['imove_contact'] ) {
			echo '<div class="form-notice form-error">Please fill in your name, a valid email, and a message.</div>';
		}
	}
	?>
	<form class="imove-contact-form" method="post" action="<?php echo esc_url( admin_url( 'admin-post.php' ) ); ?>">
		<input type="hidden" name="action" value="imove360_contact">
		<?php wp_nonce_field( 'imove360_contact_submit', 'imove360_contact_nonce' ); ?>
		<input type="text" name="imove360_website" class="hp-field" tabindex="-1" autocomplete="off" aria-hidden="true">

		<div class="form-row">
			<input type="text" name="first_name" placeholder="First Name" required>
			<input type="text" name="last_name" placeholder="Last Name">
		</div>
		<div class="form-row">
			<input type="email" name="email" placeholder="Email" required>
			<input type="text" name="phone" placeholder="Phone No.">
		</div>
		<input type="text" name="subject" placeholder="Subject/Topic" class="full">
		<textarea name="message" placeholder="Message" rows="5" class="full" required></textarea>
		<button type="submit" class="btn btn-primary">Send Message</button>
	</form>
</div>
