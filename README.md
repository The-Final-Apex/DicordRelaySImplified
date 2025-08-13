# Minetest Discord Bridge

This mod sends in-game chat messages to a Discord channel using webhooks.

## 📦 Installation

1. Place this mod in your Minetest `mods` folder.
2. Enable the HTTP API in `minetest.conf` by adding:
   ```
   secure.http_mods = your_mod_name
   ```
3. Restart the server.

## 🔗 Setting up a Discord Webhook

1. Go to your Discord server and navigate to the channel you want messages to appear in.
2. Click the **gear icon** next to the channel name to open channel settings.
3. Go to **Integrations** → **Webhooks** → **New Webhook**.
4. Give your webhook a name and optionally an avatar.
5. Copy the **Webhook URL**.

## ⚙️ Configuring the Mod

In your mod's `.lua` file, replace:
```lua
local discord_webhook = ""
```
with:
```lua
local discord_webhook = "YOUR_WEBHOOK_URL"
```

## 📌 Notes
- Discord messages are limited to 2000 characters.
- Commands starting with `/` are ignored.
- The `/status` command sends player count and uptime to both the player and Discord.

## 💡 Multiple Channels
If you want different messages to go to different channels:
- Create multiple webhooks (one per channel).
- Add more `http.fetch` calls with the respective URLs.

---
**Enjoy your Minetest-Discord connection!**
