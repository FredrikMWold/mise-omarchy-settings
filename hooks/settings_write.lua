local omarchy = require("omarchy_settings")

function PLUGIN:SettingsWrite(ctx)
    for _, change in ipairs(ctx.changes) do
        if type(change.to) ~= "string" then
            error(change.key .. " must be a string")
        end
        local code = omarchy.get(change.key).write(change.to)
        if code ~= 0 then
            error("setting " .. change.key .. " to " .. change.to .. " failed with status " .. tostring(code))
        end
    end
end
