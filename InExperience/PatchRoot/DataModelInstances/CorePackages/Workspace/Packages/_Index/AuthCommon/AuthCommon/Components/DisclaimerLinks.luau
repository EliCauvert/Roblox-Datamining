-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.5ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local RoactModule = require(Parent.Roact)
local _ = require(Parent.React)
local RoactRoduxModule = require(Parent.RoactRodux)
local UIBloxModule = require(Parent.UIBlox)
local FoundationModule = require(Parent.Foundation)
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace
local LinkButton = UIBloxModule.App.Button.LinkButton
local ContextualMenu = UIBloxModule.App.Menu.ContextualMenu
local MenuDirection = UIBloxModule.App.Menu.MenuDirection
local ImageSetLabel = UIBloxModule.Core.ImageSet.ImageSetLabel
local AppLinking = require(Parent.RoactServiceTags).AppLinking
local RoactServices = require(Parent.RoactServices).RoactServices
local RoactAppPolicy = require(Parent.UniversalAppPolicy).RoactAppPolicy
local CryoModule = require(Parent.Cryo)
local StyleModule = require(Parent.Style)
local GetTextSizeFunction = StyleModule.GetTextSize
local UseDesignTokens = StyleModule.useDesignTokens
local UiMode = require(Parent.RobloxAppEnums).UiMode
local UseUiModeInfo = require(Parent.RobloxAppHooks).useUiModeInfo
local FFlagFoundationStylingOnSignUp = require(Parent.SharedFlags).FFlagFoundationStylingOnSignUp
local DisclaimerLinksVariantModule = require(AuthCommon.Enums.DisclaimerLinksVariant)
local FitChildrenModule = require(AuthCommon.Components.FitChildren)
local NavigateDownFunction = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local FFlagLuaAppAddTestIdsForArrow = require(Parent.SharedFlags).FFlagLuaAppAddTestIdsForArrow
local NavigationCommands = if FFlagSignalsNavP3Dispatch then require(Parent.RobloxAppNavigation).NavigationCommands else nil
local AppPage = require(Parent.RobloxAppEnums).AppPage
local TransitionAnimationModule = require(AuthCommon.Enums.TransitionAnimation)
local WithLocalizationFunction = require(Parent.Localization).withLocalization
local WithStyleFunction = UIBloxModule.Style.withStyle
local OpenExternalBrowserModule = require(AuthCommon.Thunks.OpenExternalBrowser)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local AuthAnalyticsModule = require(Parent.AuthAnalytics)
local AuthFormInteractionFunction = AuthAnalyticsModule.Events.authFormInteraction
local EventStreamConstants = AuthAnalyticsModule.EventStreamConstants
local DisclaimerLinkButtonsModule = require(script.Parent.DisclaimerLinkButtons)
local RegisterAuditContentModule = require(AuthCommon.Components.RegisterAuditContent)
local RegisterAdditionalAuditContentModule = require(AuthCommon.Components.RegisterAdditionalAuditContent)
local GetFFlagEnableAuditForSinglePageSignUpFunction = require(Parent.SharedFlags).GetFFlagEnableAuditForSinglePageSignUp
local Map = {
	[DisclaimerLinksVariantModule.Default] = "TextDefault",
	[DisclaimerLinksVariantModule.Link] = nil
}
local StateLayer = {
	affordance = FoundationModule.Enums.StateLayerAffordance.None
}

local function createFoundationLink(Text, OnActivated, LayoutOrder, UnderlineLinks, UnderlinedLinkTextTag, TestId)
	-- upvalues: RoactModule (copy), FoundationModule (copy), StateLayer (copy)
	if UnderlineLinks then
		return RoactModule.createElement(FoundationModule.View, {
			tag = "auto-xy padding-small",
			onActivated = OnActivated,
			stateLayer = StateLayer,
			LayoutOrder = LayoutOrder,
			testId = TestId
		}, {
			Label = RoactModule.createElement(FoundationModule.Text, {
				RichText = true,
				Text = `<u>{Text}</u>`,
				tag = `auto-xy content-emphasis {UnderlinedLinkTextTag or "text-caption-small"}`
			})
		})
	else
		return RoactModule.createElement(FoundationModule.Button, {
			text = Text,
			variant = FoundationModule.Enums.ButtonVariant.Utility,
			size = FoundationModule.Enums.ButtonSize.Small,
			onActivated = OnActivated,
			LayoutOrder = LayoutOrder,
			testId = TestId
		})
	end
