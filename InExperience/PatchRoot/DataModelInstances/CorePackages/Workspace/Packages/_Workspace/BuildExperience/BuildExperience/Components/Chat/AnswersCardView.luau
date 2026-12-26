-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)

return function(Frame)
	-- upvalues: ReactModule (copy), FoundationModule (copy)
	local Elements = {}
	
	for LayoutOrder, Row in Frame.rows do
		local Elements1 = {}
		
		for LayoutOrder1, Answer in Row.answers do
			Elements1[`Answer{LayoutOrder1}`] = ReactModule.createElement(FoundationModule.View, {
				tag = "col gap-xsmall size-full-0 auto-y",
				LayoutOrder = LayoutOrder1
			}, {
				Title = ReactModule.createElement(FoundationModule.Text, {
					LayoutOrder = 1,
					tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis",
					Text = Answer.title
				}),
				Description = if Answer.description == nil then nil else ReactModule.createElement(FoundationModule.Text, {
					LayoutOrder = 2,
					tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
					Text = Answer.description
				})
			})
		end
		Elements[`Answer{LayoutOrder}`] = ReactModule.createElement(FoundationModule.View, {
			tag = "col size-full-0 auto-y",
			LayoutOrder = LayoutOrder
		}, {
			Divider = ReactModule.createElement(FoundationModule.Divider, { LayoutOrder = 1 }),
			Content = ReactModule.createElement(FoundationModule.View, {
				LayoutOrder = 2,
				tag = "col gap-xsmall size-full-0 auto-y padding-large"
			}, {
				Question = ReactModule.createElement(FoundationModule.Text, {
					LayoutOrder = 1,
					tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-muted",
					Text = Row.question
				}),
				Answers = ReactModule.createElement(FoundationModule.View, {
					LayoutOrder = 2,
					tag = "col gap-small size-full-0 auto-y"
				}, Elements1)
			})
		})
	end
	return ReactModule.createElement(FoundationModule.View, {
		tag = "stroke-standard stroke-default radius-large",
		testId = "AnswersCard",
		LayoutOrder = Frame.LayoutOrder,
		Size = Frame.Size
	}, {
		Content = ReactModule.createElement(FoundationModule.View, {
			tag = "col size-full-0 auto-y",
			testId = "AnswersCard.Content",
			onAbsoluteSizeChanged = Frame.onContentSizeChanged
		}, {
			Header = ReactModule.createElement(FoundationModule.Text, {
				LayoutOrder = 1,
				tag = "size-full-0 auto-y padding-large text-title-small text-align-x-left content-emphasis",
				Text = Frame.headerText
			}),
			Answers = ReactModule.createElement(FoundationModule.View, { LayoutOrder = 2, tag = "col size-full-0 auto-y" }, Elements)
		})
	})
end