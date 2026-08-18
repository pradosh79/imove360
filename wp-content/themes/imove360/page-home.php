<?php
/**
 * Template Name: Home Page
 */
get_header();
$id = get_the_ID();
?>

<!-- HERO -->
<section class="hero-section">
	<div class="container hero-grid">
		<div class="hero-content">
			<h1><?php echo esc_html( imove360_meta( 'hero_heading', $id, 'The Complete CRM For' ) ); ?><br>
				<span class="highlight"><?php echo esc_html( imove360_meta( 'hero_heading_highlight', $id, 'Auto Transport Brokers' ) ); ?></span></h1>
			<p><?php echo esc_html( imove360_meta( 'hero_text', $id ) ); ?></p>
			<div class="hero-buttons">
				<a class="btn btn-primary" href="<?php echo esc_url( imove360_meta( 'hero_button1_url', $id, '#' ) ); ?>"><?php echo esc_html( imove360_meta( 'hero_button1_text', $id, 'Contact Us' ) ); ?></a>
				<a class="btn btn-outline-dark" href="<?php echo esc_url( imove360_meta( 'hero_button2_url', $id, '#' ) ); ?>"><?php echo esc_html( imove360_meta( 'hero_button2_text', $id, 'Explore Features' ) ); ?></a>
			</div>
		</div>
		<div class="hero-image">
			<?php echo imove360_image_by_id( imove360_meta( 'hero_image', $id ), 'imove360-hero', 'hero-img' ); ?>
		</div>
	</div>
</section>

<!-- VIDEO / MANAGE EVERY MOVE -->
<section class="video-section">
	<div class="container">
		<h2 class="section-heading center"><?php echo esc_html( imove360_meta( 'video_heading', $id, 'Manage Every Move From' ) ); ?> <span class="highlight"><?php echo esc_html( imove360_meta( 'video_heading_highlight', $id, 'Lead To Delivery' ) ); ?></span> <?php echo esc_html( imove360_meta( 'video_heading_after', $id ) ); ?></h2>
		<div class="video-wrap">
			<?php
			$video_url = imove360_meta( 'video_url', $id );
			if ( $video_url ) {
				echo imove360_video_embed( $video_url ); // phpcs:ignore
			} else {
				echo imove360_image_by_id( imove360_meta( 'video_poster', $id ), 'large', 'video-poster' );
			}
			?>
		</div>
		<p class="center muted"><?php echo esc_html( imove360_meta( 'video_text', $id ) ); ?></p>
		<div class="hero-buttons center">
			<a class="btn btn-primary" href="<?php echo esc_url( imove360_meta( 'hero_button1_url', $id, '#' ) ); ?>">Contact Us</a>
			<a class="btn btn-outline" href="<?php echo esc_url( home_url( '/pricing' ) ); ?>">Our Works</a>
		</div>
	</div>
</section>

<!-- FEATURES -->
<section class="features-section">
	<div class="container">
		<h2 class="section-heading center">Powerful <span class="highlight"><?php echo esc_html( str_replace( 'Powerful ', '', imove360_meta( 'features_heading', $id, 'Powerful Features' ) ) ); ?></span></h2>
		<p class="center muted"><?php echo esc_html( imove360_meta( 'features_subheading', $id, 'We Help Auto Transport Brokers Run Their Entire Business From One Dashboard' ) ); ?></p>

		<div class="features-grid">
			<?php
			$features = imove360_get_items( 'imove_feature', 9 );
			foreach ( $features as $f ) :
				$icon = imove360_meta( 'icon', $f->ID );
				?>
				<div class="feature-card">
					<div class="feature-icon">
						<?php echo $icon ? imove360_image_by_id( $icon, 'thumbnail' ) : '<span class="feature-icon-fallback">&#9733;</span>'; ?>
					</div>
					<h3><?php echo esc_html( get_the_title( $f ) ); ?></h3>
					<p><?php echo esc_html( wp_trim_words( $f->post_content, 16 ) ); ?></p>
					<a class="feature-link" href="<?php echo esc_url( imove360_meta( 'link_url', $f->ID, get_permalink( $f ) ) ); ?>"><?php echo esc_html( imove360_meta( 'link_text', $f->ID, 'View In Detail' ) ); ?> &rarr;</a>
				</div>
			<?php endforeach; ?>
		</div>
		<div class="center" style="margin-top:30px;">
			<a href="<?php echo esc_url( home_url( '/features' ) ); ?>" class="btn btn-dark">Explore All</a>
		</div>
	</div>
</section>

<!-- PRICING -->
<section class="pricing-section">
	<div class="container">
		<h2 class="section-heading center"><?php echo esc_html( imove360_meta( 'pricing_heading', $id, 'Choose The' ) ); ?> <span class="highlight"><?php echo esc_html( imove360_meta( 'pricing_heading_highlight', $id, 'Perfect Plan' ) ); ?></span> <?php echo esc_html( imove360_meta( 'pricing_heading_after', $id, 'For Your Business' ) ); ?></h2>
		<p class="center muted"><?php echo esc_html( imove360_meta( 'pricing_subheading', $id ) ); ?></p>
		<?php get_template_part( 'template-parts/pricing-grid' ); ?>
	</div>
