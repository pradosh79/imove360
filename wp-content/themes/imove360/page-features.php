<?php
/**
 * Template Name: Features Page
 */
get_header();
$id = get_the_ID();
?>

<section class="page-hero">
	<div class="container page-hero-grid">
		<div>
			<h1><?php echo esc_html( imove360_meta( 'hero_heading', $id, 'Powerful Features' ) ); ?></h1>
			<p><?php echo esc_html( imove360_meta( 'hero_text', $id ) ); ?></p>
		</div>
		<div class="page-hero-image"><?php echo imove360_image_by_id( imove360_meta( 'hero_image', $id ), 'imove360-hero' ); ?></div>
	</div>
</section>

<section class="features-section">
	<div class="container">
		<div class="features-grid">
			<?php foreach ( imove360_get_items( 'imove_feature', -1 ) as $f ) :
				$icon = imove360_meta( 'icon', $f->ID ); ?>
				<div class="feature-card">
					<div class="feature-icon">
						<?php echo $icon ? imove360_image_by_id( $icon, 'thumbnail' ) : '<span class="feature-icon-fallback">&#9733;</span>'; ?>
					</div>
					<h3><?php echo esc_html( get_the_title( $f ) ); ?></h3>
					<p><?php echo wp_kses_post( $f->post_content ); ?></p>
					<a class="feature-link" href="<?php echo esc_url( imove360_meta( 'link_url', $f->ID, get_permalink( $f ) ) ); ?>"><?php echo esc_html( imove360_meta( 'link_text', $f->ID, 'View In Detail' ) ); ?> &rarr;</a>
				</div>
			<?php endforeach; ?>
		</div>
	</div>
</section>

<section class="cta-band">
	<div class="container cta-band-inner">
		<h2><?php echo esc_html( imove360_meta( 'cta_heading', $id, 'See Every Feature In Action' ) ); ?></h2>
		<div class="hero-buttons">
			<a href="<?php echo esc_url( imove360_meta( 'cta_button_url', $id, home_url( '/contact-us' ) ) ); ?>" class="btn btn-dark"><?php echo esc_html( imove360_meta( 'cta_button_text', $id, 'Contact Us' ) ); ?></a>
		</div>
	</div>
</section>

<?php get_footer(); ?>
