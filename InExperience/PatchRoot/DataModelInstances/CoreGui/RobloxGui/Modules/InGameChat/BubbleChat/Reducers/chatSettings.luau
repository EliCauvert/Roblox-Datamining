-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local CorePackages = game:GetService("CorePackages")
local _ = require(CorePackages.Packages.Cryo)
local RoduxModule = require(CorePackages.Packages.Rodux)
local ChatSettingsModule = require(script.Parent.Parent.ChatSettings)

local function deepCopy(ChatSettingsModule)
	-- upvalues: deepCopy (copy)
	if type(ChatSettingsModule) ~= "table" then
		return ChatSettingsModule
	end
	local T = {}
	
	for i, Value in pairs(ChatSettingsModule) do
		T[i] = deepCopy(Value)
	end
	return T
end

local function mergeInto(p1, Settings)
	-- upvalues: mergeInto (copy)
	for i, Setting in pairs(Settings) do
		if type(Setting) ~= "table" then
			p1[i] = Setting
		elseif p1[i] then
			mergeInto(p1[i], Setting)
		end
	end
end

return (RoduxModule.createReducer(ChatSettingsModule, {
	[require(script.Parent.Parent.Actions.UpdateChatSettings).name] = function(_, p2)
		-- upvalues: deepCopy (copy), ChatSettingsModule (copy), mergeInto (copy)
		local DeepCopyResult = deepCopy(ChatSettingsModule)
		mergeInto(DeepCopyResult, p2.settings)
		local UserSpecificSettings = p2.settings.UserSpecificSettings
		
		if UserSpecificSettings then
			for i, UserSpecificSetting in pairs(UserSpecificSettings) do
				local DeepCopyResult1 = deepCopy(ChatSettingsModule)
				DeepCopyResult1.UserSpecificSettings = nil
				mergeInto(DeepCopyResult1, UserSpecificSetting)
				DeepCopyResult.UserSpecificSettings[i] = DeepCopyResult1
			end
		end
		return DeepCopyResult
	end
}))