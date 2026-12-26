-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local CreateMakeupLookModule = require(AvatarExperienceCatalog.Api.CreateMakeupLook.createMakeupLook)
local Parent = AvatarExperienceCatalog.Parent
local AvatarExperienceCommonModule = require(Parent.AvatarExperienceCommon)
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local AvatarExperienceAnalyticsModule = require(Parent.AvatarExperienceAnalytics)
local PerformFetch = require(Parent.Http).PerformFetch
local PromiseModule = require(Parent.Promise)
local ToastRoduxModule = require(Parent.ToastRodux)
local MutedErrorFunction = require(Parent.Loggers).mutedError
local Constants = AvatarExperienceCommonModule.Constants
local AvatarEditorConstants = AvatarExperienceCommonModule.Constants.AVATAR_EDITOR_CONSTANTS
local ToastType = ToastRoduxModule.Enums.ToastType
local SetCurrentToastMessageFunction = ToastRoduxModule.Actions.SetCurrentToastMessage
local IsMakeupOrEyebrowEyelashAssetTypeFunction = AvatarExperienceCommonModule.Utils.isMakeupOrEyebrowEyelashAssetType
local Constants1 = AvatarExperienceAnalyticsModule.Constants
local AvatarEditorServiceCounterStatus = Constants1.AVATAR_EDITOR_SERVICE_COUNTER_STATUS
local ReportAvatarEventCounterNoAnalyticsArgumentFunction = AvatarExperienceAnalyticsModule.reportAvatarEventCounterNoAnalyticsArgument
local ReportAvatarEditorServiceCounterFunction = AvatarExperienceAnalyticsModule.reportAvatarEditorServiceCounter
local ReportAvatarEventCounterV1Function = AvatarExperienceAnalyticsModule.reportAvatarEventCounterV1
local FIntAXLookOutfitCreationDelayMs = AvatarExperienceFlagsModule.FIntAXLookOutfitCreationDelayMs
local FFlagAXMISSaveWearFix = AvatarExperienceFlagsModule.FFlagAXMISSaveWearFix
local FFlagAXAvatarEditorServiceTelemetryV2 = AvatarExperienceFlagsModule.FFlagAXAvatarEditorServiceTelemetryV2
local FFlagAXDeprecateAvatarEditorServiceTelemetryV1 = AvatarExperienceFlagsModule.FFlagAXDeprecateAvatarEditorServiceTelemetryV1
local Data = {
	toastMessage = "Feature.Avatar.Message.UnknownErrorCreatingMakeupLook",
	isLocalized = false,
	toastType = ToastType.InformationMessage
}

