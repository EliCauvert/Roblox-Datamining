-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local Parent = script:FindFirstAncestor("ExpChat").Parent
local SignalsModule = require(Parent.Signals)
local SharedFlagsModule = require(Parent.SharedFlags)
local CreateUserChatSettingStoreModule = require(script.createUserChatSettingStore)
local FFlagAIRephraseSettingEnabled = SharedFlagsModule.FFlagAIRephraseSettingEnabled
local FFlagChatSummariesSettingEnabled = SharedFlagsModule.FFlagChatSummariesSettingEnabled

local function applyAIRephraseFeatureValue(p1, p2, Callback: (any) -> (), Callback1: (any) -> ()) --[[ Line: 15 | Recovered 1 call inlined by the compiler ]]
	if p1 == "AIRephraseSettingStatus" then
		Callback(p2 == "Enabled" or p2 == "Disabled")
		Callback1(p2 == "Enabled")
	end
end

local function buildAIRephraseConfig()
	-- upvalues: applyAIRephraseFeatureValue (copy)
	return {
		requiresChatEnabled = true,
		setupListener = function(_, _)
			return function() end
		end,
		buildFeatureValueHandler = function(p1, p2)
			-- upvalues: applyAIRephraseFeatureValue (upval)
			return function(p3, p4)
				-- upvalues: p1 (copy), p2 (copy), applyAIRephraseFeatureValue (upval)
				applyAIRephraseFeatureValue(p3, p4, p1, p2)
			end
		end,
		onSetEnabled = function(p1, Callback: (any) -> ())
			Callback(p1)
		end
	}
end

local function applyChatSummariesFeatureValue(p1, p2, Callback: (any) -> (), Callback1: (any) -> ()) --[[ Line: 44 | Recovered 1 call inlined by the compiler ]]
	if p1 == "AllowThirdPartySummary" then
		Callback(p2 == "Enabled" or p2 == "Disabled")
		Callback1(p2 == "Enabled")
	end
end

local function buildChatSummariesConfig()
	-- upvalues: applyChatSummariesFeatureValue (copy)
	return {
		requiresChatEnabled = false,
		setupListener = function(_, _)
			return function() end
		end,
		buildFeatureValueHandler = function(p1, p2)
			-- upvalues: applyChatSummariesFeatureValue (upval)
			return function(p3, p4)
				-- upvalues: p1 (copy), p2 (copy), applyChatSummariesFeatureValue (upval)
				applyChatSummariesFeatureValue(p3, p4, p1, p2)
			end
		end,
		onSetEnabled = function(p1, Callback: (any) -> ())
			Callback(p1)
		end
	}
end

local Computed = if FFlagAIRephraseSettingEnabled then SignalsModule.createComputed(function()
	-- upvalues: CreateUserChatSettingStoreModule (copy), buildAIRephraseConfig (copy)
	return CreateUserChatSettingStoreModule((buildAIRephraseConfig()))
end) else nil
local Computed1 = if FFlagChatSummariesSettingEnabled then SignalsModule.createComputed(function()
	-- upvalues: CreateUserChatSettingStoreModule (copy), buildChatSummariesConfig (copy)
	return CreateUserChatSettingStoreModule((buildChatSummariesConfig()))
end) else nil

return {
	getAIRephraseSettingStore = Computed,
	getChatSummariesSettingStore = Computed1,
	updateExpChatFeatureValue = function(p1, p2)
		-- upvalues: Computed (copy), Computed1 (copy)
		if Computed then
			Computed(false).setIsSettingVisible(p1, p2)
		end
		if Computed1 then
			Computed1(false).setIsSettingVisible(p1, p2)
		end
	end
}