<?php
/**
 * Template Name: Pricing Page
 */
get_header();
$id = get_the_ID();
?>

<section class="page-hero">
	<div class="container">
		<div class="center">
			<h1><?php echo esc_html( imove360_meta( 'hero_heading', $id, 'Choose The Perfect Plan For Your Business' ) ); ?></h1>
			<p class="center"><?php echo esc_html( imove360_meta( 'hero_text', $id ) ); ?></p>
		</div>
	</div>
</section>

<section class="pricing-section">
	<div class="container">
		<?php get_template_part( 'template-parts/pricing-grid' ); ?>
	</div>
</section>

<section class="faq-section">
	<div class="container">
		<h2 class="section-heading center"><?php echo esc_html( imove360_meta( 'faq_heading', $id, 'Pricing Questions' ) ); ?></h2>
		<?php get_template_part( 'template-parts/faq-list' ); ?>
	</div>
</section>

<section class="cta-band">
	<div class="container cta-band-inner">
		<h2><?php echo esc_html( imove360_meta( 'cta_heading', $id, 'Still Not Sure Which Plan Fits?' ) ); ?></h2>
		<div class="hero-buttons">
			<a href="<?php echo esc_url( imove360_meta( 'cta_button_url', $id, home_url( '/contact-us' ) ) ); ?>" class="btn btn-dark"><?php echo esc_html( imove360_meta( 'cta_button_text', $id, 'Talk To Sales' ) ); ?></a>
		</div>
	</div>
</section>

<?php get_footer(); ?>
