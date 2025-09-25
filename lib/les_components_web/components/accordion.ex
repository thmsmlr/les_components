defmodule LesComponentsWeb.Components.Accordion do
  use Phoenix.Component

  alias Phoenix.LiveView

  @doc """
  Renders an accordion component with shadcn/ui styling.

  This component uses native HTML5 details/summary elements for accessibility.
  Uses only Tailwind CSS classes - no custom CSS or JavaScript required.
  Set `type: :multiple` to allow more than one section to stay open.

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

  attr :rest, :global, doc: "Additional HTML attributes"

  slot :inner_block, required: true, doc: "Accordion items"

  def accordion(assigns) do
    ~H"""
    <div
      id={@id}
      class={["accordion", @class]}
      data-accordion-type={@type}
      phx-hook=".Accordion"
      {@rest}
    >
      {render_slot(@inner_block)}
      <script :type={LiveView.ColocatedHook} name=".Accordion">
        export default {
          mounted() {
            this.single = this.el.dataset.accordionType !== "multiple";
            this.details = Array.from(
              this.el.querySelectorAll("details[data-accordion-item]")
            );

            this.details.forEach((detail) => this.prepareDetail(detail));

            this.handleToggle = (event) => {
              const detail = event.target;
              if (!this.details.includes(detail)) return;

              if (this.single && detail.open) {
                this.details.forEach((other) => {
                  if (other !== detail && other.open) {
                    other.open = false;
                  }
                });
              }

              this.animateDetail(detail, detail.open);
            };

            this.el.addEventListener("toggle", this.handleToggle, true);
          },

          destroyed() {
            if (this.handleToggle) {
              this.el.removeEventListener("toggle", this.handleToggle, true);
            }
            this.details = [];
          },

          prepareDetail(detail) {
            const content = detail.querySelector("[data-accordion-content]");
            if (!content) return;

            const computedDisplay = window.getComputedStyle(content).display;
            content.dataset.accordionDisplay =
              computedDisplay === "none" ? "block" : computedDisplay;

            content.style.overflow = "hidden";
            content.style.transitionProperty = "height, opacity";
            content.style.transitionDuration = "200ms";
            content.style.transitionTimingFunction = "ease";
            content.style.willChange = "height";

            const display = content.dataset.accordionDisplay || "block";
            content.style.display = display;
            content.style.pointerEvents = detail.open ? "auto" : "none";

            if (detail.open) {
              content.style.opacity = "1";
              content.style.height = `${content.scrollHeight}px`;
              requestAnimationFrame(() => {
                content.style.height = "auto";
              });
            } else {
              content.style.opacity = "0";
              content.style.height = "0px";
            }
          },

          animateDetail(detail, opening) {
            const content = detail.querySelector("[data-accordion-content]");
            if (!content) return;

            const finish = () => {
              if (opening) {
                content.style.height = "auto";
                content.style.pointerEvents = "auto";
              }
              if (!opening) {
                content.style.pointerEvents = "none";
                content.style.display = "";
              }
              content.removeEventListener("transitionend", finish);
            };

            const forceReflow = () => content.getBoundingClientRect();
            const display = content.dataset.accordionDisplay || "block";
            content.style.display = display;

            if (opening) {
              content.style.pointerEvents = "auto";
              content.style.height = "auto";
              const targetHeight = content.scrollHeight;
              content.style.height = "0px";
              content.style.opacity = "0";
              forceReflow();
              requestAnimationFrame(() => {
                content.style.height = `${targetHeight}px`;
                content.style.opacity = "1";
              });
            } else {
              content.style.pointerEvents = "none";
              const startHeight = content.scrollHeight;
              content.style.height = `${startHeight}px`;
              content.style.opacity = "1";
              forceReflow();
              requestAnimationFrame(() => {
                content.style.height = "0px";
                content.style.opacity = "0";
              });
            }

            content.addEventListener("transitionend", finish, { once: true });
          }
        }
      </script>
    </div>
    """
  end

  @doc """
  Renders an accordion item container.

  Uses HTML5 details/summary for native accessibility and functionality.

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
    <details
      class={[
        "border-b border-gray-200 dark:border-gray-700 group",
        @class
      ]}
      data-accordion-item
      data-value={@value}
      open={@open}
      {@rest}
    >
      <summary
        class="flex w-full items-center justify-between py-4 font-medium text-left transition-all cursor-pointer list-none hover:underline focus:outline-none [&::-webkit-details-marker]:hidden"
        data-accordion-trigger
      >
        <span class="text-sm">{render_slot(@trigger)}</span>
        <span
          class="hero-chevron-down h-4 w-4 shrink-0 transition-transform duration-200 group-open:rotate-180"
          aria-hidden="true"
        >
        </span>
      </summary>
      <div class="pb-4 pt-0" data-accordion-content>
        {render_slot(@inner_block)}
      </div>
    </details>
    """
  end
end
