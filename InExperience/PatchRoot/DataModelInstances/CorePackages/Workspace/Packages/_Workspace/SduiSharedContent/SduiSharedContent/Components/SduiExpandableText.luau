-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local ReactModule = require(Parent.React)
local AppBloxModule = require(Parent.AppBlox)
local FoundationModule = require(Parent.Foundation)
local ReportUnifiedLoggingActionFunction = require(Parent.SduiCoreSystem).reportUnifiedLoggingAction
local ExpandableText = AppBloxModule.ExpandableText
local View = FoundationModule.View

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), ReportUnifiedLoggingActionFunction (copy), View (copy), ExpandableText (copy)
	local LayoutOrder = p1.layoutOrder
	local Data = {
		text = p1.text,
		LayoutOrder = if p1.headerComponent and p1.text and p1.text ~= "" then 2 else LayoutOrder,
		compactNumberOfLines = p1.compactNumberOfLines,
		fontStyle = p1.fontStyle,
		textStyle = p1.textStyle,
		pressedTextStyle = p1.pressedTextStyle,
		expandedInitially = p1.expandedInitially,
		avoidBlankLineClip = p1.avoidBlankLineClip,
		onExpandChanged = ReactModule.useCallback(function(IsExpanded)
			-- upvalues: p1 (copy), ReportUnifiedLoggingActionFunction (upval)
			if p1.onExpandChanged then
				p1.onExpandChanged(IsExpanded)
			end
			ReportUnifiedLoggingActionFunction(p1.sduiContext, {
				actionType = "ExpandableTextToggle",
				actionParams = { isExpanded = IsExpanded }
			}, p1.analyticsContext)
		end, { p1.onExpandChanged, p1.analyticsContext, p1.sduiContext }),
		selectable = p1.selectable
	}
	
	if p1.headerComponent and p1.text and p1.text ~= "" then
		return ReactModule.createElement(View, {
			tag = "size-full-0 auto-y col gap-large",
			LayoutOrder = LayoutOrder
		}, {
			Header = ReactModule.cloneElement(p1.headerComponent, { layoutOrder = 1 }),
			Content = ReactModule.createElement(ExpandableText, Data)
		})
	else
		return ReactModule.createElement(ExpandableText, Data)
	end
end)