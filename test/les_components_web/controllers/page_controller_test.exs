defmodule LesComponentsWeb.PageControllerTest do
  use LesComponentsWeb.ConnCase

  test "GET /", %{conn: conn} do
    conn = get(conn, ~p"/")
    assert html_response(conn, 200) =~ "Component Demos"
  end
end
