# iMove360 — Custom WordPress Theme

A 100% custom-built WordPress theme for the iMove360 "Complete CRM for Auto
Transport Brokers" site. No third-party plugins are required — every dynamic
feature (custom content types, the contact form, image uploads, colors) is
built directly into the theme using WordPress core APIs.

## Installation

1. Zip the `imove360` folder (already provided as `imove360-theme.zip`).
2. In WordPress admin: **Appearance → Themes → Add New → Upload Theme**.
3. Upload the zip and click **Activate**.
4. On activation the theme automatically:
   - Creates the 6 pages: Home, About Us, Features, Pricing, Blog, Contact Us
   - Assigns the correct page template to each
   - Sets Home as the static front page and Blog as the posts page
   - Builds and assigns the main navigation menu
   - Seeds a few sample Features, FAQs, Steps and Pricing Plans so the site
     isn't empty on first load
5. Go to **Appearance → Customize** to set your logo, brand colors, and
   header/footer contact details.
6. Replace the sample content with your own via the **Pages** (hero content)
   and the sidebar menus (**Features, Pricing Plans, Testimonials, FAQs,
   Process Steps, Partner Logos, Team Members**).

A full walkthrough is also built into the Dashboard under
**How To Edit Site** (left sidebar, lightbulb icon) — written for a
non-technical client.

## What's "custom" vs "core WordPress"

| Feature | How it's built |
|---|---|
| Page layouts (Home/About/Features/Pricing/Contact) | Custom PHP page templates |
| Repeating content (features, pricing, testimonials, FAQs, steps, partners, team) | Custom Post Types (`inc/custom-post-types.php`) — edited like normal Posts |
| Editable text/images per page | Custom meta boxes (`inc/meta-boxes.php`) using the core Media Uploader — no ACF |
| Site-wide colors, header/footer info, socials | Theme Customizer (`inc/customizer.php`) — live preview, no code |
| Contact form | Custom form + `admin-post.php` handler (`inc/contact-form.php`) — emails the site admin and logs submissions under "Contact Enquiries" — no Contact Form 7/WPForms |
| FAQ accordion / mobile menu | Vanilla JS (`assets/js/main.js`) — no jQuery plugin dependency |

## File structure

```
imove360/
├── style.css                 (theme header + tiny reset)
├── functions.php             (theme setup, enqueue, includes)
├── header.php / footer.php
├── page-home.php             (Template: Home Page)
├── page-about.php            (Template: About Us Page)
├── page-features.php         (Template: Features Page)
├── page-pricing.php          (Template: Pricing Page)
├── page-contact.php          (Template: Contact Us Page)
├── page.php / index.php / single.php / archive.php / search.php / 404.php
├── single-imove_feature.php
├── comments.php
├── template-parts/
│   ├── contact-form.php
│   ├── pricing-grid.php
│   └── faq-list.php
├── inc/
│   ├── custom-post-types.php
│   ├── meta-boxes.php
│   ├── customizer.php
│   ├── contact-form.php
│   ├── template-tags.php
│   ├── theme-options-page.php
│   └── setup-wizard.php
└── assets/
    ├── css/style.css
    └── js/main.js
```

## Notes for a developer picking this up

- All colors are CSS custom properties on `:root`, populated from the
  Customizer in `imove360_dynamic_css()` (`inc/customizer.php`). Change the
  defaults there if you want different out-of-the-box brand colors.
- Add more editable fields to any page by extending the arrays in
  `imove360_field_map()` (`inc/meta-boxes.php`) — no new plugin or framework
  needed, just add an array entry.
- Add a brand-new repeating content type (e.g. "Case Studies") by copying the
  pattern in `imove360_register_cpts()`.
