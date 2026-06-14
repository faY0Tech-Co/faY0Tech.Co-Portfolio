# 🚀 faY0Tech Co. Portfolio — 3D React + Vite Build

Production-ready portfolio website for **Sanusi Oluwafisayomi Samuel** (faY0Tech Co.)  
A full-stack web developer specializing in high-converting business websites.

---

## 🎯 Quick Start

### Prerequisites
- Node.js 16+ & npm
- Modern web browser (Chrome, Firefox, Safari, Edge)

### Installation & Development

```bash
# 1. Install dependencies
npm install

# 2. Start development server
npm run dev

# Opens http://localhost:3000 automatically
# Hot reload enabled — changes update instantly
```

### Production Build

```bash
# Build optimized bundle
npm run build

# Preview production build locally
npm run preview

# Deploy dist/ folder to hosting
```

---

## 📁 Project Structure

```
final-build/
├── public/
│   └── images/
│       ├── projects/          11 client work screenshots
│       ├── branding/          logo + profile photo
│       └── ui/                SVG icons & decorative elements
├── src/
│   ├── main.jsx               React entry point
│   ├── App.jsx                Root component & routing
│   ├── assets/                Small inline assets
│   ├── components/
│   │   ├── Navbar.jsx         Sticky nav with glassmorphism
│   │   ├── Hero3D.jsx         Full-screen 3D scene
│   │   ├── Projects.jsx       Filterable project grid
│   │   ├── Skills.jsx         Animated skill bars
│   │   ├── Contact.jsx        Contact form + links
│   │   └── Footer.jsx         Copyright & navigation
│   ├── hooks/
│   │   ├── useScrollTrigger.js    GSAP scroll animations
│   │   ├── useMediaQuery.js       Mobile detection
│   │   └── useWindowSize.js       Resize handling
│   ├── data/
│   │   ├── projects.json      11 client projects
│   │   ├── info.json          Brand identity & contact
│   │   └── three-config.json  3D settings & colors
│   └── styles/
│       ├── globals.css        Global styles & resets
│       └── animations.css     GSAP keyframe animations
├── api/
│   ├── contact.js             Contact form handler
│   ├── health.js              Status check endpoint
│   └── rate-limit.js          IP rate limiting
├── docs/
│   ├── DEPLOYMENT.md          Vercel setup guide
│   ├── CUSTOMIZATION.md       How to modify colors, fonts, etc.
│   └── PERFORMANCE.md         Mobile & 3D optimization tips
├── package.json
├── vite.config.js
├── tailwind.config.js
├── postcss.config.js
├── index.html                 HTML entry point
├── PHASE-2-SUMMARY.md         Consolidation details
└── copy-images.bat            Image copy helper script
```

---

## 🎨 Design System

### Colors
- **Primary:** `#00F5FF` (Cyan) — Interactive elements
- **Accent:** `#D4AF37` (Gold) — Highlights, CTAs
- **Background:** `#0A0A0A` (Dark) — Main theme
- **Surface:** `#111111` (Darker) — Cards, overlays
- **Text:** `#FFFFFF` (White) — Main text
- **Muted:** `#9CA3AF` (Gray) — Secondary text

### Typography
- **Headings:** Inter 700–800 (sans-serif)
- **Body:** Inter 400–500 (sans-serif)
- **Google Fonts loaded** in `src/styles/globals.css`

### Spacing & Layout
- Mobile-first responsive (480px, 768px, 1024px, 1280px breakpoints)
- 8px base unit for consistent spacing
- Tailwind CSS for utility-first styling

---

## 🔧 Technologies

| Layer | Tech | Version |
|-------|------|---------|
| **Framework** | React | 18.2.0 |
| **Build Tool** | Vite | 5.0.8 |
| **Styling** | Tailwind CSS | 3.3.6 |
| **Animation** | Framer Motion | 12.38.0 |
| **3D Graphics** | Three.js | r160 (CDN) |
| **Animation Library** | GSAP | 3.12.5 (CDN) |
| **Icons** | Lucide React | 1.14.0 |
| **Utilities** | clsx, tailwind-merge | Latest |

### Why This Stack?

- **React:** Component-driven, reusable, large ecosystem
- **Vite:** Lightning-fast dev experience, optimized builds
- **Tailwind:** Minimal CSS, consistent design system
- **Three.js (CDN):** Powerful 3D without build overhead
- **GSAP + ScrollTrigger:** Smooth scroll animations, proven performance
- **Framer Motion:** React-native animations for UI elements

---

## 📱 Mobile Optimization

### Responsive Design
- **480px:** Mobile phones
- **768px:** Tablets
- **1024px:** Small laptops
- **1280px:** Desktop

### 3D Fallback
- **Desktop:** Full Three.js + particles + custom cursor
- **Tablet (iPad):** Reduced particles + CSS fallback
- **Mobile:** CSS animated gradient blob (no WebGL)

Mobile detection:
```javascript
const isMobile = window.matchMedia('(pointer: coarse)').matches;
```

### Performance
- Lazy loading images
- Code splitting (vendor/three/app chunks)
- Minimal JS bundle (<100KB gzipped without 3D)
- Optimized images (PNG/JPG compressed)

---

## 🌐 Deployment

### Vercel (Recommended - FREE)

