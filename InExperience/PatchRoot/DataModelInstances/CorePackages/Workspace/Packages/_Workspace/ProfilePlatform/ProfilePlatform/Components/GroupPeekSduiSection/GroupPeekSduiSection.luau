-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local PromiseModule = require(Parent.Promise)
local ReactModule = require(Parent.React)
local RoactNavigationModule = require(Parent.RoactNavigation)
local HorizontalPageMargin = require(Parent.UIBlox).App.Container.HorizontalPageMargin
local ResponsiveModule = require(Parent.Responsive)
local UsePreferredInputFunction = ResponsiveModule.usePreferredInput
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SduiFeatureEntryPoint = SduiSharedUtilitiesModule.SduiFeatureEntryPoint
local UseComponentConfigFunction = SduiSharedUtilitiesModule.useComponentConfig
local UsePublishContainerWidthFunction = SduiSharedUtilitiesModule.usePublishContainerWidth
local EnumsModule = require(ProfilePlatform.Common.Enums)
local UseProfileWrapperContextModule = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local FFlagGroupPeekEngagementTelemetry = require(Parent.SharedFlags).FFlagGroupPeekEngagementTelemetry
local FFlagGroupSduiPublishContainerWidth = require(Parent.SharedFlags).FFlagGroupSduiPublishContainerWidth
local GroupPeekSduiModule = nil

local function getGroupPeekSdui() --[[ Line: 27 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: GroupPeekSduiModule (ref), Parent (copy)
	if GroupPeekSduiModule == nil then
		GroupPeekSduiModule = require(Parent.GroupPeekSdui)
	end
	return GroupPeekSduiModule
end

local function getIdentifier(p1, Section) --[[ Line: 65 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: EnumsModule (copy)
	return if Section == EnumsModule.Components.Announcements then p1.Identifiers.Announcement else p1.Identifiers.ForumsDiscovery
end

local function ContainerWidthFrame(p1)
	-- upvalues: UsePublishContainerWidthFunction (copy), ReactModule (copy)
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = 1,
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		ref = UsePublishContainerWidthFunction(p1.configKey)
	}, p1.children)
end

local function SectionEntry(p1)
	-- upvalues: GroupPeekSduiModule (ref), Parent (copy), EnumsModule (copy), UseComponentConfigFunction (copy), FFlagGroupPeekEngagementTelemetry (copy), ReactModule (copy), SduiFeatureEntryPoint (copy), HorizontalPageMargin (copy), FFlagGroupSduiPublishContainerWidth (copy), ContainerWidthFrame (copy), getGroupPeekSdui (copy), getIdentifier (copy)
	local GroupPeekSdui = getGroupPeekSdui()
	local ConfigKey = GroupPeekSdui.getConfigKey(p1.groupId)
	local Identifier = getIdentifier(GroupPeekSdui, p1.section)
	local UseComponentConfigResult = UseComponentConfigFunction(ConfigKey, Identifier)
	local UseMemoResult = if FFlagGroupPeekEngagementTelemetry then ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		return {
			locationTab = "peek",
			pageRoute = "/peek",
			channel = "communityPeekView",
			sessionId = p1.sessionId,
			groupId = tonumber(p1.groupId),
			collectionPosition = p1.layoutOrder
		}
	end, { p1.sessionId, p1.groupId, p1.layoutOrder }) else nil
	
	if UseComponentConfigResult == nil then
		return nil
	else
		local Element = ReactModule.createElement(SduiFeatureEntryPoint, {
			shouldDisplayLoading = false,
			shouldDisplayError = false,
			LayoutOrder = 1,
			appPage = GroupPeekSdui.AppPage,
			configKey = ConfigKey,
			identifier = Identifier,
			additionalAnalyticsData = UseMemoResult
		})
		
		return ReactModule.createElement(HorizontalPageMargin, {
			backgroundTransparency = 1,
			useAutomaticSizing = true,
			size = UDim2.new(1, 0, 0, 0),
			layoutOrder = p1.layoutOrder
		}, {
			Sdui = if FFlagGroupSduiPublishContainerWidth then ReactModule.createElement(ContainerWidthFrame, { configKey = ConfigKey }, { Sdui = Element }) else Element
		})
	end
end

return ReactModule.memo(function(p1)
	-- upvalues: UseProfileWrapperContextModule (copy), UsePreferredInputFunction (copy), ResponsiveModule (copy), ReactModule (copy), PromiseModule (copy), GroupPeekSduiModule (ref), Parent (copy), RoactNavigationModule (copy), SectionEntry (copy), getGroupPeekSdui (copy)
	local UseProfileWrapperContextModuleResult = UseProfileWrapperContextModule()
	local ProfileId = UseProfileWrapperContextModuleResult.profileId
	local IsNotProfileIdMatch: boolean = not (UsePreferredInputFunction() == ResponsiveModule.Input.Directional) and (ProfileId ~= nil and ProfileId ~= "")
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: PromiseModule (upval), GroupPeekSduiModule (upval), Parent (upval), ProfileId (copy), getGroupPeekSdui (upval)
		PromiseModule.try(function()
			-- upvalues: GroupPeekSduiModule (upval), Parent (upval), ProfileId (upval), p2 (copy), getGroupPeekSdui (upval)
			return getGroupPeekSdui().fetchGroupPeekPage(ProfileId, p2)
		end):catch(function() end)
	end, { ProfileId })
	ReactModule.useEffect(function()
		-- upvalues: IsNotProfileIdMatch (copy), GroupPeekSduiModule (upval), Parent (upval), UseResult (copy), getGroupPeekSdui (upval)
		if not IsNotProfileIdMatch then return end
		getGroupPeekSdui().registerGroupAnnouncementActions()
		UseResult(false)
	end, { IsNotProfileIdMatch, UseResult })
	
	if IsNotProfileIdMatch then
		return ReactModule.createElement(ReactModule.Fragment, nil, {
			NavEvents = ReactModule.createElement(RoactNavigationModule.NavigationEvents, {
				onDidFocus = function()
					-- upvalues: UseResult (copy)
					UseResult(true)
				end
			}),
			Section = ReactModule.createElement(SectionEntry, {
				groupId = ProfileId,
				layoutOrder = p1.layoutOrder,
				section = p1.section,
				sessionId = UseProfileWrapperContextModuleResult.profileSessionId
			})
		})
	else
		return nil
	end
end)