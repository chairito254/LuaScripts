-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Config\\DiscordSocialConfig.lua

local clientId = ClientConfigDiscordSocialClientId

if not clientId or clientId == "" then
	clientId = "1526112706992672831"
end

local DiscordSocialConfig = {
	clientId = clientId,
	enabled = ClientConfigDiscordSocialEnabled ~= false
}

return DiscordSocialConfig
