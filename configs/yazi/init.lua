
require("full-border"):setup()

-- Remove default status elements
Status:children_remove(1, Status.LEFT)
Status:children_remove(2, Status.LEFT)
Status:children_remove(3, Status.LEFT)
Status:children_remove(4, Status.RIGHT)
Status:children_remove(5, Status.RIGHT)
Status:children_remove(6, Status.RIGHT)

-- ACTIONS: left side
Status:children_add(function()
    return ui.Line {
        ui.Span("  y "):fg("green"),
        ui.Span("COPY  "),
        ui.Span("x "):fg("yellow"),
        ui.Span("CUT  "),
        ui.Span("p "):fg("cyan"),
        ui.Span("PASTE  "),
        ui.Span("r "):fg("magenta"),
        ui.Span("RENAME  "),
        ui.Span("d "):fg("red"),
        ui.Span("TRASH  "),
        ui.Span("? "):fg("white"),
        ui.Span("HELP  "),
    }
end, 500, Status.LEFT)

-- FILE INFO: right side
Status:children_add(function()
    local h = cx.active.current.hovered

    if not h then
        return ui.Line(" FILE INFO: no selection ")
    end

    local size = h.cha.len or 0
    local formatted

    if size < 1024 then
        formatted = tostring(size) .. " B"
    elseif size < 1024 * 1024 then
        formatted = string.format("%.1f KiB", size / 1024)
    else
        formatted = string.format("%.1f MiB", size / 1024 / 1024)
    end

    return ui.Line {
        ui.Span(" FILE INFO "):fg("cyan"),
        ui.Span(h.name .. " "),
        ui.Span(formatted):fg("green"),
        ui.Span(" "),
    }
end, 500, Status.RIGHT)
