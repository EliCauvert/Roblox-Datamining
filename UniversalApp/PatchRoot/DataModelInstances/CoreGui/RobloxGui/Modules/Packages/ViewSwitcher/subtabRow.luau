local Parent = script.Parent.Parent
local ViewSwitcherModule = require(Parent.ViewSwitcher.Components.ViewSwitcher)

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.ViewSwitcher.Components.ViewSwitcher.View.React.createBoundRow)
end

return (table.freeze({
	attach = function(p1, p2)
		-- upvalues: ViewSwitcherModule (copy), Parent (copy)
		local Child = p1.createChild(ViewSwitcherModule.definition, p2)
		local v1 = nil
		
		return table.freeze({
			react = function()
				-- upvalues: v1 (ref), Parent (upval), ViewSwitcherModule (upval), Child (copy)
				if v1 == nil then
					v1 = require(Parent.ViewSwitcher.Components.ViewSwitcher.View.React.createBoundRow)(ViewSwitcherModule.react, Child)
				end
				return v1
			end
		})
	end
}))