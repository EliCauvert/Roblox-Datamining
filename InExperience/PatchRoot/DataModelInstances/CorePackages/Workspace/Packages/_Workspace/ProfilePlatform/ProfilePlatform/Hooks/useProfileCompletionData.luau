-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local _ = require(Parent.SduiCoreSystem)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local CreateProfileCompletionPromptsConfigFunction = require(Parent.ProfilePlatformCommon).Utils.createProfileCompletionPromptsConfig
local ServerTriggeredModalsModule = require(Parent.ServerTriggeredModals)
local GetSduiApiStoreFunction = SduiSharedUtilitiesModule.getSduiApiStore
local FetchPromptsFunction = ServerTriggeredModalsModule.fetchPrompts

return function()
	-- upvalues: ReactModule (copy), CreateProfileCompletionPromptsConfigFunction (copy), FetchPromptsFunction (copy), GetSduiApiStoreFunction (copy), EnumsModule (copy), SignalsReactModule (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: CreateProfileCompletionPromptsConfigFunction (upval)
		return CreateProfileCompletionPromptsConfigFunction()
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: FetchPromptsFunction (upval), UseMemoResult (copy)
		FetchPromptsFunction(UseMemoResult, true)
	end, { UseMemoResult })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: FetchPromptsFunction (upval), CreateProfileCompletionPromptsConfigFunction (upval)
		FetchPromptsFunction(CreateProfileCompletionPromptsConfigFunction(), true)
	end, {})
	
	return SignalsReactModule.useSignalState((ReactModule.useCallback(function(p1)
		-- upvalues: GetSduiApiStoreFunction (upval), EnumsModule (upval)
		local DataResult = GetSduiApiStoreFunction().getData(EnumsModule.Components.ProfileCompletion).data(p1)
		
		if not DataResult then
			return nil
		end
		local v1 = nil
		local A = 0
		
		for _, Value in DataResult do
			if Value and Value.config then
				local DataUpdatedTimestamp = Value.dataUpdatedTimestamp or 0
				
				if not v1 or A < DataUpdatedTimestamp then
					v1 = Value.config
					A = DataUpdatedTimestamp
				end
			end
		end
		return v1
	end, {}))), UseResult
end