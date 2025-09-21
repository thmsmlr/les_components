defmodule LesComponentsWeb.ModalLiveTest do
  use LesComponentsWeb.ConnCase, async: true

  import Phoenix.LiveViewTest

  test "server-controlled modal opens", %{conn: conn} do
    {:ok, view, _html} = live(conn, "/docs/components/modal")

    view
    |> element("button", "Invite teammates")
    |> render_click()

    assert has_element?(view, "#basic-modal[data-show=\"true\"]")
  end

  test "server-controlled modal opens after close", %{conn: conn} do
    {:ok, view, _html} = live(conn, "/docs/components/modal")

    view
    |> element("button", "Invite teammates")
    |> render_click()

    assert has_element?(view, "#basic-modal[data-show=\"true\"]")

    view
    |> element("button", "Cancel")
    |> render_click()

    refute has_element?(view, "#basic-modal[data-show=\"true\"]")

    view
    |> element("button", "Invite teammates")
    |> render_click()

    assert has_element?(view, "#basic-modal[data-show=\"true\"]")
  end

  test "non-dismissible modal renders", %{conn: conn} do
    {:ok, view, _html} = live(conn, "/docs/components/modal")

    view
    |> element("button", "Show non-dismissible modal")
    |> render_click()

    assert has_element?(view, "#lock-modal")
  end
end
