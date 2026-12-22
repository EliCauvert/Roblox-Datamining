local Parent = script:FindFirstAncestor("PageRuntime").Parent
local SignalsModule = require(Parent.Signals)
local CreateMeasureBeforeShowModule = require(Parent.LayoutCore.MeasureBeforeShow.createMeasureBeforeShow)

return function(p1, p2, Callback)
	-- upvalues: CreateMeasureBeforeShowModule (copy), SignalsModule (copy)
	local v1 = nil
	local v2: (() -> ())? = nil
	local Flag = false
	
	local function _()
		-- upvalues: v2 (ref)
		local Callback: () -> () = v2
		v2 = nil
		
		if Callback ~= nil then
			Callback()
		end
	end
	
	local function start(p3)
		-- upvalues: Callback (copy), CreateMeasureBeforeShowModule (upval), SignalsModule (upval), v2 (ref)
		local TetheredPopover = if (if Callback ~= nil then Callback(false) else nil) == nil then CreateMeasureBeforeShowModule({ name = "tethered popover", shouldHideWatchedRoot = false }) else nil
		
		local function _(p4)
			-- upvalues: Callback (upval), TetheredPopover (ref)
			return (if Callback == nil then nil else Callback(p4)) or TetheredPopover
		end
		
		local Effect = SignalsModule.createEffect(function(p4)
			-- upvalues: Callback (upval), TetheredPopover (ref), p3 (copy)
			local CallbackResult = (if Callback == nil then nil else Callback(p4)) or TetheredPopover
			
			if CallbackResult ~= nil then
				CallbackResult.attach(p3)
			end
		end)
		local Effect1 = SignalsModule.createEffect(function(p4)
			-- upvalues: Callback (upval), TetheredPopover (ref), p3 (copy)
			local CallbackResult = (if Callback == nil then nil else Callback(p4)) or TetheredPopover
			
			if CallbackResult ~= nil then
				p3.Visible = CallbackResult.isShown(p4)
			end
		end)
		
		v2 = function()
			-- upvalues: Effect (copy), Effect1 (copy), TetheredPopover (ref)
			Effect()
			Effect1()
			
			if TetheredPopover ~= nil then
				TetheredPopover.dispose()
			end
		end
	end
	
	return function(p3)
		-- upvalues: p2 (copy), v1 (ref), v2 (ref), Flag (ref), p1 (copy), start (copy)
		p2.ref(p3)
		
		if p3 == v1 then return end
		local Callback: () -> () = v2
		v2 = nil
		
		if Callback ~= nil then
			Callback()
		end
		v1 = p3
		
		if p3 ~= nil then
			if not Flag then
				Flag = true
				p1.onDispose(function()
					-- upvalues: v1 (upval), v2 (upval)
					v1 = nil
					local Callback: () -> () = v2
					v2 = nil
					
					if Callback ~= nil then
						Callback()
					end
				end)
			end
			start(p3)
		end
	end
end