<?php
if ( ! defined( 'ABSPATH' ) ) exit;

function imove360_stars( $rating = 5 ) {
	$rating = max( 1, min( 5, intval( $rating ) ) );
	$out = '<div class="stars" aria-label="' . esc_attr( $rating . ' out of 5 stars' ) . '">';
	for ( $i = 1; $i <= 5; $i++ ) {
		$out .= $i <= $rating ? '<span class="star filled">&#9733;</span>' : '<span class="star">&#9733;</span>';
	}
	$out .= '</div>';
	echo $out; // phpcs:ignore
}

/**
 * Turns a YouTube/Vimeo URL or an mp4 URL into embeddable markup.
 */
function imove360_video_embed( $url ) {
	if ( empty( $url ) ) return '';
	if ( preg_match( '/(?:youtu\.be\/|youtube\.com.*(?:\?v=|\/embed\/|\/v\/))([^\?&"\'>]+)/', $url, $m ) ) {
		return '<iframe src="https://www.youtube.com/embed/' . esc_attr( $m[1] ) . '" title="Video" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" allowfullscreen loading="lazy"></iframe>';
	}
	if ( preg_match( '/vimeo\.com\/(\d+)/', $url, $m ) ) {
		return '<iframe src="https://player.vimeo.com/video/' . esc_attr( $m[1] ) . '" title="Video" frameborder="0" allow="autoplay; fullscreen; picture-in-picture" allowfullscreen loading="lazy"></iframe>';
	}
	return '<video controls preload="metadata" src="' . esc_url( $url ) . '"></video>';
}

function imove360_image_by_id( $attachment_id, $size = 'large', $class = '', $alt = '' ) {
	if ( ! $attachment_id ) return '';
	return wp_get_attachment_image( $attachment_id, $size, false, array( 'class' => $class, 'alt' => $alt ?: get_the_title( $attachment_id ) ) );
}
