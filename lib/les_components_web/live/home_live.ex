defmodule LesComponentsWeb.HomeLive do
  use LesComponentsWeb, :live_view

  import LesComponentsWeb.Components.Dropdown

  def mount(_params, _session, socket) do
    {:ok, assign(socket, selected_item: nil)}
  end

  def handle_event("item_selected", %{"item" => item}, socket) do
    {:noreply, assign(socket, selected_item: item)}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={nil}>
      <div class="p-8 max-w-4xl mx-auto">
        <h1 class="text-3xl font-bold mb-8">Component Demos</h1>

        <div class="space-y-8">
          <div class="border rounded-lg p-6">
            <h2 class="text-xl font-semibold mb-4">Dropdown Component</h2>
            <p class="text-gray-600 mb-4">
              A dropdown menu component with Popover API and position-area positioning.
              Menu items automatically dismiss the dropdown via JavaScript.
            </p>

            <%= if @selected_item do %>
              <div class="mb-4 p-3 bg-green-50 border border-green-200 rounded-md">
                <p class="text-sm text-green-800">
                  <strong>Selected:</strong> {@selected_item}
                </p>
              </div>
            <% end %>

            <div class="flex gap-4 items-center flex-wrap">
              <.dropdown id="options">
                <:trigger :let={attrs}>
                  <button
                    {attrs}
                    class="inline-flex justify-center items-center px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md shadow-sm hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
                  >
                    Options
                    <svg
                      class="ml-2 -mr-1 w-4 h-4"
                      xmlns="http://www.w3.org/2000/svg"
                      viewBox="0 0 20 20"
                      fill="currentColor"
                    >
                      <path
                        fill-rule="evenodd"
                        d="M5.23 7.21a.75.75 0 011.06.02L10 11.168l3.71-3.938a.75.75 0 111.08 1.04l-4.25 4.5a.75.75 0 01-1.08 0l-4.25-4.5a.75.75 0 01.02-1.06z"
                        clip-rule="evenodd"
                      />
                    </svg>
                  </button>
                </:trigger>
                <.dropdown_item phx-click="item_selected" phx-value-item="View Profile">
                  View Profile
                </.dropdown_item>
                <.dropdown_item phx-click="item_selected" phx-value-item="Account Settings">
                  Account Settings
                </.dropdown_item>
                <.dropdown_item phx-click="item_selected" phx-value-item="Billing">
                  Billing
                </.dropdown_item>
                <.dropdown_separator />
                <.dropdown_item disabled>Team Settings</.dropdown_item>
                <.dropdown_separator />
                <.dropdown_item phx-click="item_selected" phx-value-item="Sign Out">
                  Sign Out
                </.dropdown_item>
              </.dropdown>

              <.dropdown id="actions">
                <:trigger :let={attrs}>
                  <button
                    {attrs}
                    class="inline-flex justify-center items-center px-4 py-2 text-sm font-medium text-white bg-blue-600 border border-transparent rounded-md shadow-sm hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
                  >
                    Actions
                    <svg
                      class="ml-2 -mr-1 w-4 h-4"
                      xmlns="http://www.w3.org/2000/svg"
                      viewBox="0 0 20 20"
                      fill="currentColor"
                    >
                      <path
                        fill-rule="evenodd"
                        d="M5.23 7.21a.75.75 0 011.06.02L10 11.168l3.71-3.938a.75.75 0 111.08 1.04l-4.25 4.5a.75.75 0 01-1.08 0l-4.25-4.5a.75.75 0 01.02-1.06z"
                        clip-rule="evenodd"
                      />
                    </svg>
                  </button>
                </:trigger>
                <.dropdown_item phx-click="item_selected" phx-value-item="Edit">Edit</.dropdown_item>
                <.dropdown_item phx-click="item_selected" phx-value-item="Duplicate">
                  Duplicate
                </.dropdown_item>
                <.dropdown_item phx-click="item_selected" phx-value-item="Archive">
                  Archive
                </.dropdown_item>
                <.dropdown_separator />
                <.dropdown_item phx-click="item_selected" phx-value-item="Delete">
                  Delete
                </.dropdown_item>
              </.dropdown>

              <.dropdown id="simple" label="Quick Menu">
                <.dropdown_item phx-click="item_selected" phx-value-item="Quick Edit">
                  Quick Edit
                </.dropdown_item>
                <.dropdown_item phx-click="item_selected" phx-value-item="Quick Delete">
                  Quick Delete
                </.dropdown_item>
                <.dropdown_separator />
                <.dropdown_item disabled>Premium Feature</.dropdown_item>
              </.dropdown>
            </div>
          </div>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
