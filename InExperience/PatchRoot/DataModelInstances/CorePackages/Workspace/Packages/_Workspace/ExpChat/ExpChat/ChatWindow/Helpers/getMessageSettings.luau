-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local ConfigModule = require(ExpChat.Config)
local MemoizeModule = require(ExpChat.memoize)
local FFlagEnableInExpChatRewriteModule = require(ExpChat.Flags.FFlagEnableInExpChatRewrite)
local FFlagExpChatGlobalTabDefaultModule = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)
local FormatGlobalChatPrefixModule = require(ExpChat.formatGlobalChatPrefix)

local function v6(PrefixText): boolean --[[ Line: 9 | Recovered 4 calls inlined by the compiler ]]
	return PrefixText == nil or PrefixText == ""
end

return (MemoizeModule(function(p1, p2, p3)
	-- upvalues: FFlagExpChatGlobalTabDefaultModule (copy), FormatGlobalChatPrefixModule (copy), FFlagEnableInExpChatRewriteModule (copy), ConfigModule (copy), v6 (copy)
	local Data = {
		text = p1.text or "",
		prefixText = if FFlagExpChatGlobalTabDefaultModule then FormatGlobalChatPrefixModule(p1.prefixText or "", p1, p3) else p1.prefixText or "",
		translation = p1.translation or "",
		useTranslation = p1.useTranslation,
		bodyTextProperties = {},
		prefixTextProperties = {},
		wasRewritten = if FFlagEnableInExpChatRewriteModule then p1.wasRewritten or false else nil,
		originalText = if FFlagEnableInExpChatRewriteModule then p1.originalText or "" else nil
	}
	
	if p2 then
		for i, _ in pairs(ConfigModule.DefaultChatWindowMessagePropertiesInstanceSettings) do
			Data.bodyTextProperties[i] = p2[i]
			Data.prefixTextProperties[i] = p2[i]
		end
	end
	if p1.chatWindowMessageProperties then
		local ChatWindowMessageProperties = p1.chatWindowMessageProperties
		local Text = ChatWindowMessageProperties.Text
		local Enabled: boolean = v6(Text)
		Data.text = if Enabled then Data.text else ChatWindowMessageProperties.Text
		local PrefixText = ChatWindowMessageProperties.PrefixText
		local Enabled1: boolean = v6(PrefixText)
		Data.prefixText = if Enabled1 then Data.prefixText else ChatWindowMessageProperties.PrefixText
		local Translation = ChatWindowMessageProperties.Translation
		local Enabled2: boolean = v6(Translation)
		Data.translation = if Enabled2 then Data.translation else ChatWindowMessageProperties.Translation
		
		for i1, _ in pairs(ConfigModule.DefaultChatWindowMessagePropertiesInstanceSettings) do
			Data.bodyTextProperties[i1] = ChatWindowMessageProperties[i1]
			Data.prefixTextProperties[i1] = ChatWindowMessageProperties[i1]
		end
		if ChatWindowMessageProperties.PrefixTextProperties then
			local PrefixTextProperties = ChatWindowMessageProperties.PrefixTextProperties
			local PrefixText1 = PrefixTextProperties.PrefixText
			local Enabled3: boolean = v6(PrefixText1)
			Data.prefixText = if Enabled3 then Data.prefixText else PrefixTextProperties.PrefixText
			
			for i2, _ in pairs(ConfigModule.DefaultChatWindowMessagePropertiesInstanceSettings) do
				Data.prefixTextProperties[i2] = PrefixTextProperties[i2]
			end
			local UIGradient = PrefixTextProperties:FindFirstChildOfClass("UIGradient")
			
			if UIGradient then
				local UIGradient1 = {}
				
				for i3, _ in pairs(ConfigModule.DefaultChatWindowChildrenCustomizationProperties.UIGradient) do
					UIGradient1[i3] = UIGradient[i3]
				end
				Data.prefixTextProperties.UIGradient = UIGradient1
			end
		end
	end
	return Data
end))