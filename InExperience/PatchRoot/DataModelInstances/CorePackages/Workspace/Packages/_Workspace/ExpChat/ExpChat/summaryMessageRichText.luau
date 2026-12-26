-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local TextChatService = game:GetService("TextChatService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local FoundationModule = require(Parent.Foundation)
local UIBloxModule = require(Parent.UIBlox)
local ConfigModule = require(ExpChat.Config)
local FStringExpChatSummaryPrefixTextModule = require(ExpChat.Flags.FStringExpChatSummaryPrefixText)
local FFlagExpChatPolishSummaryMessageUIModule = require(ExpChat.Flags.FFlagExpChatPolishSummaryMessageUI)

local function ceilToEven(Value: number): number --[[ Line: 15 | Recovered 1 call inlined by the compiler ]]
	local Ceiled = math.ceil(Value)
	
	if Ceiled % 2 == 1 then
		Ceiled += 1
	end
	return (math.max(0, Ceiled))
end

local function calculateSummaryTextSize(ChatWindowTextSize: number): number --[[ Line: 23 | Recovered 8 calls inlined by the compiler ]]
	return (math.max(0, ChatWindowTextSize - 2))
end

local function getSummaryTextSizeFromConfiguration(): number --[[ Line: 27 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: TextChatService (copy), ConfigModule (copy), calculateSummaryTextSize (copy)
	local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
	
	return if ChatWindowConfiguration then calculateSummaryTextSize(ChatWindowConfiguration.TextSize) else calculateSummaryTextSize(ConfigModule.ChatWindowTextSize)
end

return {
	getSummaryIconPrefix = function(A: number): string
		-- upvalues: FFlagExpChatPolishSummaryMessageUIModule (copy), TextChatService (copy), ConfigModule (copy), FoundationModule (copy), FStringExpChatSummaryPrefixTextModule (copy), ceilToEven (copy), calculateSummaryTextSize (copy), getSummaryTextSizeFromConfiguration (copy)
		if not FFlagExpChatPolishSummaryMessageUIModule then
			return `<font weight='600' family='rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json'>{FoundationModule.Enums.IconName.Nebula}</font>{FStringExpChatSummaryPrefixTextModule}`
		end
		local SummaryTextSize = nil
		if A then
			SummaryTextSize = calculateSummaryTextSize(A)
		else
			SummaryTextSize = getSummaryTextSizeFromConfiguration()
		end
		return `<font weight='600' size="{ceilToEven(SummaryTextSize * 3 / 4)}" family='rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json'>{FoundationModule.Enums.IconName.Nebula}</font>{FStringExpChatSummaryPrefixTextModule}`
	end,
	wrapInSummaryMutedStyle = function(p1, p2, p3: number): string
		-- upvalues: FFlagExpChatPolishSummaryMessageUIModule (copy), UIBloxModule (copy), TextChatService (copy), ConfigModule (copy), calculateSummaryTextSize (copy), getSummaryTextSizeFromConfiguration (copy)
		if not FFlagExpChatPolishSummaryMessageUIModule then
			return `<font color='#{p3 or "BCBEC8"}' size="{ConfigModule.ChatWindowTextSize - 2}">{p1}</font>`
		end
		local Hex = UIBloxModule.App.Style.Colors.LightGrey:ToHex()
		local SummaryTextSize = nil
		
		if p3 then
			SummaryTextSize = calculateSummaryTextSize(p3)
		else
			SummaryTextSize = getSummaryTextSizeFromConfiguration()
		end
		return `<font color='#{Hex}' weight='600' size="{SummaryTextSize}">{p1}</font>`
	end
}