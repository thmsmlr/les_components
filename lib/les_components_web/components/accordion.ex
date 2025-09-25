defmodule LesComponentsWeb.Components.Accordion do
  use Phoenix.Component

  alias Phoenix.LiveView
  import LesComponentsWeb.CoreComponents, only: [icon: 1]

  @doc """
  Renders an accordion component with shadcn/ui styling.

  The accordion uses buttons and region panels for accessible semantics plus a
  JavaScript hook to drive height animations. Set `type: :multiple` to allow
  more than one section to stay open and `animation_duration` to tweak the
  transition speed in milliseconds.

  ## Examples

      # Basic accordion
      <.accordion id="basic-accordion">
        <.accordion_item value="item-1">
          <:trigger>Is it accessible?</:trigger>
          Yes. It adheres to the WAI-ARIA design pattern.
        </.accordion_item>

        <.accordion_item value="item-2">
          <:trigger>Is it styled?</:trigger>
          Yes. It comes with default styles that matches the shadcn/ui design.
        </.accordion_item>
      </.accordion>

  """
  attr :id, :string, required: true, doc: "Unique identifier for the accordion"
  attr :class, :string, default: "", doc: "Additional CSS classes"

  attr :type, :atom,
    default: :single,
    values: [:single, :multiple],
    doc: "Accordion expansion type"

  attr :animation_duration, :integer,
    default: 200,
    doc: "Transition duration in milliseconds"

  attr :rest, :global, doc: "Additional HTML attributes"

  slot :inner_block, required: true, doc: "Accordion items"

  def accordion(assigns) do
    ~H"""
    <div
      id={@id}
      class={["accordion", @class]}
      data-accordion-type={@type}
      data-animation-duration={@animation_duration}
      phx-hook=".Accordion"
      {@rest}
    >
      {render_slot(@inner_block)}
      <script :type={LiveView.ColocatedHook} name=".Accordion">
        const toMilliseconds = (value, fallback) => {
          const parsed = parseInt(value, 10);
          return Number.isNaN(parsed) ? fallback : parsed;
        };

        const setExpandedState = (item, expanded) => {
          item.dataset.expandedState = expanded ? "true" : "false";
          item.toggleAttribute("data-expanded", expanded);
        };

        const uniqueId = () => {
          if (typeof crypto !== "undefined" && crypto.randomUUID) {
            return crypto.randomUUID();
          }
          return `accordion-${Math.random().toString(36).slice(2, 11)}`;
        };

        export default {
          mounted() {
            this.single = this.el.dataset.accordionType !== "multiple";
            this.duration = toMilliseconds(this.el.dataset.animationDuration, 200);
            this.prefersReducedMotion = window.matchMedia("(prefers-reduced-motion: reduce)");
            this.handleTriggerClick = this.handleTriggerClick.bind(this);
            this.state = new Map();

            this.el.style.setProperty("--accordion-duration", `${this.duration}ms`);

            const items = Array.from(this.el.querySelectorAll("[data-accordion-item]"));
            items.forEach((item) => this.prepareItem(item));
          },

          destroyed() {
            this.state.forEach((entry) => {
              const { trigger } = entry;
              trigger.removeEventListener("click", this.handleTriggerClick);
              this.clearTransition(entry);
            });
            this.state.clear();
          },

          prepareItem(item) {
            const trigger = item.querySelector("[data-accordion-trigger]");
            const panel = item.querySelector("[data-accordion-panel]");
            if (!trigger || !panel) return;

            const base = item.dataset.value || uniqueId();
            const prefix = this.el.id || "accordion";
            const triggerId = `${prefix}-${base}-trigger`;
            const panelId = `${prefix}-${base}-panel`;

            trigger.id = triggerId;
            panel.id = panelId;
            trigger.setAttribute("aria-controls", panelId);
            panel.setAttribute("aria-labelledby", triggerId);

            this.state.set(item, { trigger, panel, cancel: null });

            trigger.addEventListener("click", this.handleTriggerClick);
            if (!trigger.hasAttribute("aria-expanded")) {
              trigger.setAttribute("aria-expanded", "false");
            }

            panel.style.overflow = "hidden";
            panel.style.transitionProperty = "height";
            panel.style.transitionTimingFunction = "ease";
            panel.style.transitionDuration = `${this.duration}ms`;

            const initiallyOpen = item.dataset.open === "true";
            this.setExpanded(item, initiallyOpen, { immediate: true });
          },

          handleTriggerClick(event) {
            const item = event.currentTarget.closest("[data-accordion-item]");
            if (!item) return;

            const expanded = item.dataset.expandedState === "true";
            this.setExpanded(item, !expanded);
          },

          clearTransition(entry) {
            if (entry.cancel) {
              entry.cancel();
              entry.cancel = null;
            }
          },

          registerTransition(entry, panel, finish) {
            this.clearTransition(entry);

            const onEnd = (event) => {
              if (event.target !== panel) return;
              cleanup();
              finish();
            };

            const timeout = window.setTimeout(() => {
              cleanup();
              finish();
            }, this.duration + 50);

            const cleanup = () => {
              panel.removeEventListener("transitionend", onEnd);
              window.clearTimeout(timeout);
              entry.cancel = null;
            };

            entry.cancel = cleanup;
            panel.addEventListener("transitionend", onEnd);
          },

          setExpanded(item, expand, options = {}) {
            const entry = this.state.get(item);
            if (!entry) return;

            const { trigger, panel } = entry;
            const immediate = options.immediate || this.prefersReducedMotion.matches;

            this.clearTransition(entry);

            if (expand) {
              if (this.single) {
                this.state.forEach((_value, other) => {
                  if (other !== item) this.setExpanded(other, false);
                });
              }

              trigger.setAttribute("aria-expanded", "true");
              panel.setAttribute("aria-hidden", "false");
              panel.removeAttribute("hidden");
              setExpandedState(item, true);

              if (immediate) {
                panel.style.height = "auto";
                item.dataset.open = "true";
                return;
              }

              panel.style.height = `${panel.scrollHeight}px`;
              panel.getBoundingClientRect();
              panel.style.height = "0px";
              const targetHeight = panel.scrollHeight;
              requestAnimationFrame(() => {
                panel.style.height = `${targetHeight}px`;
              });

              this.registerTransition(entry, panel, () => {
                panel.style.height = "auto";
              });
            } else {
              trigger.setAttribute("aria-expanded", "false");
              panel.setAttribute("aria-hidden", "true");
              setExpandedState(item, false);

              if (immediate) {
                panel.style.height = "0px";
                panel.setAttribute("hidden", "true");
                item.dataset.open = "false";
                return;
              }

              const startHeight = panel.scrollHeight;
              if (startHeight === 0) {
                panel.style.height = "0px";
                panel.setAttribute("hidden", "true");
              } else {
                panel.style.height = `${startHeight}px`;
                panel.getBoundingClientRect();
                panel.style.height = "0px";

                this.registerTransition(entry, panel, () => {
                  panel.setAttribute("hidden", "true");
                  panel.style.height = "0px";
                });
              }
            }

            item.dataset.open = expand ? "true" : "false";
          }
        }
      </script>
    </div>
    """
  end

  @doc """
  Renders an accordion item container.

  Each item renders a button trigger with an associated panel that the hook
  animates open or closed.

  ## Examples

      <.accordion_item value="unique-item-id">
        <:trigger>Click to expand</:trigger>
        Hidden content here
      </.accordion_item>

      <.accordion_item value="item-2" open={true}>
        <:trigger>This starts open</:trigger>
        Content visible by default
      </.accordion_item>

  """
  attr :value, :string, required: true, doc: "Unique identifier for this item"
  attr :open, :boolean, default: false, doc: "Whether this item starts open"
  attr :class, :string, default: "", doc: "Additional CSS classes"
  attr :rest, :global, doc: "Additional HTML attributes"

  slot :trigger, required: true, doc: "Trigger content that shows the title/question"
  slot :inner_block, required: true, doc: "Content to show/hide"

  def accordion_item(assigns) do
    ~H"""
    <div
      class={[
        "border-b border-gray-200 dark:border-gray-700 group/accordion-item",
        @class
      ]}
      data-accordion-item
      data-value={@value}
      data-open={@open}
      {@rest}
    >
      <button
        type="button"
        class="flex w-full cursor-pointer items-center justify-between py-4 text-left text-sm font-medium text-foreground transition-all hover:underline focus-visible:outline-none"
        aria-expanded={@open}
        data-accordion-trigger
      >
        <span class="pr-6">{render_slot(@trigger)}</span>
        <span
          class="flex h-4 w-4 shrink-0 items-center justify-center text-foreground-soft transition-transform duration-[var(--accordion-duration,200ms)] group-data-expanded/accordion-item:rotate-180"
          aria-hidden="true"
        >
          <.icon name="hero-chevron-down" class="h-4 w-4" />
        </span>
      </button>
      <div
        class="w-full overflow-hidden transition-[height] duration-[var(--accordion-duration,200ms)]"
        role="region"
        aria-hidden={!@open}
        data-accordion-panel
        hidden={!@open}
      >
        <div class="pb-4 pt-0 text-sm text-foreground-soft">
          {render_slot(@inner_block)}
        </div>
      </div>
    </div>
    """
  end
end
