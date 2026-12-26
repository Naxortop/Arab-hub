local function loadHub()
    local url = "https://raw.githubusercontent.com/Naxortop/arab-hub/main/install.json"
    local ok, res = pcall(game.HttpGet, game, url, true)
    if not ok or not res then
        warn("Failed to reach install.json")
        return
    end
    
    local decoder = game:GetService("HttpService")
    local data = decoder:JSONDecode(res)
    if not data or not data.commit then
        warn("Invalid commit data")
        return
    end

    local scriptUrl = "https://raw.githubusercontent.com/Naxortop/arab-hub/" .. data.commit .. "/ArabHub.lua"
    local scriptOk, scriptRes = pcall(game.HttpGet, game, scriptUrl, true)
    if not scriptOk or not scriptRes then
        warn("Failed to reach ArabHub.lua")
        return
    end

    local func, err = loadstring(scriptRes, "=ArabHub")
    if not func then
        warn("Compile error: " .. tostring(err))
        return
    end
    
    func()
end

loadHub()
