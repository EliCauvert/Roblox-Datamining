-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local TextSizeModule = require(Parent.TextSize)
local GetPreferredTextSizeLineBudgetModule = require(SduiSharedUtilities.getPreferredTextSizeLineBudget)

return function(p1)
	-- upvalues: ReactModule (copy), TextSizeModule (copy), GetPreferredTextSizeLineBudgetModule (copy), SignalsReactModule (copy)
	return SignalsReactModule.useSignalState((ReactModule.useCallback(function(p2)
		-- upvalues: TextSizeModule (upval), GetPreferredTextSizeLineBudgetModule (upval), p1 (copy)
		return GetPreferredTextSizeLineBudgetModule(TextSizeModule.getTextSizeStore(p2).getTextSizeOffset(p2), p1)
	end, { p1 })))
end