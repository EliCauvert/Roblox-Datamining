-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local ReactModule = require(Parent.React)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local SharedFlagsModule = require(Parent.SharedFlags)
local MomentsGating = require(Parent.Loggers).Logger:new("Moments.Gating")
local FFlagEnableArgus = SharedFlagsModule.FFlagEnableArgus
local FFlagArgoEnableMoments = SharedFlagsModule.FFlagArgoEnableMoments
local DebugMomentsGating = game:DefineFastFlag("DebugMomentsGating", false)
local GetMomentsCapabilitiesModule = require(MomentsCommon.Stores.GetMomentsCapabilities)
local GetIsSupportedOnPlatformModule = require(MomentsCommon.Utils.getIsSupportedOnPlatform)

return function()
	-- upvalues: FFlagEnableArgus (copy), GetMomentsCapabilitiesModule (copy), UseSignalStateFunction (copy), GetIsSupportedOnPlatformModule (copy), ReactModule (copy), FFlagArgoEnableMoments (copy), DebugMomentsGating (copy), MomentsGating (copy)
	local MomentsCapabilitiesModule = GetMomentsCapabilitiesModule(false)
	local UseSignalStateResult = UseSignalStateFunction(MomentsCapabilitiesModule.getHasMomentsAccess)
	local UseSignalStateResult1 = UseSignalStateFunction(MomentsCapabilitiesModule.getIsInfluencerContentEnabled)
	local UseSignalStateResult2 = UseSignalStateFunction(MomentsCapabilitiesModule.getCanCreateMoments)
	local IsSupportedOnPlatformModule = GetIsSupportedOnPlatformModule()
	local UseSignalStateResult3 = FFlagEnableArgus and UseSignalStateResult
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FFlagArgoEnableMoments (upval), UseSignalStateResult3 (copy), FFlagEnableArgus (copy), UseSignalStateResult (copy), IsSupportedOnPlatformModule (copy), UseSignalStateResult2 (copy), UseSignalStateResult1 (copy)
		return {
			isMasterEnabled = FFlagEnableArgus,
			isAmpPolicyEnabled = UseSignalStateResult,
			isMomentsEnabled = UseSignalStateResult3,
			isSupportedOnPlatform = IsSupportedOnPlatformModule,
			isFlyoutEntryEnabled = UseSignalStateResult3,
			isTabEnabled = FFlagArgoEnableMoments and UseSignalStateResult3,
			isCreationEnabled = UseSignalStateResult3 and UseSignalStateResult2,
			platformIntegrationEnabled = UseSignalStateResult3,
			influencerUploadsEnabled = UseSignalStateResult3 and UseSignalStateResult1
		}
	end, {
		FFlagEnableArgus, UseSignalStateResult, UseSignalStateResult3,
		IsSupportedOnPlatformModule, UseSignalStateResult, UseSignalStateResult1,
		UseSignalStateResult2
	})
	ReactModule.useEffect(function()
		-- upvalues: DebugMomentsGating (upval), MomentsGating (upval), UseMemoResult (copy), FFlagArgoEnableMoments (upval)
		if DebugMomentsGating then
			MomentsGating:debug("Moments.Gating master={} ampPolicy={} moments={} supportedOnPlatform={} platformIntegration={} influencerUploads={} creation={} flyout={} tab={} forceAll={}", tostring(UseMemoResult.isMasterEnabled), tostring(UseMemoResult.isAmpPolicyEnabled), tostring(UseMemoResult.isMomentsEnabled), tostring(UseMemoResult.isSupportedOnPlatform), tostring(UseMemoResult.platformIntegrationEnabled), tostring(UseMemoResult.influencerUploadsEnabled), tostring(UseMemoResult.isCreationEnabled), tostring(UseMemoResult.isFlyoutEntryEnabled), tostring(UseMemoResult.isTabEnabled), (tostring(FFlagArgoEnableMoments)))
		end
	end, { DebugMomentsGating, UseMemoResult })
	
	return UseMemoResult
end