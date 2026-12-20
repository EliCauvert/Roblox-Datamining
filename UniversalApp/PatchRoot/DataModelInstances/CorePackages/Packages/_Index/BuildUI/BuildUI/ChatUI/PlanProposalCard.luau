local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(BuildUI.CASDataHydration)
local ChatCardEmphasisModule = require(script.Parent.ChatCardEmphasis)
local ChatDensityContextModule = require(script.Parent.ChatDensityContext)
local ChatHostModule = require(BuildUI.ChatHost)
local _ = require(script.Parent.types)
local MarkdownMessageViewModule = require(script.Parent.MarkdownMessageView)
local Button = FoundationModule.Button
local Sheet = FoundationModule.Sheet
local Text = FoundationModule.Text
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local FillBehavior = FoundationModule.Enums.FillBehavior
local InputSize = FoundationModule.Enums.InputSize
local UseTokensFunction = FoundationModule.Hooks.useTokens
local ChatCardPriority = ChatCardEmphasisModule.ChatCardPriority
local UseChatCardEmphasisFunction = ChatCardEmphasisModule.useChatCardEmphasis

local function PlanProposalSheet(p1)
	-- upvalues: UseTokensFunction (copy), ChatDensityContextModule (copy), ChatHostModule (copy), ReactModule (copy), MarkdownMessageViewModule (copy), Sheet (copy), Text (copy), View (copy)
	local UseTokensResult = UseTokensFunction()
	local UseChatTypographyTagsResult = ChatDensityContextModule.useChatTypographyTags()
	local SheetContentTestId = p1.sheetContentTestId or "ChatUI.PlanProposal.Sheet.Content"
	local Element = if p1.renderMarkdown == nil then ReactModule.createElement(MarkdownMessageViewModule, {
		LayoutOrder = 2,
		markdown = p1.textContent,
		bodyColorStyle = UseTokensResult.Color.Content.Default,
		MarkdownViewerComponent = p1.MarkdownViewerComponent,
		parserProfile = p1.parserProfile,
		testId = SheetContentTestId
	}) else p1.renderMarkdown(p1.textContent)
	
	return ReactModule.createElement(Sheet.Root, {
		defaultSnapPointIndex = 1,
		isOpen = p1.isOpen,
		onClose = p1.onClose,
		snapPoints = { 0.5, 1 },
		testId = p1.sheetTestId or "ChatUI.PlanProposal.Sheet"
	}, {
		Header = ReactModule.createElement(Sheet.Header, nil, {
			Title = ReactModule.createElement(Text, {
				LayoutOrder = 1,
				testId = "ChatUI.PlanProposal.Sheet.Title",
				Text = p1.title,
				tag = `size-full-0 auto-y margin-x-small padding-y-small {UseChatTypographyTagsResult.heading} text-wrap text-align-x-left content-emphasis`
			})
		}),
		Content = ReactModule.createElement(Sheet.Content, nil, {
			OverviewAndBody = ReactModule.createElement(View, {
				tag = "col gap-xsmall size-full-0 auto-y margin-x-small padding-bottom-large"
			}, {
				Overview = ReactModule.createElement(Text, {
					LayoutOrder = 1,
					Text = p1.overviewLabel or ChatHostModule.Translator:FormatByKey(ChatHostModule.ChatStringKeys.AGENT_PLAN_OVERVIEW),
					tag = `size-full-0 auto-y {UseChatTypographyTagsResult.title} text-wrap text-align-x-left content-default`
				}),
				Body = if p1.renderMarkdown == nil then Element else ReactModule.createElement(View, {
					LayoutOrder = 2,
					tag = "size-full-0 auto-y",
					testId = SheetContentTestId
				}, { Content = Element })
			})
		})
	})
end

