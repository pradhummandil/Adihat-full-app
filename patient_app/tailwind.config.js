/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  darkMode: 'class',
  theme: {
    extend: {
      colors: {
        adihat: {
          emerald: '#10B981',
          'emerald-dark': '#059669',
          'emerald-deep': '#047857',
          mint: '#34D399',
          'mint-light': '#A7F3D0',
          'mint-soft': '#ECFDF5',
          slate: '#0F172A',
          'slate-deep': '#022C22',
          glass: 'rgba(255, 255, 255, 0.55)',
          'glass-border': 'rgba(255, 255, 255, 0.65)',
        }
      },
      fontFamily: {
        sans: ['Montserrat', 'Inter', '-apple-system', 'BlinkMacSystemFont', 'sans-serif'],
      },
      boxShadow: {
        'adihat-glow': '0 0 40px rgba(16, 185, 129, 0.25)',
        'adihat-glass': '0 20px 50px rgba(16, 185, 129, 0.12), 0 0 1px rgba(255, 255, 255, 0.5) inset',
        'adihat-floating': '0 30px 60px -12px rgba(5, 150, 105, 0.25)',
        'adihat-inner': 'inset 0 2px 4px 0 rgba(255, 255, 255, 0.6)',
      },
      backdropBlur: {
        'vision': '24px',
        'vision-heavy': '40px',
      },
      animation: {
        'pulse-slow': 'pulse 4s cubic-bezier(0.4, 0, 0.6, 1) infinite',
        'float-slow': 'float 8s ease-in-out infinite',
        'spin-slow': 'spin 16s linear infinite',
      },
      keyframes: {
        float: {
          '0%, 100%': { transform: 'translateY(0px) rotate(0deg)' },
          '50%': { transform: 'translateY(-12px) rotate(1deg)' },
        }
      }
    },
  },
  plugins: [],
}