1. **Push to GitHub:**
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git branch -M main
   git remote add origin https://github.com/YOUR_USERNAME/fay0tech.git
   git push -u origin main
   ```

2. **Deploy on Vercel:**
   - Visit [vercel.com/new](https://vercel.com/new)
   - Import your GitHub repo
   - Click "Deploy"
   - Done! 🎉

### Custom Domain
In Vercel dashboard: **Settings → Domains → Add Domain**

### Environment Variables
Create `.env.example` and `.env.local`:
```env
VITE_API_URL=https://api.yourdomain.com
VITE_CONTACT_EMAIL=sanusisamwell609@gmail.com
```

See [DEPLOYMENT.md](./docs/DEPLOYMENT.md) for detailed steps.

---

## ✉️ Contact Form

The contact form is built with:
- **Frontend:** React + Framer Motion (smooth animations)
- **Backend:** Node.js + Express (Phase 4)
- **Rate Limiting:** Max 5 submissions per IP per hour
- **Email Notification:** Sends to sanusisamwell609@gmail.com
- **Storage:** JSON file (simple, no database)

Form fields:
- Name (required)
- Email (required, validated)
- Phone (optional)
- Project Type (dropdown: website, ecommerce, app, other)
- Message (required, 10-500 chars)
- Budget (optional: <$2k, $2k-$5k, $5k-$10k, $10k+)

---

## 🚀 Features

### Interactive 3D Hero
- Wireframe torus knot + inner glow
- Floating particles with physics
- Mouse-reactive scene
- Mobile fallback: CSS animated gradient

### Project Portfolio
- 11 real client projects with images
- Filter by category: All, Restaurant, Hospitality, Beauty, etc.
- Click to expand detailed view
- Links to live projects (if available)

### Animated Skills Section
- Horizontal bar charts
- Staggered animations on scroll
- Categories: Frontend, Backend, Tools, Specialties

### Contact Form
- Real-time validation
- Glassmorphism design
- Success/error messages
- Rate-limited (anti-spam)

### Responsive Navigation
- Sticky header with scroll state
- Mobile hamburger menu
- Active link highlighting
- Smooth scroll to sections

### Accessibility
- Semantic HTML
- ARIA labels on buttons/forms
- Keyboard navigation support
- Color contrast WCAG AA+

---

## 📊 Performance Metrics

**Target Goals:**
- First Contentful Paint (FCP): < 1s
- Largest Contentful Paint (LCP): < 2.5s
- Cumulative Layout Shift (CLS): < 0.1
- Time to Interactive (TTI): < 3s
- Lighthouse Score: 90+

**How to Test:**
```bash
# Build and preview
npm run build
npm run preview

# Then use Chrome DevTools:
# 1. Open DevTools (F12)
# 2. Lighthouse tab → Generate Report
```

---

## 🎬 Animation Details

### On Load
- Fade-in hero text + 3D scene
- Stagger animation on project cards
- Smooth scroll behavior

### On Scroll
- Parallax effects on project cards
- Reveal animations (fade + slide up)
- Progress bar at top of page
- Hero 3D scene reacts to scroll

### On Hover
- Project cards: scale + shadow
- Buttons: color shift + glow
- Links: underline animation
- Custom cursor expands on interactive elements

### On Interaction
- Form inputs: focus state + animated border
- Submit button: loading spinner
- Success message: confetti (optional)

---

## 🔍 SEO & Meta Tags

**Included:**
- Meta description
- Open Graph tags (image, title, description)
- Twitter Card
- Schema markup (Person, WebSite, BreadcrumbList)
- Canonical URL
- Mobile viewport

**Auto-Generated from:**
- `src/data/info.json` (name, description)
- `src/data/projects.json` (project titles, descriptions)

---

## 🛠️ Customization Guide

See [CUSTOMIZATION.md](./docs/CUSTOMIZATION.md) for:
- Changing colors & fonts
- Adding/removing projects
- Modifying animations
- Updating contact info
- Changing theme (light mode alternative)

**Quick Changes:**
```javascript
// Update brand colors in tailwind.config.js
colors: {
  primary: '#00F5FF',    // Change this
  accent: '#D4AF37',     // Change this
  dark: '#0A0A0A',       // Change this
}

// Update projects in src/data/projects.json
// Update contact info in src/data/info.json
```

---

## 📚 Documentation

- **[PHASE-2-SUMMARY.md](./PHASE-2-SUMMARY.md)** — Asset consolidation details
- **[DEPLOYMENT.md](./docs/DEPLOYMENT.md)** — Vercel, custom domain, CI/CD
- **[CUSTOMIZATION.md](./docs/CUSTOMIZATION.md)** — Colors, fonts, content
- **[PERFORMANCE.md](./docs/PERFORMANCE.md)** — Mobile optimization, 3D tips

---

## 🐛 Troubleshooting

### "Images not loading"
- Run `copy-images.bat` from portfolio root
- Check `final-build/public/images/` exists with files
- Restart dev server: `npm run dev`

### "3D scene not rendering"
- Check browser console for WebGL errors
- Mobile devices will show CSS fallback (normal)
- Verify `three-config.json` exists

### "Slow performance on mobile"
- 3D particles disabled automatically
- Check Network tab in DevTools for large images
- Run `npm run build` to test production

### "Contact form not submitting"
- Check API backend running (Phase 4)
- Verify `.env` variables set correctly
- Check browser console for errors

---

## 📄 License

**Personal Use Only** — Built for faY0Tech Co.

All client project images & logos remain property of their respective owners.

---

## 👤 Contact

**Sanusi Oluwafisayomi Samuel**  
faY0Tech Co. Founder

📧 Email: sanusisamwell609@gmail.com  
📱 Phone: +234 902 512 3768  
💬 WhatsApp: +234 815 947 6708  
🔗 LinkedIn: [linkedin.com/in/oluwafisayomi-sanusi](https://www.linkedin.com/in/oluwafisayomi-sanusi-b7b445343)  
🐦 Twitter: [@thereal_yomi](https://x.com/thereal_yomi)

---

**Built with ❤️ using React, Vite, and Three.js**
