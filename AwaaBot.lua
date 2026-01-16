--================================
-- Fish It Webhook Script (LUA)
-- Only Mythic & Secret
--================================

-- ===== CONFIG =====
local WEBHOOK_URL = "https://discord.com/api/webhooks/ISI_WEBHOOK_KAMU"

-- ===== SERVICES =====
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local Player = Players.LocalPlayer

-- ===== TYPE COLOR (ONLY 2) =====
local FishTypeColor = {
    Mythic = 15158332, -- merah
    Secret = 10181046  -- ungu
}

-- ===== FORMAT WEIGHT =====
local function FormatWeight(weight)
    if not weight then
        return "Unknown"
    end
    return string.format("%.2f kg", weight)
end

-- ===== SEND WEBHOOK =====
function SendFishWebhook(fishName, fishWeight, fishType)
    -- default type
    if fishType ~= "Mythic" and fishType ~= "Secret" then
        fishType = "Mythic"
    end

    local data = {
        username = "🎣 Fish It Logger",
        embeds = {{
            title = "Fish Obtained!",
            color = FishTypeColor[fishType],
            fields = {
                {
                    name = "👤 Player",
                    value = Player.Name,
                    inline = true
                },
                {
                    name = "🐟 Fish",
                    value = fishName or "Unknown",
                    inline = true
                },
                {
                    name = "⚖️ Weight",
                    value = FormatWeight(fishWeight),
                    inline = true
                },
                {
                    name = "🌟 Type",
                    value = fishType,
                    inline = true
                }
            },
            footer = {
                text = "Fish It Webhook"
            },
            timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ")
        }}
    }

    local req = http_request or request or syn.request
    if req then
        req({
            Url = WEBHOOK_URL,
            Method = "POST",
            Headers = {
                ["Content-Type"] = "application/json"
            },
            Body = HttpService:JSONEncode(data)
        })
    end
end

-- ===== EXAMPLE =====
-- SendFishWebhook("Ancient Shark", 12.5, "Mythic")
-- SendFishWebhook("Phantom Fish", 4.8, "Secret")
