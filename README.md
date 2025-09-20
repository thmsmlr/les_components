# LesComponents

A comprehensive Phoenix LiveView component library with shadcn/ui-inspired styling and modern accessibility features.

## Features

- 🎨 **shadcn/ui-inspired design** with Tailwind CSS
- ♿ **Full accessibility support** with ARIA attributes and keyboard navigation
- 🪝 **Co-located hooks** for JavaScript functionality
- 📦 **Zero-dependency** dropped into your project via [igniter](https://github.com/ash-project/igniter)
- 📱 **Responsive design** principles
- 🧪 **Well-tested components** with comprehensive test coverage
- 🎨 **Themable components** with CSS custom properties and design tokens
- 📖 **Excellent documentation** with usage examples

## Components Roadmap

### ✅ Completed Components

- [x] **Dropdown** - Fully accessible dropdown menu with keyboard navigation

### 🚀 Priority Components (Next Sprint)

#### Form Components
- [x] **Button** - Primary, secondary, outline, ghost, and destructive variants
- [ ] **Input** - Text, email, password, number inputs with validation states
- [ ] **Textarea** - Resizable textarea with character limits
- [ ] **Select** - Custom select dropdown with search functionality
- [ ] **Checkbox** - Styled checkboxes with indeterminate state
- [ ] **Radio Group** - Grouped radio buttons with proper keyboard navigation
- [ ] **Switch** - Toggle switch component
- [ ] **Label** - Accessible form labels with proper associations

#### Navigation Components
- [ ] **Tabs** - Horizontal and vertical tab navigation
- [ ] **Breadcrumb** - Navigation breadcrumb trail
- [ ] **Pagination** - Page navigation with various styles
- [ ] **Command** - Command palette/search interface

#### Layout Components
- [ ] **Card** - Content containers with header, body, and footer
- [ ] **Separator** - Visual dividers and spacers
- [ ] **Accordion** - Collapsible content sections
- [ ] **Collapsible** - Simple collapsible content area

### 🎯 High Priority Components (Next Phase)

#### Feedback Components
- [ ] **Callout** - Highlight announcements, statuses, and contextual guidance
- [ ] **Toast** - Temporary notification messages
- [ ] **Progress** - Progress bars with various states
- [ ] **Spinner** - Loading indicators
- [ ] **Skeleton** - Loading placeholder components

#### Overlay Components
- [ ] **Modal** - Modal overlays with backdrop
- [ ] **Sheet** - Side panel/drawer component
- [ ] **Popover** - Floating content containers
- [ ] **Tooltip** - Hover and focus tooltips
- [ ] **Context Menu** - Right-click context menus

#### Data Display
- [ ] **Table** - Data tables with sorting and filtering
- [x] **Badge** - Status badges and labels
- [ ] **Avatar** - User profile images with fallbacks
- [ ] **Calendar** - Date picker and calendar views

### 📋 Future Components (Backlog)

#### Advanced Components
- [ ] **Data Table** - Advanced table with pagination, sorting, filtering
- [ ] **Date Picker** - Calendar-based date selection
- [ ] **Time Picker** - Time selection interface
- [ ] **Color Picker** - Color selection tool
- [ ] **File Upload** - Drag & drop file upload
- [ ] **Rich Text Editor** - WYSIWYG editor integration
- [ ] **Chart** - Data visualization components
- [ ] **Carousel** - Image/content carousel
- [ ] **Infinite Scroll** - Lazy loading content

#### Specialized Components
- [ ] **Command Palette** - App-wide command interface
- [ ] **Navigation Menu** - Complex navigation structures
- [ ] **Menubar** - Application menu bar
- [ ] **Toolbar** - Action toolbars
- [ ] **Status Bar** - Application status display
- [ ] **Sidebar** - Collapsible sidebar navigation
- [ ] **Header** - Application headers
- [ ] **Footer** - Application footers

#### Form Validation & Helpers
- [ ] **Form** - Enhanced form wrapper with validation
- [ ] **Field Group** - Grouped form fields
- [ ] **Error Message** - Standardized error display
- [ ] **Help Text** - Form field help text
- [ ] **Character Counter** - Input character counting
- [ ] **Validation** - Real-time form validation

## Component Standards

### 🏗️ Architecture Guidelines

1. **Co-located Hooks**: All JavaScript functionality uses Phoenix LiveView co-located hooks
2. **Accessibility First**: Every component includes proper ARIA attributes and keyboard navigation
3. **Tailwind Styling**: Components use Tailwind CSS classes with shadcn/ui design principles
4. **Slot-based APIs**: Flexible component APIs using Phoenix component slots
5. **Documentation**: Each component includes comprehensive documentation and examples
6. **Zero-dependency**: Each component should be self-contained and not depend on other components, installable via igniter.

### ♿ Accessibility Requirements

- **Keyboard Navigation**: Full keyboard accessibility for all interactive components
- **Focus Management**: Logical focus flow and visible focus indicators
- **Responsive Design**: Components work on all screen sizes

## Contributing

1. Pick a component from the roadmap
2. Create a new component file in `lib/les_components_web/components/`
3. Follow the established patterns from the Dropdown component
4. Include comprehensive documentation and examples
5. Add the component demo to `HomeLive`
6. Update this README with completion status

## Development Setup

Ready to run in production? Please [check our deployment guides](https://hexdocs.pm/phoenix/deployment.html).

## Learn more

* Official website: https://www.phoenixframework.org/
* Guides: https://hexdocs.pm/phoenix/overview.html
* Docs: https://hexdocs.pm/phoenix
* Forum: https://elixirforum.com/c/phoenix-forum
* Source: https://github.com/phoenixframework/phoenix
