local omarchy = require("omarchy_settings")

function PLUGIN:SettingsRead(ctx)
    local values = {}
    for _, key in ipairs(ctx.keys) do
        values[key] = omarchy.get(key).read()
    end
    return { values = values }
end
