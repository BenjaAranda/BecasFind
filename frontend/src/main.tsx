import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import '@fontsource-variable/inter'
import './index.css'
import App from './App.tsx'

// Las fichas llegan con su canonical y og:url ya escritos (api/ficha.js); desde aquí los pone PageUrl en cada ruta.
document.querySelectorAll('head [data-inicial]').forEach(tag => tag.remove())

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <App />
  </StrictMode>,
)
