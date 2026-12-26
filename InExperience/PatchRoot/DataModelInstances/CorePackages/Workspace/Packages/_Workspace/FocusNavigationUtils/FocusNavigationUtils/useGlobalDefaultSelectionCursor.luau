-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local CoreGui = game:GetService("CoreGui")
local Parent = script:FindFirstAncestor("FocusNavigationUtils").Parent
local ReactModule = require(Parent.React)
local UseCursorFunction = require(Parent.UIBlox).App.SelectionCursor.useCursor
local UseDesignTokensFunction = require(Parent.Style).useDesignTokens

return function()
	-- upvalues: UseDesignTokensFunction (copy), UseCursorFunction (copy), ReactModule (copy), CoreGui (copy)
	local UseDesignTokensResult = UseDesignTokensFunction(function(p1)
		return {
			width = p1.Size.Size_50,
			radius = UDim.new(0, p1.Radius.Medium),
			offset = p1.Size.Size_50
		}
	end)
	local UseCursorResult = UseCursorFunction(UseDesignTokensResult.radius, UseDesignTokensResult.offset, UseDesignTokensResult.width)
	local Current = if UseCursorResult then UseCursorResult.current else nil
	ReactModule.useEffect(function()
		-- upvalues: CoreGui (upval), Current (copy)
		if CoreGui.SelectionImageObject == nil and Current ~= nil then
			CoreGui.SelectionImageObject = Current
			
			return function()
				-- upvalues: CoreGui (upval)
				CoreGui.SelectionImageObject = nil
			end
		else
			return nil
		end
	end, { Current })
end