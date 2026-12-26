-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Moments = script:FindFirstAncestor("Moments")
local ReactModule = require(Moments.Parent.React)
local FFlagMomentsHideNavBarOnScrollModule = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)
local Context = ReactModule.createContext(0)
local Context1 = if FFlagMomentsHideNavBarOnScrollModule then ReactModule.createContext(nil) else nil

return {
	Context = Context,
	RatioContext = Context1,
	useMomentOverlayInset = function()
		-- upvalues: ReactModule (copy), Context (copy)
		return ReactModule.useContext(Context)
	end,
	useMomentOverlayInsetRatio = function()
		-- upvalues: Context1 (copy), ReactModule (copy)
		if Context1 == nil then
			return nil
		else
			return ReactModule.useContext(Context1)
		end
	end,
	mapSlidingInsetPadding = function(p1, p2, p3)
		return p1:map(function(Scale): UDim
			-- upvalues: p3 (copy), p2 (copy)
			return UDim.new(0, p3 + math.round(p2 * Scale))
		end)
	end
}