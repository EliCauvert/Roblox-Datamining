-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local CanvasContextModule = require(Graphing.CanvasContext)
local _ = require(Graphing.Types)

return {
	useViewportBinding = function(Callback, List)
		-- upvalues: ReactModule (copy), CanvasContextModule (copy), SignalsModule (copy), SignalsReactModule (copy)
		local UseContextResult = ReactModule.useContext(CanvasContextModule)
		local ViewportRectGetterFunction = UseContextResult.viewportRectGetter
		local List1 = { ViewportRectGetterFunction }
		
		if List then
			for _, Value in List do
				table.insert(List1, Value)
			end
		end
		return SignalsReactModule.useSignalBinding((ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), ViewportRectGetterFunction (copy), Callback (copy), UseContextResult (copy)
			return SignalsModule.createComputed(function(p1)
				-- upvalues: ViewportRectGetterFunction (upval), Callback (upval), UseContextResult (upval)
				ViewportRectGetterFunction(p1)
				
				return Callback(UseContextResult)
			end)
		end, List1)))
	end,
	useViewportVisibility = function(Callback, List)
		-- upvalues: ReactModule (copy), CanvasContextModule (copy), SignalsModule (copy), SignalsReactModule (copy)
		local UseContextResult = ReactModule.useContext(CanvasContextModule)
		local ViewportRectGetterFunction = UseContextResult.viewportRectGetter
		local List1 = { ViewportRectGetterFunction }
		
		if List then
			for _, Value in List do
				table.insert(List1, Value)
			end
		end
		return SignalsReactModule.useSignalState((ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), ViewportRectGetterFunction (copy), Callback (copy), UseContextResult (copy)
			return SignalsModule.createComputed(function(p1)
				-- upvalues: ViewportRectGetterFunction (upval), Callback (upval), UseContextResult (upval)
				ViewportRectGetterFunction(p1)
				
				return Callback(UseContextResult)
			end)
		end, List1)))
	end
}