-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local ReactModule = require(Parent.React)
local PromiseModule = require(Parent.Promise)
local EditDisplayNameModule = require(script.Parent.EditDisplayName)
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local GetResult = require(Parent.UserProfiles).Stores.UserProfileStore.get()
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local UpdateUserDisplayNameModule = require(EditProfile.Stores.Requests.updateUserDisplayName)
local ValidateUserDisplayNameModule = require(EditProfile.Stores.Requests.validateUserDisplayName)
local AnalyticsServiceV2Module = require(EditProfile.Analytics.AnalyticsServiceV2)
local FFlagEditProfileSkipUnchangedDisplayNameSaveModule = require(EditProfile.Flags.FFlagEditProfileSkipUnchangedDisplayNameSave)

return function(p1)
	-- upvalues: UseLocalUserIdFunction (copy), ReactModule (copy), GetResult (copy), UseSignalStateFunction (copy), AnalyticsServiceV2Module (copy), FFlagEditProfileSkipUnchangedDisplayNameSaveModule (copy), PromiseModule (copy), UpdateUserDisplayNameModule (copy), ValidateUserDisplayNameModule (copy), EditDisplayNameModule (copy)
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	local UseSignalStateResult = UseSignalStateFunction((ReactModule.useMemo(function()
		-- upvalues: GetResult (upval), UseLocalUserIdResult (copy)
		return GetResult.fetchNamesByUserIds({ (tostring(UseLocalUserIdResult)) })
	end, { UseLocalUserIdResult })))
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult (copy)
		return UseSignalStateResult and UseSignalStateResult.status == "success" and UseSignalStateResult.data and #UseSignalStateResult.data > 0 and UseSignalStateResult.data[1].names.getDisplayName(false) or ""
	end, { UseSignalStateResult })
	local UseStateResult, UseStateResult2 = ReactModule.useState(UseMemoResult)
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(p2)
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: AnalyticsServiceV2Module (upval)
		AnalyticsServiceV2Module.sendDisplayNameModalLoaded()
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), FFlagEditProfileSkipUnchangedDisplayNameSaveModule (upval), UseStateResult (copy), UseMemoResult (copy), PromiseModule (upval), UpdateUserDisplayNameModule (upval), UseLocalUserIdResult (copy), AnalyticsServiceV2Module (upval), UseSignalStateResult (copy)
		p1.registerSaveHandler(function()
			-- upvalues: FFlagEditProfileSkipUnchangedDisplayNameSaveModule (upval), UseStateResult (upval), UseMemoResult (upval), PromiseModule (upval), UpdateUserDisplayNameModule (upval), UseLocalUserIdResult (upval), AnalyticsServiceV2Module (upval), UseSignalStateResult (upval)
			if FFlagEditProfileSkipUnchangedDisplayNameSaveModule and UseStateResult == UseMemoResult then
				return PromiseModule.resolve()
			else
				return UpdateUserDisplayNameModule(tostring(UseLocalUserIdResult), UseStateResult):andThen(function(Result)
					-- upvalues: AnalyticsServiceV2Module (upval), UseStateResult (upval), UseSignalStateResult (upval)
					AnalyticsServiceV2Module.sendDisplayNameSaved(UseStateResult)
					
					if UseSignalStateResult and UseSignalStateResult.data and #UseSignalStateResult.data > 0 then
						local Entry = UseSignalStateResult.data[1]
						
						if Entry.names.setDisplayName then
							Entry.names.setDisplayName(Result)
						end
					end
				end)
			end
		end)
	end, {
		p1.registerSaveHandler,
		UseLocalUserIdResult,
		UseStateResult,
		UseSignalStateResult,
		if FFlagEditProfileSkipUnchangedDisplayNameSaveModule then UseMemoResult else nil
	})
	
	return ReactModule.createElement(EditDisplayNameModule, {
		initialDisplayName = UseMemoResult,
		onDataChange = UseResult,
		validateDisplayName = function(p2)
			-- upvalues: ValidateUserDisplayNameModule (upval), UseLocalUserIdResult (copy)
			return ValidateUserDisplayNameModule(tostring(UseLocalUserIdResult), p2)
		end,
		updateErrorState = p1.updateErrorState,
		textBoxRef = p1.textBoxRef
	})
end