end

local DisclaimerLinks = RoactModule.PureComponent:extend("DisclaimerLinks")

function DisclaimerLinks.init(p1)
	-- upvalues: OpenExternalBrowserModule (copy), AppPage (copy), TransitionAnimationModule (copy), UrlBuilder (copy), AuthFormInteractionFunction (copy), EventStreamConstants (copy)
	function p1.openDisclaimerLink(Detail)
		-- upvalues: p1 (copy), OpenExternalBrowserModule (upval), AppPage (upval), TransitionAnimationModule (upval)
		local Props = p1.props
		
		if Props.useExternalBrowserForDisclaimerLinks then
			OpenExternalBrowserModule(Props.linking, Detail)
		else
			Props.navigateDown({
				name = AppPage.GenericWebPage,
				detail = Detail,
				extraProps = {
					title = "",
					transitionAnimation = TransitionAnimationModule.SlideInFromRight
				}
			})
		end
	end
	
	function p1.openTermsLink()
		-- upvalues: UrlBuilder (upval), p1 (copy), AuthFormInteractionFunction (upval), EventStreamConstants (upval)
		local TermsResult = UrlBuilder.static.about.terms()
		local Props = p1.props
		
		if Props.ctx then
			AuthFormInteractionFunction(Props.ctx, EventStreamConstants.Field.TermsOfService, Props.state)
		end
		p1.openDisclaimerLink(TermsResult)
	end
	
	function p1.openPrivacyLink()
		-- upvalues: UrlBuilder (upval), p1 (copy), AuthFormInteractionFunction (upval), EventStreamConstants (upval)
		local PrivacyResult = UrlBuilder.static.about.privacy()
		local Props = p1.props
		
		if Props.ctx then
			AuthFormInteractionFunction(Props.ctx, EventStreamConstants.Field.PrivacyPolicy, Props.state)
		end
		p1.openDisclaimerLink(PrivacyResult)
	end
end