</section>

<!-- PARTNERS -->
<section class="partners-section">
	<div class="container">
		<h2 class="section-heading center"><?php echo esc_html( imove360_meta( 'partners_heading', $id, 'Our Partners' ) ); ?></h2>
		<div class="partners-row">
			<?php foreach ( imove360_get_items( 'imove_partner', 8 ) as $p ) :
				$url = imove360_meta( 'link_url', $p->ID, '#' ); ?>
				<a href="<?php echo esc_url( $url ); ?>" class="partner-logo" target="_blank" rel="noopener">
					<?php echo get_the_post_thumbnail( $p, 'medium' ); ?>
				</a>
			<?php endforeach; ?>
		</div>
	</div>
</section>

<!-- WHY CHOOSE US -->
<section class="why-section">
	<div class="container why-grid">
		<div class="why-content">
			<h2 class="section-heading"><?php echo esc_html( imove360_meta( 'why_heading', $id, 'Why Choose Us' ) ); ?></h2>
			<p><?php echo esc_html( imove360_meta( 'why_text', $id ) ); ?></p>
			<?php for ( $i = 1; $i <= 3; $i++ ) :
				$icon = imove360_meta( "why_point{$i}_icon", $id ); ?>
				<div class="why-point">
					<span class="why-icon">
						<?php echo $icon ? imove360_image_by_id( $icon, 'thumbnail' ) : '&#10003;'; ?>
					</span>
					<div>
						<h4><?php echo esc_html( imove360_meta( "why_point{$i}_title", $id ) ); ?></h4>
						<p><?php echo esc_html( imove360_meta( "why_point{$i}_text", $id ) ); ?></p>
					</div>
				</div>
			<?php endfor; ?>
		</div>
		<div class="why-content dark-card">
			<h3><?php echo esc_html( imove360_meta( 'leads_heading', $id, 'From Leads To Deliveries' ) ); ?></h3>
			<p><?php echo esc_html( imove360_meta( 'leads_text', $id ) ); ?></p>
			<div class="stat-row">
				<div class="stat"><strong><?php echo esc_html( imove360_meta( 'stat1_number', $id, 'Lorem+' ) ); ?></strong><span><?php echo esc_html( imove360_meta( 'stat1_label', $id, 'Deliveries Completed' ) ); ?></span></div>
				<div class="stat"><strong><?php echo esc_html( imove360_meta( 'stat2_number', $id, 'Lorem+' ) ); ?></strong><span><?php echo esc_html( imove360_meta( 'stat2_label', $id, 'New Leads' ) ); ?></span></div>
			</div>
			<a href="<?php echo esc_url( imove360_meta( 'hero_button1_url', $id, '#' ) ); ?>" class="btn btn-primary">Contact Us</a>
		</div>
	</div>
</section>

<!-- STEPS -->
<section class="steps-section">
	<div class="container">
		<h2 class="section-heading center">Steps With <span class="highlight">iMove360</span></h2>
		<p class="center muted"><?php echo esc_html( imove360_meta( 'steps_subheading', $id ) ); ?></p>
		<div class="steps-row">
			<?php
			$steps = imove360_get_items( 'imove_step', 6 );
			$total = count( $steps );
			$i = 1;
			foreach ( $steps as $s ) : ?>
				<div class="step-card">
					<span class="step-number"><?php echo esc_html( $i ); ?></span>
					<h4><?php echo esc_html( get_the_title( $s ) ); ?></h4>
					<p><?php echo esc_html( wp_trim_words( $s->post_content, 10 ) ); ?></p>
				</div>
				<?php if ( $i < $total ) : ?>
					<span class="step-arrow" aria-hidden="true">&#8594;</span>
				<?php endif; ?>
				<?php $i++; ?>
			<?php endforeach; ?>
		</div>
		<div class="center" style="margin-top:20px;">
			<a href="<?php echo esc_url( imove360_meta( 'hero_button1_url', $id, '#' ) ); ?>" class="btn btn-dark">Get In Touch</a>
			<a href="<?php echo esc_url( home_url( '/features' ) ); ?>" class="btn btn-outline-dark">Know More</a>
		</div>
	</div>
</section>

