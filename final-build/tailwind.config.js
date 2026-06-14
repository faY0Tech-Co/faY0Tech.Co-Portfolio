module.exports = {
  content: [
    "./index.html",
    "./src/**/*.{js,jsx}",
  ],
  theme: {
    extend: {
      colors: {
        primary: '#00F5FF',
        accent: '#D4AF37',
        dark: '#0A0A0A',
        surface: '#111111',
        muted: '#9CA3AF'
      },
      fontFamily: {
        inter: ['Inter', 'sans-serif'],
      },
      backdropBlur: {
        lg: '18px',
      }
    },
  },
  plugins: [],
}
