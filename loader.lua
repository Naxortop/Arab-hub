local RAW = "https://raw.githubusercontent.com/Naxortop/arab-hub/main/"
local ROOT, SCRIPT, LIST = "ArabHub", "ArabHub.lua", "install.json"
local genv = (type(getgenv) == "function" and getgenv()) or _G
if genv.ARAB_INSTALLING then return end
genv.ARAB_INSTALLING = true

local Http = game:GetService("HttpService")
local RunService = game:GetService("RunService")

local function fetch(url)
    local ok, res
    for i = 1, 3 do
        ok, res = pcall(function() return game:HttpGet(url, true) end)
        if ok and res and #res > 0 then return res end
        task.wait(1)
    end
    return nil, res
end

local function install()
    local body, err = fetch(RAW .. LIST)
    if not body then
        warn("ARAB Hub Error: Could not reach download link. " .. tostring(err))
        return
    end

    local list = Http:JSONDecode(body)
    if not list or not list.commit then
        warn("ARAB Hub Error: Invalid list format.")
        return
    end

    local commitUrl = "https://raw.githubusercontent.com/Naxortop/arab-hub/" .. list.commit .. "/"
    local scriptData = fetch(commitUrl .. SCRIPT)
    if not scriptData then
        warn("ARAB Hub Error: Could not fetch main script from commit.")
        return
    end

    local success, err = pcall(loadstring(scriptData, "=ArabHub"))
    if not success then
        warn("ARAB Hub Error: Failed to execute script: " .. tounicode(err))
    end
end

task.spawn(function()
    pcall(install)
    genv.ARAB_INSTALLING = nil
end)
