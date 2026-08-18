<?php
if ( ! defined( 'ABSPATH' ) ) exit;

function imove360_add_help_page() {
	add_menu_page(
		'iMove360 — How To Edit Your Site',
		'How To Edit Site',
		'edit_pages',
		'imove360-guide',
		'imove360_render_help_page',
		'dashicons-lightbulb',
		2
	);
}
add_action( 'admin_menu', 'imove360_add_help_page' );

function imove360_render_help_page() {
	?>
	<div class="wrap">
		<h1>Editing Your iMove360 Website (No Coding Needed)</h1>
		<p>Everything on this website — text, images, colors, prices, testimonials — can be changed from this Dashboard.</p>

		<h2>1. Site-wide settings</h2>
		<p><strong>Appearance &gt; Customize</strong> — change your logo, brand colors, header phone/email, header button, and footer text. Changes preview live before you save.</p>

		<h2>2. Page content (Home, About Us, Features, Pricing, Contact Us)</h2>
		<p>Go to <strong>Pages</strong>, open the page you want to edit. Scroll below the title to find a content box with all the editable text and images for that page (headings, paragraphs, buttons, hero image, etc). Click "Update" when done.</p>

		<h2>3. Repeating items (menus on the left sidebar)</h2>
		<ul style="list-style:disc;margin-left:20px;">
			<li><strong>Features</strong> — the feature boxes shown on the Home and Features pages.</li>
			<li><strong>Pricing Plans</strong> — the three (or more) pricing cards.</li>
			<li><strong>Testimonials</strong> — customer quotes and star ratings.</li>
			<li><strong>FAQs</strong> — question and answer pairs.</li>
			<li><strong>Process Steps</strong> — the "Steps With iMove360" numbered items.</li>
			<li><strong>Partner Logos</strong> — logos shown in "Our Partners".</li>
			<li><strong>Team Members</strong> — used on the About Us page.</li>
			<li><strong>Posts</strong> — your Blog / Articles.</li>
		</ul>
		<p>Each of these works exactly like writing a normal Post: click "Add New", fill in the title, description, and image, then Publish. Drag items up/down on their list page to reorder them (or set the "Order" number under Page Attributes).</p>

		<h2>4. Contact form submissions</h2>
		<p>Every message sent through the Contact Us form is emailed to you and also saved under <strong>Contact Enquiries</strong> in the left sidebar.</p>

		<h2>Need more help?</h2>
		<p>Keep this page bookmarked — it will always be here under the lightbulb icon in your dashboard menu.</p>
	</div>
	<?php
}
