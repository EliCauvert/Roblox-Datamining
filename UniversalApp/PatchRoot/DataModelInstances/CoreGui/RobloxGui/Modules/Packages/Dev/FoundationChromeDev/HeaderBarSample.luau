local Parent = script:FindFirstAncestor("FoundationChromeDev").Parent.Parent
local _ = Parent.FoundationChrome.Components.HeaderBar
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		bar = ConstantGetterModule({
			visible = true,
			entryKey = "Home",
			entryName = "Home",
			headerKey = "Home",
			headerRouteName = "Home",
			titleKey = "Home",
			titleText = "Home",
			titleAlignment = "leading",
			leadingAction = "none",
			backTarget = "app",
			hasThemeArt = false,
			composition = "discovery",
			actions = { "search" },
			declaredActions = { "search" },
			trailing = {
				{ kind = "custom", id = "share", icon = "ArrowUpFromLine" }
			}
		}),
		rows = ConstantGetterModule({
			hasBelowRow = false,
			subtab = false,
			hasInsetCover = false
		}),
		titleText = ConstantGetterModule("Home"),
		isFieldHidden = ConstantGetterModule(false),
		iconHeld = ConstantGetterModule({}),
		items = ConstantGetterModule({
			{
				id = "custom:share",
				kind = "custom",
				slot = "trailing",
				form = "icon",
				min = 40,
				width = 40,
				custom = {
					{ kind = "custom", id = "share", icon = "ArrowUpFromLine" }
				}
			}
		}),
		formOf = ConstantGetterModule(function(_)
			-- upvalues: ConstantGetterModule (upval)
			return ConstantGetterModule("inline")
		end),
		headerKey = ConstantGetterModule("Home"),
		travel = ConstantGetterModule(ConstantGetterModule({
			coverTransparency = 0,
			framePosition = UDim2.fromOffset(0, 0),
			coverPosition = UDim2.fromOffset(0, 0)
		})),
		frame = ConstantGetterModule({
			insetCoverFill = nil,
			barTop = 48,
			titleCap = 200,
			returnPlace = nil,
			isContained = false,
			frameSize = UDim2.fromOffset(390, 92),
			coverSize = UDim2.fromOffset(390, 48),
			insetCoverSize = UDim2.new(1, 0, 0, 0),
			barSize = UDim2.fromOffset(390, 44),
			belowRowPosition = UDim2.fromOffset(0, 92),
			belowRowSize = UDim2.fromOffset(390, 0),
			subtabPosition = UDim2.fromOffset(0, 92),
			subtabSize = UDim2.fromOffset(390, 0),
			inlineSize = UDim2.fromOffset(240, 44)
		}),
		art = ConstantGetterModule(nil),
		artMotion = ConstantGetterModule(ConstantGetterModule({
			position = UDim2.fromOffset(0, 0),
			size = UDim2.fromOffset(0, 0)
		})),
		onLeading = function() end,
		onReturn = function() end,
		onFrameRef = function(_) end,
		actionFrameRef = function(_)
			return function(_) end
		end
	}
end