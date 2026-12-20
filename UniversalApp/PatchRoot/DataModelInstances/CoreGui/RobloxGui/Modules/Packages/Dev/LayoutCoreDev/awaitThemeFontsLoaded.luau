local Parent = script:FindFirstAncestor("LayoutCoreDev").Parent.Parent
local PreloadThemeFontsModule = require(Parent.LayoutCore.preloadThemeFonts)
local SignalsModule = require(Parent.Signals)
local t = {}

return function(p1, p2)
	-- upvalues: PreloadThemeFontsModule (copy), SignalsModule (copy), t (copy)
	local PreloadThemeFontsModuleResult = PreloadThemeFontsModule(p1, p2)
	
	if not PreloadThemeFontsModuleResult(false) then
		local CurrentThread = coroutine.running()
		local Flag = false
		local Effect: () -> () = SignalsModule.createEffect(function(p3)
			-- upvalues: PreloadThemeFontsModuleResult (copy), Flag (ref), CurrentThread (copy)
			if PreloadThemeFontsModuleResult(p3) and not Flag then
				Flag = true
				task.defer(CurrentThread)
			end
		end)
		t[Effect] = true
		coroutine.yield()
		t[Effect] = nil
		Effect()
		
		return
	end
end