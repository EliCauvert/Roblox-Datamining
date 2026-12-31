local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local Text = require(Parent1.Foundation).Text
local SignalsModule = require(Parent1.Signals)
local SignalsReactModule = require(Parent1.SignalsReact)
local _ = require(Parent1.LeaderboardStore)
local FormatStatStringModule = require(Parent.Common.FormatStatString)

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), SignalsModule (copy), FormatStatStringModule (copy), SignalsReactModule (copy), Text (copy)
	return ReactModule.createElement(Text, {
		tag = "text-align-x-left text-truncate-end clip",
		Text = SignalsReactModule.useSignalBinding((ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), p1 (copy), FormatStatStringModule (upval)
			return SignalsModule.createComputed(function(p2)
				-- upvalues: p1 (upval), FormatStatStringModule (upval)
				return if p1.playerStat then FormatStatStringModule((p1.playerStat(p2))) else "-"
			end)
		end, { p1.playerStat }))),
		Size = UDim2.fromOffset(p1.statWidth, p1.rowHeight),
		LayoutOrder = p1.layoutOrder,
		fontStyle = p1.fontStyle,
		textStyle = p1.textStyle
	})
end)