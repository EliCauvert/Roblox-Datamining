local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Enums.CardHeaderSize)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local CardHeaderModule = require(script.Parent.CardHeader)
local FlagsModule = require(Foundation.Utility.Flags)

return ReactModule.forwardRef(function(Frame, Ref)
	-- upvalues: ReactModule (copy), ViewModule (copy), CardHeaderModule (copy), FlagsModule (copy)
	return ReactModule.createElement(ViewModule, {
		tag = Frame.tag,
		onAbsoluteSizeChanged = Frame.onAbsoluteSizeChanged,
		LayoutOrder = Frame.LayoutOrder,
		ref = Ref
	}, {
		Header = if Frame.title ~= nil or Frame.description ~= nil or Frame.badge ~= nil then ReactModule.createElement(CardHeaderModule, {
			actions = Frame.actions,
			badge = Frame.badge,
			description = Frame.description,
			descriptionLineClamp = if Frame.lineClamp then Frame.lineClamp.description else nil,
			titleLineClamp = if FlagsModule.FoundationCardBannerRefresh and Frame.lineClamp then Frame.lineClamp.title else nil,
			eyebrow = Frame.eyebrow,
			fillTitle = Frame.fillTitle,
			headerSize = Frame.headerSize,
			icon = Frame.icon,
			testId = Frame.testId,
			title = Frame.title
		}) else nil,
		Children = if Frame.children then ReactModule.createElement(ViewModule, {
			LayoutOrder = 2,
			tag = Frame.childrenTag,
			testId = `{Frame.testId}--content`
		}, Frame.children) else nil
	})
end)