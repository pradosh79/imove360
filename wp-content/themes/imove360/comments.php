<?php if ( post_password_required() ) return; ?>
<div class="comments-section">
	<?php if ( have_comments() ) : ?>
		<h3><?php comments_number( 'No Comments', '1 Comment', '% Comments' ); ?></h3>
		<ul class="comment-list"><?php wp_list_comments( array( 'style' => 'ul' ) ); ?></ul>
		<?php the_comments_pagination(); ?>
	<?php endif; ?>
	<?php comment_form(); ?>
</div>
