When creating a new component, I want to follow these steps:

1. Create a new file in the `lib/les_components_web/components` directory, for example `lib/les_components_web/components/button.ex`.
2. Add a documentation page in the `lib/les_components_web/live/docs/components` directory, for example `lib/les_components_web/live/docs/components/button_live.ex`.
3. Update the router.ex to include the documentation page.

All components should be designed with a sensible API for liveview, leveraging slots, phx-* tailwind variants, and other liveview features if applicable.
All components should aesthetically be modeled after shadcn/ui.


Once you've created the component, inspect the rendering of the component by looking at getBoundingClientRect and getComputedStyle to ensure the component is rendered correctly
Prefer using slots when designing the API for the component over many function components when possible.


When creating the documentation page, use other components in the examples when necessary instead of coding them out manually.