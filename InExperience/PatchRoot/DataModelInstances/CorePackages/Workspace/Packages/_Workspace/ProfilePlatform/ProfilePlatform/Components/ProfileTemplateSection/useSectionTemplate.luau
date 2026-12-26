-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local HttpService = game:GetService("HttpService")
local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local _ = require(Parent.SduiCoreSystem)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SharedFlagsModule = require(Parent.SharedFlags)
local UseProfileWrapperContextModule = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local _ = require(script.Parent.Types)
local UseComponentConfigFunction = SduiSharedUtilitiesModule.useComponentConfig
local FFlagSduiReleaseSearchResultsPageState = SharedFlagsModule.FFlagSduiReleaseSearchResultsPageState

return function(p1)
	-- upvalues: UseProfileWrapperContextModule (copy), HttpService (copy), ReactModule (copy), SduiSharedUtilitiesModule (copy), CryoModule (copy), FFlagSduiReleaseSearchResultsPageState (copy), UseComponentConfigFunction (copy)
	local Section = p1.section
	local RobloxComponentType = p1.robloxComponentType
	local InputData = p1.inputData
	local UseProfileWrapperContextModuleResult = UseProfileWrapperContextModule()
	local ProfileId = UseProfileWrapperContextModuleResult.profileId
	local ProfileTemplateSectionName: string = `ProfileTemplateSection-{Section}-{UseProfileWrapperContextModuleResult.profileSessionId or ProfileId}`
	local Json = if InputData then HttpService:JSONEncode(InputData) else nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Json (copy), SduiSharedUtilitiesModule (upval), ProfileTemplateSectionName (copy), RobloxComponentType (copy), Section (copy), CryoModule (upval), HttpService (upval), ProfileId (copy)
		if not Json then
			return nil
		end
		local TemplateApiRequestConfig = SduiSharedUtilitiesModule.createTemplateApiRequestConfig({
			surfaceKey = "UserProfile",
			configKey = ProfileTemplateSectionName,
			loadTimer = SduiSharedUtilitiesModule.SduiLoadTimer.createLoadTimer("UserProfile"),
			pageEntries = {
				{
					robloxComponentType = RobloxComponentType,
					identifier = Section,
					componentInputData = CryoModule.Dictionary.join(HttpService:JSONDecode(Json), { profile_user_id = ProfileId })
				}
			}
		})
		
		if TemplateApiRequestConfig then
			TemplateApiRequestConfig.concurrencyPolicy = SduiSharedUtilitiesModule.SduiRequestConcurrencyPolicy.LatestWins
		end
		return TemplateApiRequestConfig
	end, {
		ProfileTemplateSectionName,
		Section,
		RobloxComponentType,
		Json,
		ProfileId
	})
	local UseRefResult = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy), SduiSharedUtilitiesModule (upval), UseRefResult (copy)
		if UseMemoResult then
			SduiSharedUtilitiesModule.getSduiApiStore().fetchIfNeeded(UseMemoResult, UseRefResult.current)
			UseRefResult.current = true
		end
	end, { UseMemoResult })
	ReactModule.useEffect(function()
		-- upvalues: FFlagSduiReleaseSearchResultsPageState (upval), SduiSharedUtilitiesModule (upval), ProfileTemplateSectionName (copy)
		return function()
			-- upvalues: FFlagSduiReleaseSearchResultsPageState (upval), SduiSharedUtilitiesModule (upval), ProfileTemplateSectionName (upval)
			if FFlagSduiReleaseSearchResultsPageState then
				SduiSharedUtilitiesModule.getSduiApiStore().releaseConfigKey(ProfileTemplateSectionName)
			end
		end
	end, { ProfileTemplateSectionName })
	
	return UseComponentConfigFunction(ProfileTemplateSectionName), ProfileTemplateSectionName
end