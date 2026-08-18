<?php get_header(); ?>

<section class="page-hero">
	<div class="container center">
		<h1><?php the_title(); ?></h1>
	</div>
</section>

<section class="basic-page-content">
	<div class="container narrow">
		<?php while ( have_posts() ) : the_post(); ?>
			<?php if ( has_post_thumbnail() ) : ?>
				<div class="page-featured-image"><?php the_post_thumbnail( 'large' ); ?></div>
			<?php endif; ?>
			<div class="entry-content"><?php the_content(); ?></div>
		<?php endwhile; ?>
	</div>
</section>

<?php get_footer(); ?>