return function(p1, Name, p2, Callback1, Callback)
	-- upvalues: PerformFetch (copy), AvatarEditorConstants (copy), FFlagAXMISSaveWearFix (copy), IsMakeupOrEyebrowEyelashAssetTypeFunction (copy), MutedErrorFunction (copy), PromiseModule (copy), Constants (copy), FIntAXLookOutfitCreationDelayMs (copy), FFlagAXAvatarEditorServiceTelemetryV2 (copy), ReportAvatarEditorServiceCounterFunction (copy), Constants1 (copy), AvatarEditorServiceCounterStatus (copy), CreateMakeupLookModule (copy), ReportAvatarEventCounterV1Function (copy), SetCurrentToastMessageFunction (copy), Data (copy), FFlagAXDeprecateAvatarEditorServiceTelemetryV1 (copy), ReportAvatarEventCounterNoAnalyticsArgumentFunction (copy)
	return PerformFetch.Single(AvatarEditorConstants.CreateMakeupLookKey, function(p3)
		-- upvalues: FFlagAXMISSaveWearFix (upval), p2 (copy), IsMakeupOrEyebrowEyelashAssetTypeFunction (upval), MutedErrorFunction (upval), PromiseModule (upval), Callback (copy), Constants (upval), Name (copy), FIntAXLookOutfitCreationDelayMs (upval), FFlagAXAvatarEditorServiceTelemetryV2 (upval), ReportAvatarEditorServiceCounterFunction (upval), Constants1 (upval), AvatarEditorServiceCounterStatus (upval), CreateMakeupLookModule (upval), p1 (copy), Callback1 (copy), ReportAvatarEventCounterV1Function (upval), SetCurrentToastMessageFunction (upval), Data (upval), FFlagAXDeprecateAvatarEditorServiceTelemetryV1 (upval), ReportAvatarEventCounterNoAnalyticsArgumentFunction (upval)
		local State = p3:getState()
		local AvatarScales = State.AvatarExperience.AvatarEditor.Character.AvatarScales
		local AvatarType = State.AvatarExperience.AvatarEditor.Character.AvatarType
		local EquippedAssets = if FFlagAXMISSaveWearFix then State.AvatarExperience.AvatarEditor.Character.EquippedAssets else nil
		local BodyColor3s = {}
		
		for i, BodyColor3 in State.AvatarExperience.AvatarEditor.Character.BodyColor3s do
			BodyColor3s[i] = BodyColor3:ToHex()
		end
		local Assets = {}
		
		for _, Value in p2 do
			if Value.itemSubType and IsMakeupOrEyebrowEyelashAssetTypeFunction(Value.itemSubType) and Value.selectedInTryOnManager then
				table.insert(Assets, {
					id = tonumber(Value.itemId),
					meta = { order = Value.order, version = tonumber(Value.version) }
				})
			end
		end
		if #Assets == 0 then
			MutedErrorFunction("SaveAsMakeupLookThunk: No valid makeup assets to save")
			
			return PromiseModule.resolve()
		end
		if FFlagAXMISSaveWearFix and Callback then
			local CallbackResult = Callback(State, p2)
			local Orders = {}
			
			if CallbackResult then
				for _, MakeupDescription in CallbackResult:GetChildren() do
					if MakeupDescription:IsA("MakeupDescription") then
						Orders[tostring(MakeupDescription.assetId)] = MakeupDescription.order
					end
				end
			end
			for i1, _ in Constants.ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE do
				if EquippedAssets and EquippedAssets[i1] then
					for Id, Value in EquippedAssets[i1] do
						if Orders[Id] ~= nil then
							table.insert(Assets, {
								id = Id,
								meta = { order = Orders[Id], version = tonumber(Value.version) }
							})
						end
					end
				end
			end
		end
		local Data1 = {
			outfitType = "Makeup",
			name = Name,
			bodyColor3s = BodyColor3s,
			assets = Assets,
			scale = AvatarScales,
			playerAvatarType = AvatarType
		}
		task.spawn(function()
			-- upvalues: FIntAXLookOutfitCreationDelayMs (upval), FFlagAXAvatarEditorServiceTelemetryV2 (upval), ReportAvatarEditorServiceCounterFunction (upval), Constants1 (upval), AvatarEditorServiceCounterStatus (upval), CreateMakeupLookModule (upval), p1 (upval), Data1 (copy), Callback1 (upval), ReportAvatarEventCounterV1Function (upval), p3 (copy), SetCurrentToastMessageFunction (upval), Data (upval), FFlagAXDeprecateAvatarEditorServiceTelemetryV1 (upval), ReportAvatarEventCounterNoAnalyticsArgumentFunction (upval)
			task.wait(FIntAXLookOutfitCreationDelayMs / 1000)
			
			if FFlagAXAvatarEditorServiceTelemetryV2 then
				ReportAvatarEditorServiceCounterFunction(Constants1.AVATAR_EDITOR_SERVICE_EVENTS.CreateMakeupLook, AvatarEditorServiceCounterStatus.Request)
			end
			local MakeupLookModule, _ = CreateMakeupLookModule(p1, Data1)
			
			return MakeupLookModule:andThen(function(_)
				-- upvalues: FFlagAXAvatarEditorServiceTelemetryV2 (upval), ReportAvatarEditorServiceCounterFunction (upval), Constants1 (upval), AvatarEditorServiceCounterStatus (upval), Callback1 (upval), ReportAvatarEventCounterV1Function (upval)
				if FFlagAXAvatarEditorServiceTelemetryV2 then
					ReportAvatarEditorServiceCounterFunction(Constants1.AVATAR_EDITOR_SERVICE_EVENTS.CreateMakeupLook, AvatarEditorServiceCounterStatus.Success)
				end
				if Callback1 then
					Callback1()
				end
				ReportAvatarEventCounterV1Function(Constants1.AVATAR_EVENT_COUNTER_NAME.AXCreateMakeupLook)
			end):catch(function(Err)
				-- upvalues: p3 (upval), SetCurrentToastMessageFunction (upval), Data (upval), FFlagAXDeprecateAvatarEditorServiceTelemetryV1 (upval), ReportAvatarEventCounterNoAnalyticsArgumentFunction (upval), Constants1 (upval), FFlagAXAvatarEditorServiceTelemetryV2 (upval), ReportAvatarEditorServiceCounterFunction (upval), AvatarEditorServiceCounterStatus (upval)
				warn("Failed to create makeup look", Err)
				p3:dispatch(SetCurrentToastMessageFunction(Data))
				
				if not FFlagAXDeprecateAvatarEditorServiceTelemetryV1 then
					ReportAvatarEventCounterNoAnalyticsArgumentFunction(Constants1.AVATAR_EDITOR_SERVICE_ERRORS.CreateOutfit)
				end
				if FFlagAXAvatarEditorServiceTelemetryV2 then
					ReportAvatarEditorServiceCounterFunction(Constants1.AVATAR_EDITOR_SERVICE_EVENTS.CreateMakeupLook, AvatarEditorServiceCounterStatus.Error, if typeof(Err) == "table" and typeof(Err.HttpError) == "EnumItem" then Err.HttpError else nil)
				end
			end)
		end)
		
		return PromiseModule.resolve()
	end)
end