<?php
/**
 * Template Name: Contact Us Page
 */
get_header();
$id = get_the_ID();
?>

<section class="page-hero">
	<div class="container">
		<div class="center">
			<h1><?php echo esc_html( imove360_meta( 'hero_heading', $id, 'Get In Touch' ) ); ?></h1>
			<p class="center"><?php echo esc_html( imove360_meta( 'hero_text', $id ) ); ?></p>
		</div>
	</div>
</section>

<section class="contact-section">
	<div class="container contact-grid">
		<div class="contact-copy">
			<?php get_template_part( 'template-parts/contact-form' ); ?>
		</div>
		<div class="contact-details">
			<?php if ( $img = imove360_meta( 'office_image', $id ) ) : ?>
				<?php echo imove360_image_by_id( $img, 'large', 'contact-office-img' ); ?>
			<?php endif; ?>
			<ul class="contact-info-list">
				<?php if ( $addr = get_theme_mod( 'footer_address' ) ) : ?><li><strong>Address:</strong> <?php echo esc_html( $addr ); ?></li><?php endif; ?>
				<?php if ( $email = get_theme_mod( 'footer_email' ) ) : ?><li><strong>Email:</strong> <a href="mailto:<?php echo esc_attr( $email ); ?>"><?php echo esc_html( $email ); ?></a></li><?php endif; ?>
				<?php if ( $phone = get_theme_mod( 'footer_phone' ) ) : ?><li><strong>Phone:</strong> <a href="tel:<?php echo esc_attr( preg_replace( '/[^0-9+]/', '', $phone ) ); ?>"><?php echo esc_html( $phone ); ?></a></li><?php endif; ?>
			</ul>
			<?php if ( $map = imove360_meta( 'map_embed', $id ) ) : ?>
				<div class="contact-map"><iframe src="<?php echo esc_url( $map ); ?>" loading="lazy" style="border:0;width:100%;height:300px;" allowfullscreen></iframe></div>
			<?php endif; ?>
		</div>
	</div>
</section>

<?php get_footer(); ?>
