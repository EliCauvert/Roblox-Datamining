-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.5ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ConstantsModule = require(ProfilePlatform.Common.Constants)
local ReactModule = require(Parent.React)
local UserListModule = require(Parent.UserList)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseNavigationPropsFunction = require(Parent.RobloxAppNavigation).useNavigationProps
local RobloxAppHooksModule = require(Parent.RobloxAppHooks)
local RoactUtilsModule = require(Parent.RoactUtils)
local InputUiModule = require(Parent.InputUi)
local NavigateDownFunction = require(Parent.NavigationRodux).Thunks.NavigateDown
local AppPage = require(Parent.RobloxAppEnums).AppPage
local EnumsModule = require(ProfilePlatform.Common.Enums)
local TextKeysModule = require(ProfilePlatform.Common.TextKeys)
local UserListViewAdaptor = UserListModule.Components.UserListViewAdaptor
local UseScreenSizeFunction = RobloxAppHooksModule.useScreenSize
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local GetSafeAreaSizeFunction = InputUiModule.getSafeAreaSize
local UseProfileCardWidthModule = require(ProfilePlatform.Hooks.useProfileCardWidth)
local UseProfileCardWidthFunction = require(Parent.ProfilePlatformCommon).Hooks.useProfileCardWidth
local UseProfileFormFactorModule = require(ProfilePlatform.Hooks.useProfileFormFactor)
local FFlagProfilePlatformNewProfileHeader = require(Parent.SharedFlags).FFlagProfilePlatformNewProfileHeader
local FFlagSwitchProfileWidthHookToSocialCommon = require(Parent.SharedFlags).FFlagSwitchProfileWidthHookToSocialCommon
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if FFlagSignalsNavP3Dispatch then require(Parent.RobloxAppNavigation).NavigationCommands else nil
local FFlagMutualConnectionsListPagination = require(Parent.SharedFlags).FFlagMutualConnectionsListPagination
local FFlagEnableSplitPane = require(Parent.SharedFlags).FFlagEnableSplitPane
local SplitPaneModule = if FFlagEnableSplitPane then require(Parent.SplitPane) else nil
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local DisplayModule = require(Parent.Display)
local FFlagSocialTabsPageDockedPanelSafeArea = require(Parent.SharedFlags).FFlagSocialTabsPageDockedPanelSafeArea

