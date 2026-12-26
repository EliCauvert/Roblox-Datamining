-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local ReactModule = require(Parent.React)
local HttpRequestModule = require(Parent.HttpRequest)
local ProfilePlatformCommonModule = require(Parent.ProfilePlatformCommon)
local SignalsReactModule = require(Parent.SignalsReact)
local FFlagRobloxSubscriptionOnboardingSheet = require(Parent.SharedFlags).FFlagRobloxSubscriptionOnboardingSheet
local ConstantsModule = require(AvatarExperienceProfilePictureEditor.Constants)
local _ = require(AvatarExperienceProfilePictureEditor.Shared.parseCloseupCameraConfig)
local _ = require(AvatarExperienceProfilePictureEditor.Common.Enums)
local UserAvatarConfigurationsApiModule = require(AvatarExperienceProfilePictureEditor.Api.userAvatarConfigurationsApi)
local UserAvatarConfigurationsCacheModule = require(AvatarExperienceProfilePictureEditor.Api.userAvatarConfigurationsCache)
local ProfileRefreshSignal = ProfilePlatformCommonModule.Signals.ProfileRefreshSignal
local UseSignalStateFunction = SignalsReactModule.useSignalState
local Data = {
	emoteAssetId = nil,
	distanceScale = ConstantsModule.DefaultDistanceScale,
	yRotDeg = ConstantsModule.DefaultYRotDeg,
	fieldOfViewDeg = ConstantsModule.DefaultFieldOfViewDeg
}
local ConfigResult = HttpRequestModule.config({
	requestFunction = function(p1, p2, p3)
		-- upvalues: HttpRequestModule (copy)
		return HttpRequestModule.requestFunctions.RequestInternal(p1, p2, p3)
	end
})

return function(Current, p1)
	-- upvalues: UserAvatarConfigurationsApiModule (copy), UseSignalStateFunction (copy), ProfileRefreshSignal (copy), ReactModule (copy), Data (copy), FFlagRobloxSubscriptionOnboardingSheet (copy), UserAvatarConfigurationsCacheModule (copy), ConfigResult (copy)
	local NoP4: boolean = not p1 or p1.listenToProfileRefreshSignal ~= false
	local SelectionTypes = if p1 then p1.selectionTypes else UserAvatarConfigurationsApiModule.DEFAULT_SELECTION_TYPES
	local UseSignalStateResult = UseSignalStateFunction(ProfileRefreshSignal.getProfileRefreshSignal)
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	local UseRefResult = ReactModule.useRef(0)
	ReactModule.useEffect(function()
		-- upvalues: NoP4 (copy), UseSignalStateResult (copy), UseRefResult (copy), UseStateResult2 (copy)
		if not NoP4 then return end
		if UseRefResult.current < UseSignalStateResult then
			UseRefResult.current = UseSignalStateResult
			UseStateResult2(function(A: number): number
				return A + 1
			end)
		end
	end, { NoP4, UseSignalStateResult })
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(Data)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(nil)
	local UseStateResult4, UseStateResult2_3 = ReactModule.useState(true)
	local UseStateResult2_4 = nil
	local UseStateResult5 = nil
	
	if FFlagRobloxSubscriptionOnboardingSheet then
		UseStateResult5, UseStateResult2_4 = ReactModule.useState(false)
	else
		UseStateResult5 = false
		
		UseStateResult2_4 = function(_) end
	end
	local UseRefResult1 = ReactModule.useRef(false)
	local UseRefResult2 = ReactModule.useRef(nil)
	local UseRefResult3 = ReactModule.useRef(UseStateResult)
	ReactModule.useEffect(function()
		-- upvalues: Current (copy), UseRefResult1 (copy), UseRefResult2 (copy), UseRefResult3 (copy), UseStateResult (copy), UseStateResult2_1 (copy), Data (upval), UseStateResult2_2 (copy), UseStateResult2_4 (ref), UseStateResult2_3 (copy), UserAvatarConfigurationsCacheModule (upval), ConfigResult (upval), SelectionTypes (copy)
		local Flag = false
		
		if Current == nil then
			UseRefResult1.current = false
			UseRefResult2.current = nil
			UseRefResult3.current = UseStateResult
			UseStateResult2_1(Data)
			UseStateResult2_2(nil)
			UseStateResult2_4(false)
			UseStateResult2_3(false)
			
			return
		end
		if UseRefResult2.current ~= Current then
			UseRefResult1.current = false
			UseRefResult2.current = Current
			UseStateResult2_1(Data)
			UseStateResult2_2(nil)
			UseStateResult2_4(false)
		end
		if UseRefResult3.current ~= UseStateResult then
			UserAvatarConfigurationsCacheModule.invalidate(Current)
			UseRefResult3.current = UseStateResult
		end
		if not UseRefResult1.current then
			UseStateResult2_3(true)
		end
		UserAvatarConfigurationsCacheModule.fetchCached(ConfigResult, Current, SelectionTypes):andThen(function(Result)
			-- upvalues: Flag (ref), UseStateResult2_1 (upval), UseStateResult2_2 (upval), UseStateResult2_4 (upval), UseRefResult1 (upval), UseStateResult2_3 (upval)
			if not Flag then
				UseStateResult2_1(Result.parsed.closeupCameraConfig)
				UseStateResult2_2(Result.parsed.profileFrameAssetId)
				UseStateResult2_4(false)
				UseRefResult1.current = true
				UseStateResult2_3(false)
			end
		end):catch(function(_)
			-- upvalues: Flag (ref), UseStateResult2_4 (upval), UseRefResult1 (upval), UseStateResult2_3 (upval)
			if not Flag then
				UseStateResult2_4(true)
				UseRefResult1.current = true
				UseStateResult2_3(false)
			end
		end)
		
		return function()
			-- upvalues: Flag (ref)
			Flag = true
		end
	end, { Current, UseStateResult, SelectionTypes })
	
	return UseStateResult1, UseStateResult3, UseStateResult4, UseStateResult5
end