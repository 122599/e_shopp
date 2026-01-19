# Design Plan for E-commerce App Screens

## Overview
Update the app with new product fields and improved UI designs for Admin Dashboard, Home Page, Login Page, and Add Product form. Use dark blue as the main theme color.

## Item Model Updates
- Add fields: price (double), quantity (int), imageUrl (String)
- Update toMap() and fromMap() methods accordingly

## Screens to Update

### 1. Add Product Screen (formerly Add Item)
- Change title from "Add Item" to "Add Product"
- Add form fields:
  - Name (title)
  - Description
  - Price (numeric input)
  - Quantity (numeric input)
  - Image URL (text input for now, allow fetching from anywhere)
- Add form validation
- Improve UI with better layout, icons, and styling

### 2. Admin Dashboard
- Current features: logout, add product button, total products count, items bought placeholder
- Design improvements:
  - Use cards for stats
  - Better layout with grid or list
  - Icons for buttons and stats
  - Color scheme consistent with app theme

### 3. Home Page
- Current features: search, featured slider, product list, cart functionality
- Design improvements:
  - Better spacing and typography
  - Improved product cards with images
  - Enhanced search bar
  - Responsive layout

### 4. Login Page
- Current features: email/password login, register link
- Design improvements:
  - Better form styling
  - Add logo or app branding
  - Improved button designs
  - Error handling UI

## Implementation Steps
1. Update Item model
2. Update ItemProvider if needed
3. Redesign AddEditItemScreen
4. Improve AdminDashboardScreen
5. Enhance HomeScreen
6. Polish LoginScreen

## Notes
- For image, use text input for URL as "fetch from anywhere" likely means URL input
- Ensure all screens are responsive
- Use consistent theming throughout