<div class="pricing-grid">
	<?php foreach ( imove360_get_items( 'imove_plan', 6 ) as $plan ) :
		$featured = imove360_meta( 'is_featured', $plan->ID ) === '1';
		$badge    = imove360_meta( 'badge_text', $plan->ID );
		$features = array_filter( array_map( 'trim', explode( "\n", imove360_meta( 'features_list', $plan->ID ) ) ) );
		?>
		<div class="pricing-card<?php echo $featured ? ' featured' : ''; ?>">
			<?php if ( $badge ) : ?><span class="pricing-badge"><?php echo esc_html( $badge ); ?></span><?php endif; ?>
			<h3><?php echo esc_html( get_the_title( $plan ) ); ?></h3>
			<p class="pricing-tagline"><?php echo esc_html( imove360_meta( 'tagline', $plan->ID ) ); ?></p>
			<div class="pricing-price">
				<?php if ( $price = imove360_meta( 'price', $plan->ID ) ) : ?>
					<span class="price-currency">$</span><span class="price-amount"><?php echo esc_html( $price ); ?></span><span class="price-period"><?php echo esc_html( imove360_meta( 'price_period', $plan->ID, '/month' ) ); ?></span>
				<?php endif; ?>
			</div>
			<p class="pricing-includes">Basic Plan Includes:</p>
			<ul class="pricing-features">
				<?php foreach ( $features as $line ) : ?>
					<li>&#10003; <?php echo esc_html( $line ); ?></li>
				<?php endforeach; ?>
			</ul>
			<a href="<?php echo esc_url( imove360_meta( 'button_url', $plan->ID, home_url( '/contact-us' ) ) ); ?>" class="btn <?php echo $featured ? 'btn-dark' : 'btn-primary'; ?>"><?php echo esc_html( imove360_meta( 'button_text', $plan->ID, 'Get Started' ) ); ?></a>
		</div>
	<?php endforeach; ?>
</div>
