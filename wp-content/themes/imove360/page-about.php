<?php
/**
 * Template Name: About Us Page
 */
get_header();
$id = get_the_ID();
?>

<section class="page-hero">
	<div class="container page-hero-grid">
		<div>
			<h1><?php echo esc_html( imove360_meta( 'hero_heading', $id, 'About Us' ) ); ?></h1>
			<p><?php echo esc_html( imove360_meta( 'hero_text', $id ) ); ?></p>
		</div>
		<div class="page-hero-image"><?php echo imove360_image_by_id( imove360_meta( 'hero_image', $id ), 'imove360-hero' ); ?></div>
	</div>
</section>

<section class="story-section">
	<div class="container story-grid">
		<div class="story-image"><?php echo imove360_image_by_id( imove360_meta( 'story_image', $id ), 'large' ); ?></div>
		<div class="story-copy">
			<h2 class="section-heading"><?php echo esc_html( imove360_meta( 'story_heading', $id, 'Our Story' ) ); ?></h2>
			<p><?php echo esc_html( imove360_meta( 'story_text', $id ) ); ?></p>
		</div>
	</div>
</section>

<section class="mission-vision-section">
	<div class="container mv-grid">
		<div class="mv-card">
			<h3><?php echo esc_html( imove360_meta( 'mission_title', $id, 'Our Mission' ) ); ?></h3>
			<p><?php echo esc_html( imove360_meta( 'mission_text', $id ) ); ?></p>
		</div>
		<div class="mv-card">
			<h3><?php echo esc_html( imove360_meta( 'vision_title', $id, 'Our Vision' ) ); ?></h3>
			<p><?php echo esc_html( imove360_meta( 'vision_text', $id ) ); ?></p>
		</div>
	</div>
</section>

<section class="stats-section">
	<div class="container stats-row">
		<?php for ( $i = 1; $i <= 3; $i++ ) : ?>
			<div class="stat-block">
				<strong><?php echo esc_html( imove360_meta( "stat{$i}_number", $id ) ); ?></strong>
				<span><?php echo esc_html( imove360_meta( "stat{$i}_label", $id ) ); ?></span>
			</div>
		<?php endfor; ?>
	</div>
</section>

<section class="team-section">
	<div class="container">
		<h2 class="section-heading center"><?php echo esc_html( imove360_meta( 'team_heading', $id, 'Meet Our Team' ) ); ?></h2>
		<p class="center muted"><?php echo esc_html( imove360_meta( 'team_subheading', $id ) ); ?></p>
		<div class="team-grid">
			<?php foreach ( imove360_get_items( 'imove_team', 8 ) as $member ) : ?>
				<div class="team-card">
					<?php echo get_the_post_thumbnail( $member, 'imove360-card' ); ?>
					<h4><?php echo esc_html( get_the_title( $member ) ); ?></h4>
					<span class="team-role"><?php echo esc_html( imove360_meta( 'role', $member->ID ) ); ?></span>
					<?php if ( $social = imove360_meta( 'social_url', $member->ID ) ) : ?>
						<a href="<?php echo esc_url( $social ); ?>" target="_blank" rel="noopener" class="team-social">LinkedIn &rarr;</a>
					<?php endif; ?>
				</div>
			<?php endforeach; ?>
		</div>
	</div>
</section>

<section class="cta-band">
	<div class="container cta-band-inner">
		<h2><?php echo esc_html( imove360_meta( 'cta_heading', $id, 'Ready To Grow Your Brokerage?' ) ); ?></h2>
		<div class="hero-buttons">
			<a href="<?php echo esc_url( imove360_meta( 'cta_button_url', $id, home_url( '/contact-us' ) ) ); ?>" class="btn btn-dark"><?php echo esc_html( imove360_meta( 'cta_button_text', $id, 'Contact Us' ) ); ?></a>
		</div>
	</div>
</section>

<?php get_footer(); ?>
