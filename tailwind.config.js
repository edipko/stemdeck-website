/** Carried over from the inline tailwind.config the pages used with the CDN play script. */
module.exports = {
  content: ['./public/index.html', './public/terms.html', './public/privacy.html'],
  theme: {
    extend: {
      colors: {
        paper:  '#0a0f14',
        panel:  '#161c24',
        panel2: '#1f2832',
        ink:    '#f5f7fa',
        soft:   '#c5cdd6',
        muted:  '#6b7681',
        accent: '#06b6d4',
        grass:  '#22c55e',
        sun:    '#eab308',
        danger: '#ef4444',
      },
      fontFamily: {
        sans: ['Inter', 'system-ui', 'sans-serif'],
      },
    },
  },
};
