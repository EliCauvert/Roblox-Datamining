-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(script.Parent.MessageComposer)
local _ = require(script.Parent.Parent.Types)
local PlainTextContentModelModule = require(script.Parent.Parent.ContentKinds.PlainText.PlainTextContentModel)
local PresetContentModelModule = require(script.Parent.Parent.ContentKinds.Preset.PresetContentModel)
local EmojiContentModelModule = require(script.Parent.Parent.ContentKinds.Emoji.EmojiContentModel)
local Module = {
	noopDelivery = { sendMessageDraft = function(_) end },
	draftLabel = function(p1): string
		-- upvalues: PlainTextContentModelModule (copy), PresetContentModelModule (copy), EmojiContentModelModule (copy)
		local List = {}
		
		for _, Content in p1.contents do
			local Draft = PlainTextContentModelModule.getDraft(Content)
			
			if Draft then
				table.insert(List, `plainText "{Draft.text}"`)
			end
			local Draft1 = PresetContentModelModule.getDraft(Content)
			
			if Draft1 then
				table.insert(List, `preset "{Draft1.presetId}" "{Draft1.displayText}"`)
			end
			local Draft2 = EmojiContentModelModule.getDraft(Content)
			
			if Draft2 then
				table.insert(List, `emoji "{Draft2.emojiId}" {Draft2.unicode}`)
			end
		end
		if #List == 0 then
			return "(no content)"
		else
			return table.concat(List, ", ")
		end
	end,
	useEventLog = function()
		-- upvalues: ReactModule (copy)
		local UseStateResult, UseStateResult2 = ReactModule.useState({})
		
		return UseStateResult, (ReactModule.useCallback(function(p2)
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(function(Tbl)
				-- upvalues: p2 (copy)
				local Copy = table.clone(Tbl)
				table.insert(Copy, p2)
				
				return Copy
			end)
		end, {}))
	end
}

function Module.useDeliveryLog()
	-- upvalues: Module (copy), ReactModule (copy)
	local UseEventLogResult, UseEventLogResult2 = Module.useEventLog()
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseEventLogResult2 (copy), Module (upval)
		UseEventLogResult2(`sent: {Module.draftLabel(p2)}`)
	end, { UseEventLogResult2 })
	
	return {
		messageDelivery = ReactModule.useMemo(function()
			-- upvalues: UseResult (copy)
			return { sendMessageDraft = UseResult }
		end, { UseResult }),
		entries = UseEventLogResult
	}
end

function Module.LogPanel(Frame)
	-- upvalues: ReactModule (copy), FoundationModule (copy)
	local Elements = {}
	local LayoutOrder = 0
	
	for i, Text in Frame.header or {} do
		LayoutOrder += 1
		Elements[`header-{i}`] = ReactModule.createElement(FoundationModule.Text, {
			tag = "size-full-0 auto-y text-wrap text-align-x-left text-caption-medium",
			Text = Text,
			LayoutOrder = LayoutOrder
		})
	end
	if #Frame.lines == 0 then
		Elements.empty = ReactModule.createElement(FoundationModule.Text, {
			tag = "content-muted size-full-0 auto-y text-wrap text-align-x-left text-caption-medium",
			Text = Frame.emptyText,
			LayoutOrder = LayoutOrder + 1
		})
	else
		for i1, Line in Frame.lines do
			LayoutOrder += 1
			Elements[`line-{i1}`] = ReactModule.createElement(FoundationModule.Text, {
				tag = "size-full-0 auto-y text-wrap text-align-x-left text-caption-medium",
				Text = Line,
				LayoutOrder = LayoutOrder
			})
		end
	end
	return ReactModule.createElement(FoundationModule.View, {
		tag = "col gap-xsmall auto-y",
		Size = UDim2.fromOffset(300, 0),
		LayoutOrder = Frame.LayoutOrder
	}, Elements)
end

function Module.Layout(p2)
	-- upvalues: ReactModule (copy), FoundationModule (copy)
	return ReactModule.createElement(FoundationModule.View, { tag = "row gap-large auto-xy" }, {
		composerColumn = ReactModule.createElement(FoundationModule.View, {
			tag = "col gap-medium auto-y",
			LayoutOrder = 1,
			Size = UDim2.fromOffset(400, 0)
		}, {
			toolbar = if p2.toolbar then ReactModule.createElement(FoundationModule.View, { tag = "size-full-0 auto-y", LayoutOrder = 1 }, p2.toolbar) else nil,
			composer = ReactModule.createElement(FoundationModule.View, { tag = "size-full-0 auto-y", LayoutOrder = 2 }, p2.composer)
		}),
		panel = if p2.panel then ReactModule.createElement(FoundationModule.View, { tag = "auto-xy", LayoutOrder = 2 }, p2.panel) else nil
	})
end

return Module