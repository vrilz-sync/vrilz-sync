if not game:IsLoaded() then game.Loaded:Wait() end
repeat task.wait() until game:GetService("Players").LocalPlayer
task.wait(math.random())

local BASE = "https://raw.githubusercontent.com/anakpungut014-sys/projectvh/refs/heads/main/"

local routes = {
    [124216119978534] = { "RideAPet",     BASE .. "features_rideapet.lua",   BASE .. "ui_rideapet.lua" },
    [120219252362013] = { "Throw Food",   BASE .. "features_bikeforegg.lua", BASE .. "ui_bikeforegg.lua" },
    [118517641508250] = { "Mount Soreya", BASE .. "features_soreya.lua",     BASE .. "ui_soreya.lua" },
    [76427490154192]  = { "Mount Lonely", BASE .. "features_lonely.lua",     BASE .. "ui_lonely.lua" },
    [96058414266541]  = { "Mount Senady", BASE .. "features_senady.lua",     BASE .. "ui_senady.lua" },
    [79724399792884]  = { "Mount Forgotten", BASE .. "features_forgotten.lua", BASE .. "ui_forgotten.lua" },
}

local route = routes[game.PlaceId] or routes[game.GameId]
if not route then return end

local function load(url)
    local ok, src = pcall(game.HttpGet, game, url .. "?v=" .. os.time())
    if not ok or type(src) ~= "string" or #src < 100 then
        warn("[VRILZHUB] fetch gagal:", url, src)
        return nil
    end
    local fn, err = loadstring(src)
    if not fn then
        warn("[VRILZHUB] compile gagal:", url, err)
        return nil
    end
    local ok2, res = pcall(fn)
    if not ok2 then
        warn("[VRILZHUB] run gagal:", url, res)
        return nil
    end
    return res
end

-- hapus UI lama kalau masih ada, jadi boleh execute ulang kapan saja
for _, p in ipairs({ game:GetService("CoreGui"), gethui and gethui() or nil }) do
    for _, name in ipairs({ "VRILZHUB_RideAPet", "VH_KeySystem", "VH_Announcement" }) do
        local old = p:FindFirstChild(name)
        if old then pcall(function() old:Destroy() end) end
    end
end

local Shared = {}
_G.VRILZ_Shared = Shared
_G.VRILZ_UI_Shared = Shared

local Features = load(route[2])
if not Features then return end

local UI = load(route[3])
if not UI then return end

_G.VRILZ_Features = Features

local ok, err = pcall(UI.Init, Shared)
if not ok then
    return warn("[VRILZHUB] UI.Init gagal:", err)
end

print("[VRILZHUB] Loaded:", route[1])
