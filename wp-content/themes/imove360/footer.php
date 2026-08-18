	<footer class="site-footer">
		

		<div class="footer-main">
			<div class="container footer-grid">
				<div class="footer-col footer-brand">
					<?php if ( has_custom_logo() ) : the_custom_logo(); else : ?>
						<span class="site-title light"><?php bloginfo( 'name' ); ?></span>
					<?php endif; ?>
					<p><?php echo esc_html( get_theme_mod( 'footer_tagline', 'The Complete CRM For Auto Transport Brokers' ) ); ?></p>
					<div class="footer-social">
						<?php
						$socials = array( 'header_facebook' => 'f', 'header_twitter' => 'x', 'header_linkedin' => 'in', 'header_instagram' => 'ig' );
						foreach ( $socials as $mod => $label ) :
							$url = get_theme_mod( $mod );
							if ( $url ) : ?>
								<a href="<?php echo esc_url( $url ); ?>" target="_blank" rel="noopener"><?php echo esc_html( $label ); ?></a>
							<?php endif;
						endforeach; ?>
					</div>
				</div>

				<div class="footer-col">
					<h4>Contact Us</h4>
					<ul>
						<?php if ( $addr = get_theme_mod( 'footer_address' ) ) : ?><li><?php echo esc_html( $addr ); ?></li><?php endif; ?>
						<?php if ( $email = get_theme_mod( 'footer_email' ) ) : ?><li><a href="mailto:<?php echo esc_attr( $email ); ?>"><?php echo esc_html( $email ); ?></a></li><?php endif; ?>
						<?php if ( $phone = get_theme_mod( 'footer_phone' ) ) : ?><li><a href="tel:<?php echo esc_attr( preg_replace( '/[^0-9+]/', '', $phone ) ); ?>"><?php echo esc_html( $phone ); ?></a></li><?php endif; ?>
					</ul>
				</div>

				<div class="footer-col">
					<h4>Quick Links</h4>
					<?php if ( has_nav_menu( 'footer' ) ) : wp_nav_menu( array( 'theme_location' => 'footer', 'container' => false, 'menu_class' => 'footer-menu' ) ); else : ?>
						<ul class="footer-menu">
							<li><a href="<?php echo esc_url( home_url( '/' ) ); ?>">Home</a></li>
							<li><a href="<?php echo esc_url( home_url( '/about-us' ) ); ?>">About Us</a></li>
							<li><a href="<?php echo esc_url( home_url( '/features' ) ); ?>">Features</a></li>
							<li><a href="<?php echo esc_url( home_url( '/pricing' ) ); ?>">Pricing</a></li>
							<li><a href="<?php echo esc_url( home_url( '/blog' ) ); ?>">Blog</a></li>
							<li><a href="<?php echo esc_url( home_url( '/contact-us' ) ); ?>">Contact Us</a></li>
						</ul>
					<?php endif; ?>
				</div>

				<div class="footer-col">
					<h4>Features</h4>
					<?php if ( has_nav_menu( 'footer-features' ) ) : wp_nav_menu( array( 'theme_location' => 'footer-features', 'container' => false, 'menu_class' => 'footer-menu' ) ); else :
						$feats = imove360_get_items( 'imove_feature', 5 ); ?>
						<ul class="footer-menu">
							<?php foreach ( $feats as $f ) : ?>
								<li><a href="<?php echo esc_url( get_permalink( $f ) ); ?>"><?php echo esc_html( get_the_title( $f ) ); ?></a></li>
							<?php endforeach; ?>
						</ul>
					<?php endif; ?>
				</div>
			</div>

			<div class="container footer-bottom">
				<p><?php echo esc_html( get_theme_mod( 'footer_copyright', '© ' . date( 'Y' ) . ' iMove360. All Rights Reserved.' ) ); ?></p>
			</div>
		</div>
	</footer>

</div><!-- .site-wrapper -->

<?php wp_footer(); ?>
</body>
</html>
