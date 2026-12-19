local Parent = script:FindFirstAncestor("LayoutCoreDev").Parent.Parent
local PreloadFontsModule = require(Parent.LayoutCore.preloadFonts)
local SignalsModule = require(Parent.Signals)
local t = {}

return function(p1, p2)
	-- upvalues: PreloadFontsModule (copy), SignalsModule (copy), t (copy)
	local PreloadFontsModuleResult = PreloadFontsModule(p1, p2)
	
	if not PreloadFontsModuleResult(false) then
		local CurrentThread = coroutine.running()
		local Flag = false
		local Effect: () -> () = SignalsModule.createEffect(function(p3)
			-- upvalues: PreloadFontsModuleResult (copy), Flag (ref), CurrentThread (copy)
			if PreloadFontsModuleResult(p3) and not Flag then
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