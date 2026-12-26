-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local MomentsCommonModule = require(Parent.MomentsCommon)
local ReactModule = require(Parent.React)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UseTokensFunction = FoundationModule.Hooks.useTokens
local _ = require(script.Parent.FeedTypes)
local FeedMessageViewModule = require(script.Parent.FeedMessageView)
local FFlagMomentsContextualMenuFocusNavigationModule = require(Moments.Flags.FFlagMomentsContextualMenuFocusNavigation)
local FFlagMomentsFeedErrorStateRedesignModule = require(Moments.Flags.FFlagMomentsFeedErrorStateRedesign)
local FFlagMomentsParentTimeLimit = MomentsCommonModule.Flags.FFlagMomentsParentTimeLimit
local FocusRoot = FocusNavigationUtilsModule.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local Button = FoundationModule.Button
local Text = FoundationModule.Text
local View = FoundationModule.View
local IconName = FoundationModule.Enums.IconName
local Config = {
	somethingWentWrong = "CommonUI.Messages.Response.SomethingWentWrong",
	retryLabel = "Feature.Moments.Action.Retry"
}
local Config1 = {
	failedTitle = "Feature.Moments.Label.FeedFailedToLoad",
	failedMessage = "Feature.Moments.Label.Error"
}
local Config2 = { retryLabel = "Feature.Moments.Action.Retry" }

local function CenteredOverlay(p1)
	-- upvalues: ReactModule (copy), FocusRoot (copy), FocusNavigableSurfaceIdentifierEnum (copy), FFlagMomentsContextualMenuFocusNavigationModule (copy), View (copy)
	return ReactModule.createElement(FocusRoot, {
		isAutoFocusRoot = true,
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
		isFocusable = if FFlagMomentsContextualMenuFocusNavigationModule then p1.isFocusable else nil,
		frameProps = if p1.zIndex == nil then nil else { ZIndex = p1.zIndex }
	}, {
		Content = ReactModule.createElement(View, {
			tag = "col align-x-center align-y-center gap-medium size-full padding-xlarge bg-surface-0"
		}, p1.children)
	})
end

local function FeedErrorMessage(p1)
	-- upvalues: UseTokensFunction (copy), UseLocalizationFunction (copy), Config (copy), ReactModule (copy), LocalizationModule (copy), FeedMessageViewModule (copy), IconName (copy)
	local UseTokensResult = UseTokensFunction()
	local UseLocalizationResult = UseLocalizationFunction(Config)
	local UseContextResult = ReactModule.useContext(LocalizationModule.LocalizationRoactContext)
	local Title = "Moments couldn't load"
	
	if UseContextResult ~= nil then
		local Success, Result = pcall(function()
			-- upvalues: UseContextResult (copy)
			return UseContextResult:Format("Feature.Moments.Label.FeedCouldNotLoad")
		end)
		
		if Success and typeof(Result) == "string" and Result ~= "" and Result ~= "Feature.Moments.Label.FeedCouldNotLoad" then
			Title = Result
		end
	end
	return ReactModule.createElement(FeedMessageViewModule, {
		tilted = false,
		testId = "--moments-feed-error",
		iconName = IconName.TriangleExclamation,
		iconSize = UseTokensResult.Size.Size_1600,
		title = Title,
		description = UseLocalizationResult.somethingWentWrong,
		primaryAction = {
			testId = "--moments-feed-error--retry",
			text = UseLocalizationResult.retryLabel,
			onActivated = p1.onRetry
		}
	})
end

local function LegacyFailedMessage()
	-- upvalues: UseLocalizationFunction (copy), Config1 (copy), ReactModule (copy), Text (copy)
	local UseLocalizationResult = UseLocalizationFunction(Config1)
	
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		Title = ReactModule.createElement(Text, {
			LayoutOrder = 1,
			tag = "size-full-0 auto-y text-heading-medium text-wrap text-align-x-center content-emphasis",
			Text = UseLocalizationResult.failedTitle
		}),
		Description = ReactModule.createElement(Text, {
			LayoutOrder = 2,
			tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-default",
			Text = UseLocalizationResult.failedMessage
		})
	})
end

local function LoadMoreRetryOverlay(p1)
	-- upvalues: UseLocalizationFunction (copy), Config2 (copy), ReactModule (copy), View (copy), Button (copy), FoundationModule (copy)
	return ReactModule.createElement(View, {
		tag = "col align-x-center align-y-bottom size-full padding-large",
		ZIndex = p1.zIndex
	}, {
		RetryButton = ReactModule.createElement(Button, {
			onActivated = p1.onRetry,
			size = FoundationModule.Enums.InputSize.Small,
			text = UseLocalizationFunction(Config2).retryLabel,
			variant = FoundationModule.Enums.ButtonVariant.Standard
		})
	})
end

return function(p1)
	-- upvalues: FFlagMomentsFeedErrorStateRedesignModule (copy), ReactModule (copy), CenteredOverlay (copy), FeedErrorMessage (copy), LegacyFailedMessage (copy), Text (copy), FFlagMomentsParentTimeLimit (copy), View (copy), LoadMoreRetryOverlay (copy)
	local Status = p1.status
	
	if FFlagMomentsFeedErrorStateRedesignModule and Status == "Failed" then
		return ReactModule.createElement(CenteredOverlay, { zIndex = p1.zIndex, isFocusable = p1.active }, {
			Message = ReactModule.createElement(FeedErrorMessage, { onRetry = p1.onRetry })
		})
	elseif Status == "Failed" then
		return ReactModule.createElement(CenteredOverlay, { zIndex = p1.zIndex, isFocusable = p1.active }, { Message = ReactModule.createElement(LegacyFailedMessage) })
	elseif Status == "Empty" and p1.emptyState ~= nil then
		return ReactModule.createElement(CenteredOverlay, { zIndex = p1.zIndex, isFocusable = p1.active }, { EmptyState = p1.emptyState })
	elseif Status == "Empty" then
		return ReactModule.createElement(CenteredOverlay, { zIndex = p1.zIndex, isFocusable = p1.active }, {
			Message = ReactModule.createElement(Text, {
				LayoutOrder = 1,
				tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-center content-emphasis",
				Text = "No moments yet"
			}),
			Cta = p1.emptyContent
		})
	elseif FFlagMomentsParentTimeLimit and Status == "LimitReached" then
		return ReactModule.createElement(View, {
			tag = "col align-x-center align-y-center gap-medium size-full padding-xlarge bg-surface-0",
			ZIndex = p1.zIndex
		}, {
			TimeLimit = ReactModule.createElement(require(script.Parent.Items.TimeLimit.MomentsTimeLimitContainer))
		})
	elseif p1.loadMoreFailed then
		return ReactModule.createElement(LoadMoreRetryOverlay, { onRetry = p1.onRetry, zIndex = p1.zIndex })
	else
		return nil
	end
end