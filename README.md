# Developer Q&A Hub - Project Overview

## Project Structure

```
QBS/
├── index.html              # Main landing page
├── javascript.html         # JavaScript Q&A (50 questions)
├── reactjs.html           # ReactJS Q&A (50 questions)
├── dotnet.html            # .NET/C# Q&A (50 questions)
├── sql.html               # SQL Q&A (25 questions)
├── styles.css             # Shared CSS styling
└── javascript-questions-answers.md  # Original markdown (keep for reference)
```

## Features Implemented

### 1. Main Landing Page (index.html)

- Modern card-based layout for topics
- Topic cards for JavaScript, ReactJS, and .NET
- Responsive design
- Feature highlights section
- Professional gradient header

### 2. JavaScript Q&A Page (javascript.html)

- ✅ 50 questions organized by difficulty level
- ✅ Collapsible sidebar navigation
- ✅ Three sections: Beginner (1-20), Intermediate (21-40), Advanced (41-50)
- ✅ Syntax-highlighted code blocks
- ✅ Copy code button functionality
- ✅ Smooth scrolling to questions
- ✅ Active link highlighting
- ✅ Mobile-responsive with hamburger menu
- ✅ Auto-close sidebar on mobile after selection

### 3. ReactJS Q&A Page (reactjs.html)

- ✅ 50 questions organized by difficulty level
- ✅ Collapsible sidebar navigation
- ✅ Three sections: Beginner (1-20), Intermediate (21-40), Advanced (41-50)
- ✅ Detailed answers and code examples
- ✅ All React topics covered: Hooks, Context, Router, Performance

### 4. .NET/C# Q&A Page (dotnet.html)

- ✅ 50 questions organized by difficulty level
- ✅ Collapsible sidebar navigation
- ✅ Three sections: Beginner (1-20), Intermediate (21-40), Advanced (41-50)
- ✅ Detailed answers and code examples
- ✅ All C# topics covered: OOP, LINQ, Async, Entity Framework, ASP.NET

### 5. SQL Q&A Page (sql.html)

- ✅ 25 questions organized by difficulty level
- ✅ Collapsible sidebar navigation
- ✅ Three sections: Beginner (1-10), Intermediate (11-20), Advanced (21-25)
- ✅ Detailed SQL query examples
- ✅ All SQL topics covered: SELECT, JOINs, Subqueries, Window Functions, CTEs, Transactions

### 6. Shared Styling (styles.css)

- Modern, clean design with CSS variables
- Responsive layout (mobile, tablet, desktop)
- Sidebar navigation with fixed positioning
- Code block styling with copy button
- Smooth animations and transitions
- Print-friendly styles

## Key Features

### Navigation

- **Sidebar Navigation**: Sticky sidebar with collapsible sections
- **Active Highlighting**: Current question highlighted in sidebar
- **Smooth Scrolling**: Smooth scroll to questions when clicked
- **Mobile Menu**: Hamburger menu for mobile devices
- **Breadcrumbs**: Back to home link on all pages

### Code Blocks

- **Syntax Highlighting**: Visual distinction for code
- **Copy Button**: One-click copy functionality
- **Language Labels**: JavaScript labels on code blocks
- **Responsive**: Horizontal scroll on small screens

### Responsive Design

- **Desktop**: Full sidebar + content layout
- **Tablet**: Optimized spacing and layout
- **Mobile**: Collapsible sidebar with menu button

## How to Use

1. **Start Here**: Open `index.html` in a browser
2. **Navigate**: Click on any topic card to view questions
3. **Sidebar**: Use sidebar to jump to specific questions
4. **Mobile**: Click menu button (☰) to open sidebar
5. **Copy Code**: Click "Copy" button on code blocks

## Technology Stack

- Pure HTML5 (semantic markup)
- CSS3 (Flexbox, Grid, CSS Variables)
- Vanilla JavaScript (no dependencies)
- No build process required

## Browser Compatibility

- Chrome/Edge (latest)
- Firefox (latest)
- Safari (latest)
- Mobile browsers (iOS Safari, Chrome Mobile)

## Future Enhancements

### Optional Improvements:

1. Search functionality within each page
2. Dark/light theme toggle
3. Print to PDF functionality
4. Bookmark favorite questions
5. Progress tracking
6. Question difficulty indicators

## File Sizes (Approximate)

- styles.css: ~15KB
- index.html: ~9KB
- javascript.html: ~65KB (50 questions)
- reactjs.html: ~70KB (50 questions)
- dotnet.html: ~75KB (50 questions)
- sql.html: ~60KB (25 questions)

**Total**: ~294KB (very lightweight, no dependencies)

## Notes

- Original markdown file (`javascript-questions-answers.md`) is preserved
- All HTML files are standalone (can be hosted anywhere)
- No external dependencies (works offline)
- Fully responsive and accessible
- SEO-friendly with proper meta tags
