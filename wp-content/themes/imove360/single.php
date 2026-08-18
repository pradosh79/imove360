<?php get_header(); ?>

<section class="page-hero">
	<div class="container center">
		<?php while ( have_posts() ) : the_post(); ?>
			<h1><?php the_title(); ?></h1>
			<p class="muted">By <?php the_author(); ?> &middot; <?php echo get_the_date(); ?></p>
		<?php endwhile; ?>
	</div>
</section>

<section class="single-post-section">
	<div class="container narrow">
		<?php while ( have_posts() ) : the_post(); ?>
			<?php if ( has_post_thumbnail() ) : ?>
				<div class="page-featured-image"><?php the_post_thumbnail( 'large' ); ?></div>
			<?php endif; ?>
			<div class="entry-content"><?php the_content(); ?></div>
			<?php
			wp_link_pages();
			if ( comments_open() || get_comments_number() ) {
				comments_template();
			}
			?>
		<?php endwhile; ?>
	</div>
</section>

<?php get_footer(); ?>
