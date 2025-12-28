/** @type {import('tailwindcss').Config} */
module.exports = {
  darkMode: 'class',
  content: [
    './pages/**/*.{js,ts,jsx,tsx,mdx}',
    './components/**/*.{js,ts,jsx,tsx,mdx}',
    './app/**/*.{js,ts,jsx,tsx,mdx}',
  ],
  theme: {
    extend: {
      fontFamily: {
        nexa: ['Nexa', 'Nexa Regular', 'Nunito', 'sans-serif'],
        sans: ['Nexa', 'Nexa Regular', 'Nunito', 'sans-serif'],
      },
      colors: {
        // Dashboard wellness colors - Light mode
        'wellness-bg': '#E8D5C4',
        'wellness-card': '#FFFFFF',
        'wellness-text-primary': '#5A4635',
        'wellness-text-secondary': '#8A7663',
        'wellness-border': '#D4B8A0',
        'wellness-rose': '#DDA6A0',
        'wellness-sage': '#A8C3A1',
        'wellness-primary': '#C57B57',
        'wellness-terracotta': '#C57B57',
        
        // Dashboard wellness colors - Dark mode
        'wellness-bg-dark': '#2B1F19',
        'wellness-card-dark': '#3A2A23',
        'wellness-text-primary-dark': '#F7EFE9',
        'wellness-text-secondary-dark': '#D6C7BD',
        'wellness-border-dark': '#4A382F',
        'wellness-rose-dark': '#B88782',
        'wellness-sage-dark': '#7C9C77',
        'wellness-primary-dark': '#A86B4E',
        
        // Original yoga colors (for backward compatibility)
        'yoga-bg-light': '#E8D5C4',
        'yoga-card-light': '#FFFFFF',
        'yoga-border-light': '#D4B8A0',
        'yoga-heading-light': '#5C4B44',
        'yoga-text-light': '#6D5E58',
        'yoga-primary': '#C47F5E',
        'yoga-primary-hover': '#B36F50',
        'yoga-secondary-light': '#E6D9D0',
        'yoga-accent-light': '#D6A88F',
        
        // Dark mode colors
        'yoga-bg-dark': '#1A1513',
        'yoga-card-dark': '#2A2422',
        'yoga-border-dark': '#4D3F38',
        'yoga-heading-dark': '#F3E5D8',
        'yoga-text-dark': '#D8C7BC',
        'yoga-primary-dark': '#D6A88F',
        'yoga-primary-dark-hover': '#C7977F',
        'yoga-secondary-dark': '#4D3F38',
        'yoga-accent-dark': '#C47F5E',
      },
      animation: {
        'fade-in': 'fadeIn 0.5s ease-in',
        'slide-up': 'slideUp 0.5s ease-out',
        'scale-in': 'scaleIn 0.3s ease-out',
        'bounce-slow': 'bounce 3s infinite',
      },
      keyframes: {
        fadeIn: {
          '0%': { opacity: '0' },
          '100%': { opacity: '1' },
        },
        slideUp: {
          '0%': { transform: 'translateY(20px)', opacity: '0' },
          '100%': { transform: 'translateY(0)', opacity: '1' },
        },
        scaleIn: {
          '0%': { transform: 'scale(0.9)', opacity: '0' },
          '100%': { transform: 'scale(1)', opacity: '1' },
        },
      },
      backdropBlur: {
        xs: '2px',
      },
    },
  },
  plugins: [],
}

