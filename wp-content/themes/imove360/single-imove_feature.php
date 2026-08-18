<?php get_header(); $id = get_the_ID(); ?>
<section class="page-hero">
	<div class="container center">
		<h1><?php the_title(); ?></h1>
	</div>
</section>
<section class="basic-page-content">
	<div class="container narrow">
		<?php if ( $icon = imove360_meta( 'icon', $id ) ) : ?>
			<div class="feature-icon large"><?php echo imove360_image_by_id( $icon, 'medium' ); ?></div>
		<?php endif; ?>
		<div class="entry-content"><?php the_content(); ?></div>
		<a href="<?php echo esc_url( home_url( '/features' ) ); ?>" class="btn btn-primary">&larr; Back To All Features</a>
	</div>
</section>
<?php get_footer(); ?>
