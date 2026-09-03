local calculate = require("./calculate.luau")

local THEMES = {
  ["Catppuccin-Latte"] = { primary = "#1e66f5", secondary = "#8839ef" },
  ["Catppuccin-Frappe"] = { primary = "#8caaee", secondary = "#ca9ee6" },
  ["Catppuccin-Macchiato"] = { primary = "#8aadf4", secondary = "#c6a0f6" },
  ["Catppuccin-Mocha"] = { primary = "#89b4fa", secondary = "#cba6f7" },
  ["Tokyo-Night"] = { primary = "#7aa2f7", secondary = "#bb9af7" },
  ["Gruvbox-Dark"] = { primary = "#83a598", secondary = "#d3869b" },
  ["Gruvbox-Light"] = { primary = "#076678", secondary = "#8f3f71" },
  ["Nord"] = { primary = "#88c0d0", secondary = "#b48ead" },
  ["Dracula"] = { primary = "#bd93f9", secondary = "#ff79c6" },
  ["Solarized-Dark"] = { primary = "#268bd2", secondary = "#6c71c4" },
  ["Solarized-Light"] = { primary = "#268bd2", secondary = "#6c71c4" },
  ["Everforest-Dark"] = { primary = "#7fbbb3", secondary = "#d699b6" },
  ["Everforest-Light"] = { primary = "#3a94c5", secondary = "#df69ba" },
  ["Rosé-Pine"] = { primary = "#9ccfd8", secondary = "#c4a7e7" },
  ["Rosé-Pine-Moon"] = { primary = "#9ccfd8", secondary = "#c4a7e7" },
  ["Rosé-Pine-Dawn"] = { primary = "#56949f", secondary = "#907aa9" },
}

local function hexToRgb(hex: string): (number, number, number)
  hex = hex:gsub("#", "")
  return tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16)
end

local function interpolateColor(color1: string, color2: string, factor: number): string
  local r1, g1, b1 = hexToRgb(color1)
  local r2, g2, b2 = hexToRgb(color2)

  local r = math.round(r1 + (r2 - r1) * factor)
  local g = math.round(g1 + (g2 - g1) * factor)
  local b = math.round(b1 + (b2 - b1) * factor)

  return string.format("#%02x%02x%02x", r, g, b)
end

local TEST_PROGRESS: number? = nil

local function render()
  local stats = calculate.getStats()
  local percent = math.clamp(TEST_PROGRESS or (stats.percent / 100), 0, 1)

  local outName = barWidget.outputName()
  local outputs = noctalia.outputs()
  local outHeight = 1080
  for _, o in ipairs(outputs) do
    if o.name == outName then
      outHeight = o.height
      break
    end
  end

  local thickness = noctalia.getSetting("bar.workday.thickness") or 64
  local marginEnds = noctalia.getSetting("bar.workday.margin_ends") or 52
  local barPadding = noctalia.getSetting("bar.workday.padding") or 4
  local barRadius = noctalia.getSetting("bar.workday.radius") or 20

  -- 4px uniform padding: trackWidth = 64 - 8 = 56
  local pad = 4
  local trackWidth = math.max(16, thickness - (pad * 2))

  -- Concentric corner radius: R_inner = R_outer - padding = 20 - 4 = 16
  local cornerRadius = math.max(2, barRadius - pad)

  -- Deduct top bar reservation if present on screen
  local topBarReserved = 0
  local topBarEnabled = noctalia.getSetting("bar.default.enabled")
  if topBarEnabled ~= false then
    local pos = noctalia.getSetting("bar.default.position") or "top"
    if pos == "top" then
      local thick = noctalia.getSetting("bar.default.thickness") or 34
      local edge = noctalia.getSetting("bar.default.margin_edge") or 4
      topBarReserved = thick + edge
    end
  end

  local availableHeight = math.max(16, outHeight - topBarReserved)
  -- 2px buffer to guarantee float rounding never exceeds centerSlot clip rect
  local trackHeight = math.max(16, availableHeight - ((marginEnds + barPadding) * 2) - 2)

  local fillHeight = math.round(trackHeight * percent)
  local emptyHeight = trackHeight - fillHeight

  -- Smoothly transition from the theme's primary color to its secondary color
  local themeName = noctalia.getSetting("theme.builtin") or "Tokyo-Night"
  local palette = THEMES[themeName] or THEMES["Tokyo-Night"]
  local fillColor = interpolateColor(palette.primary, palette.secondary, percent)

  local children = {}
  if percent >= 1.0 then
    -- At >= 100%, root column itself acts as the filled bar with identical concentric corners
    barWidget.render(ui.column({
      width = trackWidth,
      height = trackHeight,
      fill = fillColor,
      radius = cornerRadius,
      gap = 0,
    }))
  else
    if emptyHeight > 0 then
      table.insert(children, ui.spacer({
        width = trackWidth,
        height = emptyHeight,
      }))
    end

    if fillHeight > 0 then
      table.insert(children, ui.box({
        width = trackWidth,
        height = fillHeight,
        fill = fillColor,
        radius = cornerRadius,
      }))
    end

    barWidget.render(ui.column({
      width = trackWidth,
      height = trackHeight,
      fill = "surface_variant/0.3",
      radius = cornerRadius,
      gap = 0,
    }, children))
  end

  local tooltip = {
    { key = noctalia.tr("panel.schedule"), value = stats.formattedSchedule },
    { key = noctalia.tr("panel.progress"), value = string.format("%.1f%%", stats.percent) },
    { key = noctalia.tr("panel.elapsed"), value = stats.formattedElapsed },
    { key = noctalia.tr("panel.remaining"), value = stats.formattedRemaining },
  }
  barWidget.setTooltip(tooltip)
end

function update()
  noctalia.setUpdateInterval(30000)
  render()
end

function onConfigChanged()
  render()
end

render()
