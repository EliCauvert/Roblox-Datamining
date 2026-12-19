local CreateMeasureBeforeShowModule = require(script:FindFirstAncestor("Components").Parent.Parent.LayoutCore.MeasureBeforeShow.createMeasureBeforeShow)

return function(p1, p2, Callback)
	-- upvalues: CreateMeasureBeforeShowModule (copy)
	local HoverGameTile = nil
	local v1 = nil
	local v2 = nil
	
	local function onHoverChanged(p3)
		-- upvalues: p2 (copy), p1 (copy), HoverGameTile (ref), CreateMeasureBeforeShowModule (upval)
		local IsEnableLegacyHoverState: boolean = p3 and (not p2.isHidden(false) and p1.peekInputs().enableLegacyHoverState == true)
		
		if IsEnableLegacyHoverState and HoverGameTile == nil then
			HoverGameTile = CreateMeasureBeforeShowModule({ name = "hover GameTile", shouldHideWatchedRoot = false })
			
			return
		end
		if not IsEnableLegacyHoverState and HoverGameTile ~= nil then
			HoverGameTile.dispose()
			HoverGameTile = nil
		end
	end
	
	return {
		hoverStep = function(p3)
			-- upvalues: p1 (copy), onHoverChanged (copy), Callback (copy), HoverGameTile (ref)
			if p1.inputs(p3).enableLegacyHoverState == true then
				onHoverChanged(Callback(p3))
				
				return HoverGameTile
			else
				return nil
			end
		end,
		attachHoverCta = function(p3)
			-- upvalues: p1 (copy), onHoverChanged (copy), Callback (copy), HoverGameTile (ref), v1 (ref), v2 (ref)
			local v3 = nil
			if p1.inputs(p3).enableLegacyHoverState == true then
				onHoverChanged(Callback(p3))
				v3 = HoverGameTile
			else
				v3 = nil
			end
			if v3 == nil then
				v1 = nil
				v2 = nil
				
				return nil
			end
			if v3 ~= v1 then
				v1 = v3
				
				v2 = function(p4)
					-- upvalues: v3 (copy)
					v3.attach(p4)
					v3.attachExtent(p4)
				end
			end
			return v2
		end,
		onHoverChanged = onHoverChanged,
		endHover = function()
			-- upvalues: HoverGameTile (ref)
			if HoverGameTile ~= nil then
				HoverGameTile.dispose()
				HoverGameTile = nil
			end
		end
	}
end