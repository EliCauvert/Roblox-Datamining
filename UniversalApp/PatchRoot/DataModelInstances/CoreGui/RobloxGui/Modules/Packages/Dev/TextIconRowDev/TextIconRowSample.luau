local Parent = script:FindFirstAncestor("TextIconRowDev").Parent.Parent

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.TextIconRow.Components.TextIconRow.View.React.TextIconRowView)
end

local _ = function(_, p1)
	return p1
end

return function()
	-- upvalues: Parent (copy)
	local _ = require(Parent.TextIconRow.Components.TextIconRow.View.React.TextIconRowView)
	
	return {
		testIdPrefix = "--text-icon-row",
		text = "Text",
		height = 20,
		fontStyle = {
			FontSize = 16,
			LineHeight = 1.25,
			Font = Font.fromEnum(Enum.Font.BuilderSans)
		},
		textColor = Color3.new(1, 1, 1)
	}
end