-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceCatalog").Parent.React)
local UseMakeupFtuxModule = require(script.Parent.useMakeupFtux)
local AXMakeupLayeringTooltipShowDelayMS = game:DefineFastInt("AXMakeupLayeringTooltipShowDelayMS", 500)
local AXMakeupLayeringTooltipDismissTimeoutSeconds = game:DefineFastInt("AXMakeupLayeringTooltipDismissTimeoutSeconds", 5)

return function(p1)
	-- upvalues: UseMakeupFtuxModule (copy), ReactModule (copy), AXMakeupLayeringTooltipShowDelayMS (copy), AXMakeupLayeringTooltipDismissTimeoutSeconds (copy)
	local UseMakeupFtuxModuleResult = UseMakeupFtuxModule()
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseMakeupFtuxModuleResult (copy), UseStateResult2 (copy), AXMakeupLayeringTooltipShowDelayMS (upval)
		if not p1 or not UseMakeupFtuxModuleResult.shouldShowMakeupLayeringTooltip() then
			UseStateResult2(false)
			
			return
		end
		local DelayedThread = task.delay(AXMakeupLayeringTooltipShowDelayMS / 1000, function()
			-- upvalues: UseStateResult2 (upval), UseMakeupFtuxModuleResult (upval)
			UseStateResult2(true)
			UseMakeupFtuxModuleResult.markMakeupLayeringTooltipSeen()
		end)
		
		return function()
			-- upvalues: DelayedThread (copy)
			if DelayedThread then
				task.cancel(DelayedThread)
			end
		end
	end, { p1 })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), AXMakeupLayeringTooltipDismissTimeoutSeconds (upval), UseStateResult2 (copy)
		if not UseStateResult then return end
		local DelayedThread = task.delay(AXMakeupLayeringTooltipDismissTimeoutSeconds, function()
			-- upvalues: UseStateResult2 (upval)
			UseStateResult2(false)
		end)
		
		return function()
			-- upvalues: DelayedThread (copy)
			if DelayedThread then
				task.cancel(DelayedThread)
			end
		end
	end, { UseStateResult })
	
	return {
		showTooltip = UseStateResult,
		dismissTooltip = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(false)
		end, {})
	}
end