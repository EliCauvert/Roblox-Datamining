local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(BuildUI.CASDataHydration)
local ChatDensityContextModule = require(script.Parent.ChatDensityContext)
local ChatHostModule = require(BuildUI.ChatHost)
local Divider = FoundationModule.Divider
local Text = FoundationModule.Text
local View = FoundationModule.View

local function getAnswers(p1)
	if p1.customResponseText ~= nil then
		return { { title = p1.customResponseText } }
	end
	local SelectedOptionId = p1.selectedOptionId
	local List = {}
	
	for _, option in p1.question.options do
		if if type(SelectedOptionId) == "table" then table.find(SelectedOptionId, option.id) ~= nil else SelectedOptionId == option.id then
			table.insert(List, {
				title = option.title,
				description = if option.description == "" then nil else option.description
			})
		end
	end
	return List
end

return function(Frame)
	-- upvalues: ChatDensityContextModule (copy), ReactModule (copy), getAnswers (copy), View (copy), Text (copy), Divider (copy), ChatHostModule (copy)
	local UseChatTypographyTagsResult = ChatDensityContextModule.useChatTypographyTags()
	local TestId = Frame.testId or "ChatUI.AnswersCard"
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseBindingResult2 (copy)
		UseBindingResult2(Frame.AbsoluteSize.Y)
	end, {})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseBindingResult (copy)
		return UseBindingResult:map(function(YOffset): UDim2
			return UDim2.new(1, 0, 0, YOffset)
		end)
	end, { UseBindingResult })
	local Elements = {}
	
	for LayoutOrder, prompt in Frame.prompts do
		local Elements1 = {}
		
		for LayoutOrder1, value in getAnswers(prompt) do
			Elements1[`Answer{LayoutOrder1}`] = ReactModule.createElement(View, {
				tag = "col gap-xsmall size-full-0 auto-y",
				LayoutOrder = LayoutOrder1
			}, {
				Title = ReactModule.createElement(Text, {
					LayoutOrder = 1,
					Text = value.title,
					tag = `size-full-0 auto-y {UseChatTypographyTagsResult.body} text-wrap text-align-x-left content-emphasis`
				}),
				Description = if value.description == nil then nil else ReactModule.createElement(Text, {
					LayoutOrder = 2,
					Text = value.description,
					tag = `size-full-0 auto-y {UseChatTypographyTagsResult.body} text-wrap text-align-x-left content-default`
				})
			})
		end
		Elements[`Row{LayoutOrder}`] = ReactModule.createElement(View, {
			tag = "col size-full-0 auto-y",
			LayoutOrder = LayoutOrder
		}, {
			Divider = ReactModule.createElement(Divider, { LayoutOrder = 1 }),
			Content = ReactModule.createElement(View, {
				LayoutOrder = 2,
				tag = "col gap-xsmall size-full-0 auto-y padding-large"
			}, {
				Question = ReactModule.createElement(Text, {
					LayoutOrder = 1,
					Text = prompt.question.question,
					tag = `size-full-0 auto-y {UseChatTypographyTagsResult.body} text-wrap text-align-x-left content-muted`
				}),
				Answers = ReactModule.createElement(View, {
					LayoutOrder = 2,
					tag = "col gap-small size-full-0 auto-y"
				}, Elements1)
			})
		})
	end
	return ReactModule.createElement(View, {
		tag = "stroke-standard stroke-default radius-large",
		LayoutOrder = Frame.LayoutOrder,
		Size = UseMemoResult,
		testId = TestId
	}, {
		Content = ReactModule.createElement(View, {
			tag = "col size-full-0 auto-y",
			onAbsoluteSizeChanged = UseResult,
			testId = `{TestId}.Content`
		}, {
			Header = ReactModule.createElement(Text, {
				LayoutOrder = 1,
				tag = "size-full-0 auto-y padding-large text-title-small text-align-x-left content-emphasis",
				Text = Frame.headerText or ChatHostModule.Translator:FormatByKey(ChatHostModule.ChatStringKeys.CHAT_ANSWERS_HEADER)
			}),
			Rows = ReactModule.createElement(View, { LayoutOrder = 2, tag = "col size-full-0 auto-y" }, Elements)
		})
	})
end