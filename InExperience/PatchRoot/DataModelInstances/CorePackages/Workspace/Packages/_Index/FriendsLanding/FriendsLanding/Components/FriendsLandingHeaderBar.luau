-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Parent = FriendsLanding.Parent
local DependenciesModule = require(FriendsLanding.dependencies)
local Roact = DependenciesModule.Roact
local WithLocalizationFunction = DependenciesModule.withLocalization
local Actions = DependenciesModule.RoactNavigation.Actions
local FriendsLandingContextModule = require(FriendsLanding.FriendsLandingContext)
local FriendsLandingHeaderBarPresentationalModule = require(script.FriendsLandingHeaderBarPresentational)
local AppHeaderBar = DependenciesModule.AppHeaderBar
local GetActiveChildNavigationOptionsSafelyModule = require(FriendsLanding.Navigator.getActiveChildNavigationOptionsSafely)
local IsTenFootInterfaceFunction = require(Parent.AppCommonLib).isTenFootInterface
local FriendsLandingHeaderBar = Roact.PureComponent:extend("FriendsLandingHeaderBar")

function FriendsLandingHeaderBar.init(p1)
	-- upvalues: AppHeaderBar (copy), IsTenFootInterfaceFunction (copy), Actions (copy)
	function p1.renderLeft(Navigation, _, _)
		-- upvalues: AppHeaderBar (upval), IsTenFootInterfaceFunction (upval), Actions (upval)
		local MakeBackButtonFunction = AppHeaderBar.makeBackButton
		
		if IsTenFootInterfaceFunction() then
			return nil
		else
			return MakeBackButtonFunction(function()
				-- upvalues: Navigation (copy), Actions (upval)
				Navigation.dispatch(Actions.back())
			end)
		end
	end
end

function FriendsLandingHeaderBar.render(p1)
	-- upvalues: FriendsLandingContextModule (copy), GetActiveChildNavigationOptionsSafelyModule (copy), WithLocalizationFunction (copy), Roact (copy), FriendsLandingHeaderBarPresentationalModule (copy)
	return FriendsLandingContextModule.with(function(p2)
		-- upvalues: p1 (copy), GetActiveChildNavigationOptionsSafelyModule (upval), WithLocalizationFunction (upval), Roact (upval), FriendsLandingHeaderBarPresentationalModule (upval)
		local Navigation = p1.props.navigation
		local ActiveChildNavigationOptionsSafelyModule = GetActiveChildNavigationOptionsSafelyModule(Navigation)
		
		return WithLocalizationFunction({
			titleText = ActiveChildNavigationOptionsSafelyModule.headerText.raw
		})(function(p3)
			-- upvalues: p2 (copy), Roact (upval), FriendsLandingHeaderBarPresentationalModule (upval), ActiveChildNavigationOptionsSafelyModule (copy), p1 (upval), Navigation (copy)
			local TitleText = p3.titleText
			
			if p2.addFriendsPageSearchbarEnabled then
				return Roact.createElement(FriendsLandingHeaderBarPresentationalModule, {
					title = TitleText,
					renderLeft = ActiveChildNavigationOptionsSafelyModule.renderLeft or p1.renderLeft(Navigation),
					renderCenter = ActiveChildNavigationOptionsSafelyModule.renderCenter,
					renderRight = ActiveChildNavigationOptionsSafelyModule.renderRight,
					isSecondary = ActiveChildNavigationOptionsSafelyModule.useSecondaryHeader
				})
			else
				return Roact.createElement(FriendsLandingHeaderBarPresentationalModule, {
					title = TitleText,
					renderLeft = ActiveChildNavigationOptionsSafelyModule.renderLeft or p1.renderLeft(Navigation),
					renderCenter = ActiveChildNavigationOptionsSafelyModule.renderCenter,
					renderRight = ActiveChildNavigationOptionsSafelyModule.renderRight
				})
			end
		end)
	end)
end

return FriendsLandingHeaderBar