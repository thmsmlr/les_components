defmodule LesComponentsWeb.Components.CalloutTest do
  use LesComponentsWeb.ConnCase, async: true

  import Phoenix.LiveViewTest

  test "renders data-callout-auto-dismiss for dismissible callout" do
    html =
      render_component(&LesComponentsWeb.Components.Callout.callout/1, %{
        dismissible: true,
        auto_dismiss: false,
        title: "Hello"
      })

    assert html =~ ~s(data-callout-auto-dismiss="false")
  end

  test "defaults auto-dismiss attribute to true" do
    html =
      render_component(&LesComponentsWeb.Components.Callout.callout/1, %{
        dismissible: true,
        title: "Hello"
      })

    assert html =~ ~s(data-callout-auto-dismiss="true")
    assert html =~ ~s(phx-hook=".CalloutDismiss")
  end

  test "renders phx-click for on_dismiss event" do
    html =
      render_component(&LesComponentsWeb.Components.Callout.callout/1, %{
        dismissible: true,
        title: "Hello",
        on_dismiss: "foo"
      })

    assert html =~ ~s(phx-click="foo")
  end

  test "renders JS command marker for on_dismiss JS" do
    push_js = Phoenix.LiveView.JS.push("bar")

    html =
      render_component(&LesComponentsWeb.Components.Callout.callout/1, %{
        dismissible: true,
        title: "Hello",
        on_dismiss: push_js
      })

    assert html =~ ~s(phx-click="push")
    assert html =~ ~s(data-phx-click="push")
  end
end
