/** @type {import('tailwindcss').Config} */
module.exports = {
  // CRUCIAL: O instalador da gem configura o conteúdo a ser lido aqui. 
  // O caminho padrão para views do Rails é:
  content: [
    './app/views/**/*.{html,erb}',
    './app/helpers/**/*.rb',
    './app/javascript/**/*.js',
    './app/assets/stylesheets/**/*.css',
  ],
  
  // SEÇÃO DE CUSTOMIZAÇÃO: 'theme'
  theme: {
    extend: {
      // CORES: Defina sua paleta
      colors: {
        blue: {
          600: '#0070F3', 
          700: '#0060D0',
        },
        gray: {
          100: '#F5F5F5', 
        }
      },
      // FONTES: Defina a tipografia
      fontFamily: {
        sans: ['Roboto', 'sans-serif'],
      }
    },
  },

  plugins: [],
}