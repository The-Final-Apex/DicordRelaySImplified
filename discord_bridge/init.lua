local discord_webhook = "https://discord.com/api/webhooks/1404884093543383080/XxkhuREj0tKfLancUg1ow_0GmOP_rAUfwgNmKBhDgmzFvE0g9hJMlMlD5PIy0zxSY2Cz" -- Replace with your actual webhook URL
local discord_prefix = "[DISCORD] "
local http = minetest.request_http_api() -- Get HTTP API early

-- Store pending Discord messages
local discord_message_queue = {}
local last_message_time = 0

-- Function to safely send to Discord
local function send_to_discord(message)
    if not http or discord_webhook == "" then return end
    
    local payload = {
        content = message:sub(1, 2000),  -- Trim to Discord's 2000-char limit
        username = "Minetest Server",
        avatar_url = "https://www.minetest.net/media/logo.png"
    }
    
    local json = minetest.write_json(payload)
    if not json then
        minetest.log("error", "[Discord] Failed to encode JSON")
        return
    end
    
    http.fetch({
        url = discord_webhook,
        method = "POST",
        extra_headers = { "Content-Type: application/json" },  -- Critical!
        data = json,
        timeout = 3
    }, function(res)
        if not res.succeeded then
            minetest.log("error", "[Discord] Error: " .. (res.error or "unknown"))
        end
    end)
end

-- Register chat callback
minetest.register_on_chat_message(function(name, message)
    if discord_webhook == "" then return false end
    if message:sub(1, 1) == "/" then return false end -- Ignore commands
    
    send_to_discord("**" .. name .. "**: " .. message)
    return false
end)

-- Status command
minetest.register_chatcommand("status", {
    description = "Show server status",
    func = function(name)
        local player_count = #minetest.get_connected_players()
        local uptime = minetest.get_server_uptime()
        local msg = string.format("Players: %d | Uptime: %.1f minutes", 
            player_count, uptime/60)
        
        minetest.chat_send_player(name, msg)
        if discord_webhook ~= "" then
            send_to_discord("**!status**: " .. msg)
        end
        return true
    end
})

minetest.log("action", "[Discord Bridge] Loaded!")
