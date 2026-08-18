<?php get_header(); ?>
<section class="page-hero">
	<div class="container center"><h1><?php the_archive_title(); ?></h1></div>
</section>
<section class="blog-listing-section">
	<div class="container">
		<?php if ( have_posts() ) : ?>
			<div class="articles-grid blog-grid">
				<?php while ( have_posts() ) : the_post(); ?>
					<a href="<?php the_permalink(); ?>" class="article-card">
						<?php if ( has_post_thumbnail() ) the_post_thumbnail( 'imove360-blog' ); ?>
						<h4><?php the_title(); ?></h4>
						<p><?php echo esc_html( wp_trim_words( get_the_excerpt(), 18 ) ); ?></p>
						<span class="read-more">Read More &rarr;</span>
					</a>
				<?php endwhile; ?>
			</div>
			<div class="pagination"><?php the_posts_pagination(); ?></div>
		<?php else : ?>
			<p>Nothing found.</p>
		<?php endif; ?>
	</div>
</section>
<?php get_footer(); ?>
