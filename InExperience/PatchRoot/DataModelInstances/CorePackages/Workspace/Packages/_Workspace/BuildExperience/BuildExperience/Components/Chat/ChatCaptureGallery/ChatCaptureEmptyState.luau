-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ChatCaptureToolbarIllustrationModule = require(script.Parent.ChatCaptureToolbarIllustration)
local FFlagBuildExperienceChatCaptureStepRichTextModule = require(BuildExperience.Flags.FFlagBuildExperienceChatCaptureStepRichText)
local Text = FoundationModule.Text
local View = FoundationModule.View

local function renderStep(LayoutOrder, Text1)
	-- upvalues: ReactModule (copy), View (copy), Text (copy), FFlagBuildExperienceChatCaptureStepRichTextModule (copy)
	return ReactModule.createElement(View, {
		tag = "row align-y-center gap-small size-full-0 auto-y",
		LayoutOrder = LayoutOrder,
		testId = `ChatCaptureEmptyState.Step.{LayoutOrder}`
	}, {
		Number = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "row align-x-center align-y-center size-600-600 radius-circle bg-shift-200"
		}, {
			Label = ReactModule.createElement(Text, {
				tag = "auto-xy text-caption-medium content-emphasis",
				Text = tostring(LayoutOrder)
			})
		}),
		Text = ReactModule.createElement(Text, {
			LayoutOrder = 2,
			tag = "fill auto-y text-body-medium text-wrap text-align-x-left content-default",
			RichText = if FFlagBuildExperienceChatCaptureStepRichTextModule then true else nil,
			Text = Text1
		})
	})
end

return function(p1)
	-- upvalues: renderStep (copy), ReactModule (copy), View (copy), Text (copy), ChatCaptureToolbarIllustrationModule (copy)
	local T = {}
	
	for i, HowToStep in p1.howToSteps do
		T[`Step-{i}`] = renderStep(i, HowToStep)
	end
	return ReactModule.createElement(View, {
		tag = "col gap-large size-full-0 auto-y padding-bottom-medium",
		testId = "ChatCaptureEmptyState"
	}, {
		Header = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "col align-x-center gap-xsmall size-full-0 auto-y"
		}, {
			Title = ReactModule.createElement(Text, {
				LayoutOrder = 1,
				tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-center content-emphasis",
				Text = p1.emptyText
			}),
			Description = ReactModule.createElement(Text, {
				LayoutOrder = 2,
				tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-muted",
				Text = p1.descriptionText
			})
		}),
		Illustration = ReactModule.createElement(ChatCaptureToolbarIllustrationModule, { LayoutOrder = 2, layout = p1.toolbarLayout }),
		Steps = ReactModule.createElement(View, {
			LayoutOrder = 3,
			tag = "col gap-medium size-full-0 auto-y"
		}, T)
	})
end