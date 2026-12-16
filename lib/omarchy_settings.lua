local cmd = require("cmd")

local M = {}

-- The readers print the names Omarchy's setters accept, except the editor,
-- which reports the command it launches.
local editor_names = { zeditor = "zed", subl = "sublime_text" }

local function trim(value)
    return (value:gsub("^%s+", ""):gsub("%s+$", ""))
end

local function default_setting(kind)
    return {
        read = function()
            local ok, value = pcall(cmd.exec, "omarchy default " .. kind)
            if not ok then
                return nil
            end
            value = trim(value)
            if kind == "editor" then
                value = editor_names[value] or value
            end
            return value ~= "" and value or nil
        end,
        write = function(value)
            if kind == "agent" then
                -- --install launches the agent; --select alone can open an installer terminal.
                return cmd.stream('omarchy default agent --installed "$VALUE" && omarchy default agent --select "$VALUE"',
                    { env = { VALUE = value } })
            end
            if kind == "dictation" then
                if not value:match("^[a-z0-9][a-z0-9-]*$") then
                    error("invalid dictation backend: " .. value)
                end
                -- Omarchy's own setter opens a floating terminal; run its installer here
                -- instead, which may prompt or use sudo.
                return cmd.stream("omarchy-install-dictation-" .. value)
            end
            -- --install lets Omarchy install a missing app, which may prompt or use sudo.
            return cmd.stream('omarchy default ' .. kind .. ' --install "$VALUE"', { env = { VALUE = value } })
        end,
    }
end

M.settings = {
    ["defaults.agent"] = default_setting("agent"),
    ["defaults.browser"] = default_setting("browser"),
    ["defaults.terminal"] = default_setting("terminal"),
    ["defaults.editor"] = default_setting("editor"),
    ["defaults.dictation"] = default_setting("dictation"),
    ["font.monospace"] = {
        read = function()
            local value = trim(cmd.exec("omarchy font current"))
            return value ~= "" and value or nil
        end,
        write = function(value)
            return cmd.stream('omarchy font set "$VALUE"', { env = { VALUE = value } })
        end,
    },
}

function M.get(key)
    local setting = M.settings[key]
    if not setting then
        local known = {}
        for name in pairs(M.settings) do
            table.insert(known, name)
        end
        table.sort(known)
        error("unknown Omarchy setting " .. key .. "; known settings: " .. table.concat(known, ", "))
    end
    return setting
end

return M
