<!DOCTYPE html>
<html <?php language_attributes(); ?>>
<head>
<meta charset="<?php bloginfo( 'charset' ); ?>">
<meta name="viewport" content="width=device-width, initial-scale=1">
<?php wp_head(); ?>
</head>
<body <?php body_class(); ?>>
<?php wp_body_open(); ?>

<div class="site-wrapper">

	<header class="site-header">

    <div class="container header-wrapper">

        <!-- LEFT COLUMN -->
        <div class="header-left">

            <div class="site-branding">
                <?php if ( has_custom_logo() ) : ?>
                    <?php the_custom_logo(); ?>
                <?php else : ?>
                    <a href="<?php echo esc_url(home_url('/')); ?>" class="site-title">
                        <?php bloginfo('name'); ?>
                    </a>
                <?php endif; ?>
            </div>

            <nav class="main-navigation">
                <?php
                if ( has_nav_menu( 'primary' ) ) {
                    wp_nav_menu( array(
                        'theme_location' => 'primary',
                        'container'      => false,
                        'menu_id'        => 'primary-menu',
                    ) );
                } else {
                    imove360_fallback_menu();
                }
                ?>
            </nav>

        </div>



        <!-- RIGHT COLUMN -->
        <div class="header-right">

            <!-- Email + Phone -->
            <div class="header-contact">
				
					<a href="mailto:<?php echo esc_attr(get_theme_mod('header_email')); ?>" class="header-contact-email">

						<img src="<?php echo esc_url(get_template_directory_uri() . '/assets/images/email.svg'); ?>" alt="email">

						<span><?php echo esc_html(get_theme_mod('header_email')); ?></span>

					</a>

                <span class="divider"></span>

                <?php if ( $phone = get_theme_mod('header_phone') ) : ?>

                    <a href="tel:<?php echo esc_attr(preg_replace('/[^0-9+]/','',$phone)); ?>">

                        <img src="<?php echo get_template_directory_uri(); ?>/assets/images/phone.svg" alt="phone">

                        <?php echo esc_html($phone); ?>

                    </a>

                <?php endif; ?>

            </div>



            <!-- Search + Language + Button -->

            <div class="header-actions">

                <div class="header-search">

                    <button class="search-toggle">

                        <svg width="18" height="18" viewBox="0 0 24 24">

                            <circle cx="11" cy="11" r="7" stroke="white" stroke-width="2"/>

                            <line x1="16" y1="16" x2="22" y2="22" stroke="white" stroke-width="2"/>

                        </svg>

                    </button>

                    <div class="search-dropdown">
                        <?php get_search_form(); ?>
                    </div>

                </div>



                <div class="header-language">

                    <select>

                        <option>Eng</option>

                    </select>

                </div>



                <a href="<?php echo esc_url(get_theme_mod('header_cta_url','#')); ?>"
                   class="header-cta-btn">

                    <?php echo esc_html(get_theme_mod('header_cta_text','Contact Us')); ?>

                </a>

            </div>

        </div>



        <!-- Mobile Toggle -->

        <button class="mobile-menu-toggle">

            <span></span>

            <span></span>

            <span></span>

        </button>

    </div>

</header>
