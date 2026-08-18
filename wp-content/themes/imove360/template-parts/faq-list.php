<div class="faq-grid">
	<?php $i = 0; foreach ( imove360_get_items( 'imove_faq', 10 ) as $faq ) : $i++; ?>
		<div class="faq-item">
			<button class="faq-question" aria-expanded="false">
				<span><?php echo esc_html( get_the_title( $faq ) ); ?></span>
				<span class="faq-toggle">+</span>
			</button>
			<div class="faq-answer">
				<p><?php echo wp_kses_post( $faq->post_content ); ?></p>
			</div>
		</div>
	<?php endforeach; ?>
</div>