return function(_)
	-- upvalues: UseDispatchFunction (copy), UseNavigationPropsFunction (copy), UseScreenSizeFunction (copy), UseSelectorFunction (copy), GetSafeAreaSizeFunction (copy), FFlagProfilePlatformNewProfileHeader (copy), UseProfileFormFactorModule (copy), EnumsModule (copy), FFlagSwitchProfileWidthHookToSocialCommon (copy), UseProfileCardWidthFunction (copy), UseProfileCardWidthModule (copy), ConstantsModule (copy), FFlagEnableSplitPane (copy), SplitPaneModule (copy), UseSignalStateFunction (copy), FFlagSocialTabsPageDockedPanelSafeArea (copy), DisplayModule (copy), FFlagMutualConnectionsListPagination (copy), ReactModule (copy), UseLocalizationFunction (copy), TextKeysModule (copy), UserListViewAdaptor (copy), AppPage (copy), FFlagSignalsNavP3Dispatch (copy), NavigationCommands (copy), NavigateDownFunction (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseNavigationPropsResult = UseNavigationPropsFunction(function(_, p1)
		return { mutualFriendIds = p1.mutualFriendIds }
	end)
	local SafeAreaSize = GetSafeAreaSizeFunction(UseScreenSizeFunction(), (UseSelectorFunction(function(p1)
		return p1.GlobalGuiInset
	end)))
	local IsFormFactorMatch: boolean = if FFlagProfilePlatformNewProfileHeader then UseProfileFormFactorModule().formFactor == EnumsModule.ProfileFormFactor.Wide else false
	local UseProfileCardWidthResult = if FFlagProfilePlatformNewProfileHeader then if FFlagSwitchProfileWidthHookToSocialCommon then UseProfileCardWidthFunction() else UseProfileCardWidthModule(IsFormFactorMatch) else math.min(SafeAreaSize.X.Offset, ConstantsModule.MAXIMUM_CONTAINER_WIDTH)
	local UseProfileCardWidthResultRatio = UseProfileCardWidthResult / SafeAreaSize.X.Offset
	local HasProfileSplitPaneEligibility = false
	
	if FFlagEnableSplitPane then
		local UseSignalStateResult = UseSignalStateFunction(SplitPaneModule.SplitPaneStore.getStore().getSupportPaneModeIfActive)
		HasProfileSplitPaneEligibility = UseSignalStateResult ~= nil and SplitPaneModule.SplitPaneVariant.getProfileSplitPaneEligibility(UseSignalStateResult) ~= nil
	end
	local XScale = if FFlagEnableSplitPane and HasProfileSplitPaneEligibility then 1 else UseProfileCardWidthResultRatio
	local UseSignalStateResult = if FFlagSocialTabsPageDockedPanelSafeArea then UseSignalStateFunction(DisplayModule.GetDisplayStore().getDeviceSafePadding) else nil
	local WideModePeekViewLayout = {
		position = if FFlagSocialTabsPageDockedPanelSafeArea then UDim2.new(1, UseSignalStateResult.right, 0, -UseSignalStateResult.top) else UDim2.fromScale(1, 0),
		size = if FFlagSocialTabsPageDockedPanelSafeArea then UDim2.new(if HasProfileSplitPaneEligibility then 1 else 0, if HasProfileSplitPaneEligibility then UseSignalStateResult.right else UseProfileCardWidthResult, 1, UseSignalStateResult.top + UseSignalStateResult.bottom) else UDim2.fromScale(XScale, 1),
		anchorPoint = Vector2.new(1, 0)
	}
	local MutualFriendIds = UseNavigationPropsResult.mutualFriendIds
	local MutualFriendIds1 = if FFlagMutualConnectionsListPagination then MutualFriendIds else nil
	local v1: boolean? = nil
	local UseResult = nil
	
	if FFlagMutualConnectionsListPagination then
		local UseStateResult, UseStateResult2 = ReactModule.useState(25)
		ReactModule.useEffect(function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(25)
		end, { MutualFriendIds })
		UseResult = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2 (copy), MutualFriendIds (copy)
			UseStateResult2(function(A: number): number
				-- upvalues: MutualFriendIds (upval)
				return (math.min(A + 25, #MutualFriendIds))
			end)
		end, { MutualFriendIds })
		MutualFriendIds1 = ReactModule.useMemo(function()
			-- upvalues: UseStateResult (copy), MutualFriendIds (copy)
			if UseStateResult >= #MutualFriendIds then
				return MutualFriendIds
			end
			local List = {}
			
			for i = 1, UseStateResult do
				table.insert(List, MutualFriendIds[i])
			end
			return List
		end, { MutualFriendIds, UseStateResult })
		v1 = UseStateResult < #MutualFriendIds
	end
	local UseLocalizationResult = UseLocalizationFunction({
		mutualConnections = {
			TextKeysModule.MutualConnectionsTitle,
			numConnections = #MutualFriendIds
		},
		mutualConnection = TextKeysModule.MutualConnectionTitle
	})
	
	if #MutualFriendIds == 0 then
		return nil
	else
		return ReactModule.createElement(UserListViewAdaptor, {
			users = if FFlagMutualConnectionsListPagination then MutualFriendIds1 else MutualFriendIds,
			title = if #MutualFriendIds == 1 then UseLocalizationResult.mutualConnection else UseLocalizationResult.mutualConnections,
			wideModePeekViewLayout = WideModePeekViewLayout,
			onUserSelected = function(Detail)
				-- upvalues: AppPage (upval), EnumsModule (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), UseDispatchResult (copy), NavigateDownFunction (upval)
				local Data = {
					name = AppPage.ProfilePlatform,
					detail = Detail,
					extraProps = {
						profileType = EnumsModule.ProfileTypes.User,
						source = EnumsModule.Sources.MutualConnectionsList
					}
				}
				
				if FFlagSignalsNavP3Dispatch then
					NavigationCommands.down(NavigationCommands.fromLegacyPage(Data))
				else
					UseDispatchResult(NavigateDownFunction(Data))
				end
			end,
			hasMore = if FFlagMutualConnectionsListPagination then v1 else nil,
			onLoadMore = if FFlagMutualConnectionsListPagination then UseResult else nil
		})
	end
end