<!-- DASHBOARD -->
<section class="dashboard-section">
	<div class="container">
		<h2 class="section-heading center"><?php echo esc_html( imove360_meta( 'dashboard_heading', $id, 'Streamlined Dashboard For' ) ); ?> <span class="highlight"><?php echo esc_html( imove360_meta( 'dashboard_heading_highlight', $id, 'Complete Control' ) ); ?></span> <?php echo esc_html( imove360_meta( 'dashboard_heading_after', $id ) ); ?></h2>
		<p class="center muted"><?php echo esc_html( imove360_meta( 'dashboard_subheading', $id ) ); ?></p>
		<div class="dashboard-grid">
			<div class="dashboard-copy">
				<h3><?php echo esc_html( imove360_meta( 'dashboard_box_heading', $id ) ); ?></h3>
				<p><?php echo esc_html( imove360_meta( 'dashboard_box_text', $id ) ); ?></p>
				<ul class="check-list">
					<?php for ( $i = 1; $i <= 5; $i++ ) :
						$point = imove360_meta( "dashboard_point{$i}", $id );
						if ( $point ) : ?><li>&#10003; <?php echo esc_html( $point ); ?></li><?php endif;
					endfor; ?>
				</ul>
				<a href="<?php echo esc_url( home_url( '/features' ) ); ?>" class="btn btn-primary">Explore Features</a>
			</div>
			<div class="dashboard-image">
				<?php echo imove360_image_by_id( imove360_meta( 'dashboard_image', $id ), 'large' ); ?>
			</div>
		</div>
	</div>
</section>

<!-- TESTIMONIALS -->
<section class="testimonials-section">
	<div class="container">
		<h2 class="section-heading center"><?php echo esc_html( imove360_meta( 'testimonials_heading', $id, 'Testimonials' ) ); ?></h2>
		<p class="center muted"><?php echo esc_html( imove360_meta( 'testimonials_subheading', $id ) ); ?></p>
		<div class="testimonials-row">
			<?php foreach ( imove360_get_items( 'imove_testimonial', 6 ) as $t ) : ?>
				<div class="testimonial-card">
					<?php imove360_stars( imove360_meta( 'rating', $t->ID, 5 ) ); ?>
					<p>&ldquo;<?php echo esc_html( wp_strip_all_tags( $t->post_content ) ); ?>&rdquo;</p>
					<div class="testimonial-author">
						<?php echo get_the_post_thumbnail( $t, 'thumbnail' ); ?>
						<div><strong><?php echo esc_html( get_the_title( $t ) ); ?></strong><span><?php echo esc_html( imove360_meta( 'role', $t->ID ) ); ?></span></div>
					</div>
				</div>
			<?php endforeach; ?>
		</div>
	</div>
</section>

<!-- FAQ -->
<section class="faq-section">
	<div class="container">
		<h2 class="section-heading center"><?php echo esc_html( imove360_meta( 'faq_heading', $id, 'Frequently Asked Questions' ) ); ?></h2>
		<p class="center muted"><?php echo esc_html( imove360_meta( 'faq_subheading', $id ) ); ?></p>
		<?php get_template_part( 'template-parts/faq-list' ); ?>
	</div>
</section>

<!-- CONTACT -->
<section class="contact-section" id="get-in-touch">
	<div class="container contact-grid">
		<div class="contact-copy">
			<h2>Get In Touch</h2>
			<?php get_template_part( 'template-parts/contact-form' ); ?>
		</div>
	</div>
</section>

<!-- ARTICLES -->
<section class="articles-section">
	<div class="container">
		<h2 class="section-heading center"><?php echo esc_html( imove360_meta( 'articles_heading', $id, 'Articles' ) ); ?></h2>
		<p class="center muted"><?php echo esc_html( imove360_meta( 'articles_subheading', $id, 'Turn More Leads Into Successful Moves' ) ); ?></p>
		<div class="articles-grid">
			<?php
			$blog_posts = get_posts( array( 'post_type' => 'post', 'posts_per_page' => 4 ) );
			foreach ( $blog_posts as $post ) : setup_postdata( $post ); ?>
				<a href="<?php the_permalink(); ?>" class="article-card">
					<?php if ( has_post_thumbnail() ) the_post_thumbnail( 'imove360-blog' ); ?>
					<h4><?php the_title(); ?></h4>
					<p><?php echo esc_html( wp_trim_words( get_the_excerpt(), 14 ) ); ?></p>
					<span class="read-more">Read More &rarr;</span>
				</a>
			<?php endforeach; wp_reset_postdata(); ?>
		</div>
	</div>
</section>

<!-- CTA -->
<section class="cta-band">
	<div class="container cta-band-inner">
		<h2><?php echo esc_html( imove360_meta( 'cta_heading', $id, 'Turn More Leads Into Successful Moves' ) ); ?></h2>
		<div class="hero-buttons">
			<a href="<?php echo esc_url( imove360_meta( 'cta_button1_url', $id, '#' ) ); ?>" class="btn btn-dark"><?php echo esc_html( imove360_meta( 'cta_button1_text', $id, 'Get In Touch' ) ); ?></a>
			<a href="<?php echo esc_url( imove360_meta( 'cta_button2_url', $id, home_url( '/features' ) ) ); ?>" class="btn btn-outline-dark"><?php echo esc_html( imove360_meta( 'cta_button2_text', $id, 'Explore Features' ) ); ?></a>
		</div>
	</div>
</section>

<?php get_footer(); ?>
