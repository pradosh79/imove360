<?php get_header(); ?>

<section class="page-hero">
	<div class="container center">
		<h1><?php echo is_home() ? 'Blog' : 'Search Results'; ?></h1>
		<p><?php echo is_home() ? 'Turn More Leads Into Successful Moves' : 'Results for: ' . esc_html( get_search_query() ); ?></p>
	</div>
</section>

<section class="blog-listing-section">
	<div class="container blog-layout">
		<div class="blog-main">
			<?php if ( have_posts() ) : ?>
				<div class="articles-grid blog-grid">
					<?php while ( have_posts() ) : the_post(); ?>
						<a href="<?php the_permalink(); ?>" class="article-card">
							<?php if ( has_post_thumbnail() ) the_post_thumbnail( 'imove360-blog' ); ?>
							<span class="article-date"><?php echo get_the_date(); ?></span>
							<h4><?php the_title(); ?></h4>
							<p><?php echo esc_html( wp_trim_words( get_the_excerpt(), 18 ) ); ?></p>
							<span class="read-more">Read More &rarr;</span>
						</a>
					<?php endwhile; ?>
				</div>
				<div class="pagination"><?php the_posts_pagination( array( 'prev_text' => '&larr; Previous', 'next_text' => 'Next &rarr;' ) ); ?></div>
			<?php else : ?>
				<p>No articles found yet. Check back soon!</p>
			<?php endif; ?>
		</div>
		<aside class="blog-sidebar">
			<?php if ( is_active_sidebar( 'blog-sidebar' ) ) { dynamic_sidebar( 'blog-sidebar' ); } else { get_search_form(); } ?>
		</aside>
	</div>
</section>

<?php get_footer(); ?>