return function(Frame)
	-- upvalues: UseTokensFunction (copy), ChatDensityContextModule (copy), UseChatCardEmphasisFunction (copy), ChatCardPriority (copy), ReactModule (copy), Text (copy), MarkdownMessageViewModule (copy), ButtonVariant (copy), ChatHostModule (copy), View (copy), Button (copy), InputSize (copy), FillBehavior (copy), PlanProposalSheet (copy)
	local UseTokensResult = UseTokensFunction()
	local UseChatTypographyTagsResult = ChatDensityContextModule.useChatTypographyTags()
	local PlanProposal = Frame.planProposal
	local IsNotFeedbackTextMatch: boolean = PlanProposal.feedbackText ~= nil and PlanProposal.feedbackText ~= ""
	local IsIsActive: boolean = not (PlanProposal.isAccepted == true) and (not IsNotFeedbackTextMatch and Frame.isActive ~= false)
	local NoIsIsActive = if Frame.isBuildDisabled == nil then not IsIsActive or (Frame.isReadOnly == true or Frame.onPlanAccepted == nil) else Frame.isBuildDisabled
	local UseChatCardEmphasisResult = UseChatCardEmphasisFunction(if NoIsIsActive then nil else ChatCardPriority.AgentProposal)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local TextContent = if PlanProposal.summary == nil or PlanProposal.summary == "" then PlanProposal.textContent else PlanProposal.summary
	local SummaryTestId = Frame.summaryTestId or "ChatUI.PlanProposal.Summary"
	
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		Card = ReactModule.createElement(View, {
			tag = "col gap-small size-full-0 auto-y padding-large bg-surface-0 stroke-standard stroke-default radius-large",
			LayoutOrder = Frame.LayoutOrder,
			testId = Frame.testId or "ChatUI.PlanProposalCard"
		}, {
			Title = if PlanProposal.title == "" then nil else ReactModule.createElement(Text, {
				LayoutOrder = 1,
				testId = "ChatUI.PlanProposal.Title",
				Text = PlanProposal.title,
				tag = `size-full-0 auto-y {UseChatTypographyTagsResult.title} text-align-x-left text-truncate-end content-emphasis`
			}),
			Body = ReactModule.createElement(View, { LayoutOrder = 2, tag = "size-full-0 auto-y" }, {
				Content = if Frame.renderMarkdown == nil or PlanProposal.summary ~= nil and PlanProposal.summary ~= "" then if PlanProposal.summary == nil or PlanProposal.summary == "" then ReactModule.createElement(MarkdownMessageViewModule, {
					markdown = TextContent,
					bodyColorStyle = UseTokensResult.Color.Content.Default,
					MarkdownViewerComponent = Frame.MarkdownViewerComponent,
					parserProfile = Frame.parserProfile,
					testId = SummaryTestId
				}) else ReactModule.createElement(Text, {
					RichText = true,
					Text = TextContent,
					tag = `size-full-2000 {UseChatTypographyTagsResult.body} text-wrap text-align-x-left text-align-y-top text-truncate-end content-emphasis`,
					testId = SummaryTestId
				}) else Frame.renderMarkdown(TextContent)
			}),
			Actions = ReactModule.createElement(View, {
				LayoutOrder = 3,
				tag = "row gap-small size-full-0 auto-y",
				testId = "ChatUI.PlanProposal.Actions"
			}, {
				Build = ReactModule.createElement(Button, {
					LayoutOrder = 1,
					text = Frame.buildLabel or ChatHostModule.Translator:FormatByKey(ChatHostModule.ChatStringKeys.AGENT_PLAN_BUILD),
					variant = if UseChatCardEmphasisResult == false then ButtonVariant.SoftEmphasis else ButtonVariant.Emphasis,
					size = InputSize.Small,
					fillBehavior = FillBehavior.Fill,
					isDisabled = NoIsIsActive,
					onActivated = ReactModule.useCallback(function()
						-- upvalues: NoIsIsActive (copy), Frame (copy)
						if not NoIsIsActive and Frame.onPlanAccepted ~= nil then
							Frame.onPlanAccepted()
							
							return
						end
					end, { NoIsIsActive, Frame.onPlanAccepted }),
					testId = Frame.buildButtonTestId or "ChatUI.PlanProposal.Approve"
				}),
				View = ReactModule.createElement(Button, {
					LayoutOrder = 2,
					text = Frame.viewLabel or ChatHostModule.Translator:FormatByKey(ChatHostModule.ChatStringKeys.AGENT_PLAN_VIEW),
					variant = ButtonVariant.Standard,
					size = InputSize.Small,
					fillBehavior = FillBehavior.Fill,
					onActivated = ReactModule.useCallback(function()
						-- upvalues: UseStateResult2 (copy)
						UseStateResult2(true)
					end, {}),
					testId = Frame.viewButtonTestId or "ChatUI.PlanProposal.View"
				})
			}),
			Feedback = if IsNotFeedbackTextMatch then ReactModule.createElement(Text, {
				LayoutOrder = 4,
				tag = "size-full-0 auto-y text-body-small content-muted text-wrap text-align-x-left",
				testId = "ChatUI.PlanProposal.Feedback",
				Text = PlanProposal.feedbackText
			}) else nil
		}),
		Sheet = ReactModule.createElement(PlanProposalSheet, {
			title = PlanProposal.title,
			textContent = PlanProposal.textContent,
			isOpen = UseStateResult,
			onClose = ReactModule.useCallback(function()
				-- upvalues: UseStateResult2 (copy)
				UseStateResult2(false)
			end, {}),
			renderMarkdown = Frame.renderMarkdown,
			MarkdownViewerComponent = Frame.MarkdownViewerComponent,
			parserProfile = Frame.parserProfile,
			overviewLabel = Frame.overviewLabel,
			sheetTestId = Frame.sheetTestId,
			sheetContentTestId = Frame.sheetContentTestId
		})
	})
end