function DisclaimerLinks.render(p1)
	-- upvalues: WithLocalizationFunction (copy), WithStyleFunction (copy), UiMode (copy), FFlagFoundationStylingOnSignUp (copy), Map (copy), GetTextSizeFunction (copy), FitChildrenModule (copy), RoactModule (copy), ImageSetLabel (copy), GetFFlagEnableAuditForSinglePageSignUpFunction (copy), RegisterAuditContentModule (copy), RegisterAdditionalAuditContentModule (copy), UrlBuilder (copy), ContextualMenu (copy), MenuDirection (copy), LinkButton (copy), NormalizeFontFaceFunction (copy), DisclaimerLinksVariantModule (copy), CryoModule (copy), createFoundationLink (copy), FFlagLuaAppAddTestIdsForArrow (copy), DisclaimerLinkButtonsModule (copy)
	local Props = p1.props
	local IsDualLayout = Props.isDualLayout
	local LoginView = Props.tokens.LuaApps.LoginView
	local BoxPadding = if LoginView then LoginView.boxPadding else 4
	
	return WithLocalizationFunction({
		termsOfUseText = "CommonUI.Features.Label.Terms",
		termsOfUseTextLong = "CommonUI.Features.Label.TermsOfUse",
		privacyPolicyText = "CommonUI.Features.Label.Privacy",
		privacyPolicyTextLong = "CommonUI.Features.Label.PrivacyPolicy"
	})(function(p2)
		-- upvalues: WithStyleFunction (upval), Props (copy), UiMode (upval), FFlagFoundationStylingOnSignUp (upval), Map (upval), IsDualLayout (copy), GetTextSizeFunction (upval), BoxPadding (copy), FitChildrenModule (upval), RoactModule (upval), ImageSetLabel (upval), LoginView (copy), GetFFlagEnableAuditForSinglePageSignUpFunction (upval), RegisterAuditContentModule (upval), RegisterAdditionalAuditContentModule (upval), UrlBuilder (upval), ContextualMenu (upval), p1 (copy), MenuDirection (upval), LinkButton (upval), NormalizeFontFaceFunction (upval), DisclaimerLinksVariantModule (upval), CryoModule (upval), createFoundationLink (upval), FFlagLuaAppAddTestIdsForArrow (upval), DisclaimerLinkButtonsModule (upval)
		return WithStyleFunction(function(p3)
			-- upvalues: Props (upval), UiMode (upval), FFlagFoundationStylingOnSignUp (upval), Map (upval), IsDualLayout (upval), p2 (copy), GetTextSizeFunction (upval), BoxPadding (upval), FitChildrenModule (upval), RoactModule (upval), ImageSetLabel (upval), LoginView (upval), GetFFlagEnableAuditForSinglePageSignUpFunction (upval), RegisterAuditContentModule (upval), RegisterAdditionalAuditContentModule (upval), UrlBuilder (upval), ContextualMenu (upval), p1 (upval), MenuDirection (upval), LinkButton (upval), NormalizeFontFaceFunction (upval), DisclaimerLinksVariantModule (upval), CryoModule (upval), createFoundationLink (upval), FFlagLuaAppAddTestIdsForArrow (upval), DisclaimerLinkButtonsModule (upval)
			local IsUiModeMatch = Props.uiModeInfo.uiMode == UiMode.TenFoot
			local LayoutOrder = Props.LayoutOrder
			local Entry = if FFlagFoundationStylingOnSignUp then Map[Props.variant] else nil
			local BaseSize = p3.Font.BaseSize
			local CommonUIFeaturesLabelTermsOfUse: string = if IsDualLayout then "CommonUI.Features.Label.TermsOfUse" else "CommonUI.Features.Label.Terms"
			local CommonUIFeaturesLabelPrivacyPolicy: string = if IsDualLayout then "CommonUI.Features.Label.PrivacyPolicy" else "CommonUI.Features.Label.Privacy"
			local TermsOfUseTextLong = if IsDualLayout then p2.termsOfUseTextLong else p2.termsOfUseText
			local PrivacyPolicyTextLong = if IsDualLayout then p2.privacyPolicyTextLong else "<b>" .. p2.privacyPolicyText .. "</b>"
			local XRatio = GetTextSizeFunction(" ", BaseSize, p3.Tokens.Typography.TitleLarge.Font, Vector2.new(10000, 10000)).X / 2
			local X = GetTextSizeFunction("-", BaseSize, p3.Tokens.Typography.TitleLarge.Font, Vector2.new(10000, 10000)).X
			local Y: number = GetTextSizeFunction(p2.privacyPolicyText, BaseSize, p3.Tokens.Typography.TitleLarge.Font, Vector2.new(10000, 10000)).Y
			local ScaledY = if IsDualLayout then 2 * (Y + 2 * BoxPadding) else Y + BoxPadding
			local Frame = if IsDualLayout then "Frame" else FitChildrenModule.FitFrame
			
			local function RenderRightSideGadget()
				-- upvalues: RoactModule (upval), ImageSetLabel (upval), LoginView (upval), p3 (copy)
				return {
					Image = RoactModule.createElement(ImageSetLabel, {
						BackgroundTransparency = 1,
						LayoutOrder = 1,
						ImageTransparency = 0,
						Size = UDim2.new(0, LoginView.disclaimerIconSize, 0, LoginView.disclaimerIconSize),
						Position = UDim2.fromOffset(0, 0),
						ScaleType = Enum.ScaleType.Fit,
						Image = LoginView.linkIcon,
						ImageColor3 = p3.Theme.UIEmphasis.Color
					})
				}
			end
			
			local function v64()
				-- upvalues: Props (upval), GetFFlagEnableAuditForSinglePageSignUpFunction (upval), RegisterAuditContentModule (upval), TermsOfUseTextLong (copy), RoactModule (upval), CommonUIFeaturesLabelTermsOfUse (copy), PrivacyPolicyTextLong (copy), CommonUIFeaturesLabelPrivacyPolicy (copy), IsDualLayout (upval), p2 (upval), RegisterAdditionalAuditContentModule (upval), UrlBuilder (upval)
				return if Props.enableAuditContentCapture and GetFFlagEnableAuditForSinglePageSignUpFunction() then {
					TermsAuditContent = RegisterAuditContentModule and (TermsOfUseTextLong and RoactModule.createElement(RegisterAuditContentModule, {
						translationKey = CommonUIFeaturesLabelTermsOfUse,
						translatedSourceString = TermsOfUseTextLong
					})),
					PrivacyAuditContent = RegisterAuditContentModule and (PrivacyPolicyTextLong and RoactModule.createElement(RegisterAuditContentModule, {
						translationKey = CommonUIFeaturesLabelPrivacyPolicy,
						translatedSourceString = if IsDualLayout then p2.privacyPolicyTextLong else p2.privacyPolicyText
					})),
					TermsLinkAuditContent = RegisterAdditionalAuditContentModule and RoactModule.createElement(RegisterAdditionalAuditContentModule, {
						contentKey = "termsLink",
						value = UrlBuilder.static.about.terms()
					}),
					PrivacyLinkAuditContent = RegisterAdditionalAuditContentModule and RoactModule.createElement(RegisterAdditionalAuditContentModule, {
						contentKey = "privacyLink",
						value = UrlBuilder.static.about.privacy()
					})
				} else {}
			end
			
			local function v65()
				-- upvalues: RoactModule (upval), XRatio (copy), IsDualLayout (upval), ContextualMenu (upval), TermsOfUseTextLong (copy), p3 (copy), p1 (upval), LoginView (upval), RenderRightSideGadget (copy), PrivacyPolicyTextLong (copy), MenuDirection (upval), LinkButton (upval), Entry (copy), X (copy), NormalizeFontFaceFunction (upval), BaseSize (copy)
				return {
					UIListLayout = RoactModule.createElement("UIListLayout", {
						Padding = UDim.new(0, XRatio),
						SortOrder = Enum.SortOrder.LayoutOrder,
						FillDirection = if IsDualLayout then Enum.FillDirection.Vertical else Enum.FillDirection.Horizontal,
						HorizontalAlignment = if IsDualLayout then Enum.HorizontalAlignment.Left else Enum.HorizontalAlignment.Center,
						VerticalAlignment = Enum.VerticalAlignment.Center
					}),
					ContextualMenu = if IsDualLayout then RoactModule.createElement(ContextualMenu, {
						open = true,
						stayOnActivated = true,
						isElementBackgroundVisible = false,
						isElementDividerVisible = false,
						closeBackgroundVisible = false,
						topElementRounded = false,
						bottomElementRounded = false,
						buttonProps = {
							{
								text = TermsOfUseTextLong,
								fontStyle = p3.Font.Header1,
								onActivated = p1.openTermsLink,
								rightSideGadgetSize = Vector2.new(LoginView.disclaimerIconSize + LoginView.disclaimerPadding, LoginView.disclaimerIconSize),
								renderRightSideGadget = RenderRightSideGadget
							},
							{
								text = PrivacyPolicyTextLong,
								fontStyle = p3.Font.Header1,
								onActivated = p1.openPrivacyLink,
								rightSideGadgetSize = Vector2.new(LoginView.disclaimerIconSize + LoginView.disclaimerPadding, LoginView.disclaimerIconSize),
								renderRightSideGadget = RenderRightSideGadget
							}
						},
						horizontalAlignment = Enum.HorizontalAlignment.Center,
						menuDirection = MenuDirection.Down,
						contextMenuWidthOverride = UDim.new(1, 0),
						elementHeight = LoginView.disclaimerElementHeight,
						openPositionX = UDim.new(0, 0),
						openPositionY = UDim.new(0, 0),
						screenSize = Vector2.new(0, 0)
					}) else nil,
					TermsOfUse = if IsDualLayout then nil else RoactModule.createElement(LinkButton, {
						fontStyle = "Header2",
						layoutOrder = 1,
						underlineAlwaysEnabled = true,
						text = TermsOfUseTextLong,
						size = if IsDualLayout then UDim2.new(1, 0, 0.5, 0) else UDim2.new(0, 0, 1, 0),
						onActivated = p1.openTermsLink,
						colorStyleDefault = Entry,
						colorStyleHover = Entry
					}),
					Hyphen = if IsDualLayout then nil else RoactModule.createElement("TextLabel", {
						BackgroundTransparency = 1,
						Text = " ",
						LayoutOrder = 2,
						Size = UDim2.new(0, X, 1, 0),
						FontFace = NormalizeFontFaceFunction(p3.Tokens.Typography.TitleLarge.Font),
						TextColor3 = p3.Theme.TextEmphasis.Color,
						TextTransparency = p3.Theme.TextEmphasis.Transparency,
						TextSize = BaseSize
					}),
					PrivacyPolicy = if IsDualLayout then nil else RoactModule.createElement(LinkButton, {
						fontStyle = "Header2",
						layoutOrder = 3,
						underlineAlwaysEnabled = true,
						text = PrivacyPolicyTextLong,
						size = if IsDualLayout then UDim2.new(1, 0, 0.5, 0) else UDim2.new(0, 0, 1, 0),
						onActivated = p1.openPrivacyLink,
						colorStyleDefault = Entry,
						colorStyleHover = Entry
					})
				}
			end
			
			if Props.variant == DisclaimerLinksVariantModule.Foundation and not IsDualLayout and not IsUiModeMatch then
				return RoactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.new(0, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.XY,
					LayoutOrder = LayoutOrder
				}, CryoModule.Dictionary.join({
					UIListLayout = RoactModule.createElement("UIListLayout", {
						FillDirection = Enum.FillDirection.Horizontal,
						HorizontalAlignment = Enum.HorizontalAlignment.Center,
						SortOrder = Enum.SortOrder.LayoutOrder
					}),
					TermsOfUse = createFoundationLink(p2.termsOfUseText, p1.openTermsLink, 1, Props.underlineLinks, Props.underlinedLinkTextTag, if FFlagLuaAppAddTestIdsForArrow then "--auth-disclaimer-link-terms" else nil),
					PrivacyPolicy = createFoundationLink(p2.privacyPolicyText, p1.openPrivacyLink, 2, Props.underlineLinks, Props.underlinedLinkTextTag, if FFlagLuaAppAddTestIdsForArrow then "--auth-disclaimer-link-privacy" else nil)
				}, (v64())))
			elseif not IsUiModeMatch then
				local Data = {
					BackgroundTransparency = 1,
					fitAxis = if IsDualLayout then nil else FitChildrenModule.FitAxis.Width,
					Size = UDim2.new(1, 0, 0, ScaledY),
					LayoutOrder = LayoutOrder
				}
				
				if GetFFlagEnableAuditForSinglePageSignUpFunction() then
					return RoactModule.createElement(Frame, Data, CryoModule.Dictionary.join(v65(), (v64())))
				else
					return RoactModule.createElement(Frame, Data, (v65()))
				end
			elseif GetFFlagEnableAuditForSinglePageSignUpFunction() then
				return RoactModule.createFragment(CryoModule.Dictionary.join({
					DisclaimerLinkButtons = RoactModule.createElement(DisclaimerLinkButtonsModule, {
						textTos = TermsOfUseTextLong,
						activatedTos = p1.openTermsLink,
						textPrivacy = PrivacyPolicyTextLong,
						activatedPrivacy = p1.openPrivacyLink,
						fillDirection = Props.fillDirection,
						layoutOrder = LayoutOrder,
						tokens = LoginView
					})
				}, (v64())))
			else
				return RoactModule.createElement(DisclaimerLinkButtonsModule, {
					textTos = TermsOfUseTextLong,
					activatedTos = p1.openTermsLink,
					textPrivacy = PrivacyPolicyTextLong,
					activatedPrivacy = p1.openPrivacyLink,
					fillDirection = Props.fillDirection,
					layoutOrder = LayoutOrder,
					tokens = LoginView
				})
			end
		end)
	end)
end

local v1 = RoactRoduxModule.connect(function(_, _)
	return {}
end, function(Callback)
	-- upvalues: FFlagSignalsNavP3Dispatch (copy), NavigationCommands (copy), NavigateDownFunction (copy)
	return {
		navigateDown = function(p1)
			-- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), Callback (copy), NavigateDownFunction (upval)
			if FFlagSignalsNavP3Dispatch then
				return NavigationCommands.down(NavigationCommands.fromLegacyPage(p1))
			else
				return Callback(NavigateDownFunction(p1))
			end
		end
	}
end)(DisclaimerLinks)
local v2 = RoactAppPolicy.connect(function(p1)
	return {
		useExternalBrowserForDisclaimerLinks = p1.shouldUseExternalBrowserForDisclaimerLinks()
	}
end)(v1)
local v3 = RoactServices.connect({ linking = AppLinking })(v2)

return function(p1)
	-- upvalues: UseDesignTokens (copy), UseUiModeInfo (copy), RoactModule (copy), v3 (copy), CryoModule (copy)
	return RoactModule.createElement(v3, CryoModule.Dictionary.join({ tokens = UseDesignTokens(), uiModeInfo = UseUiModeInfo() }, p1))
end