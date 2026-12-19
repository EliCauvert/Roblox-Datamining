local _ = script:FindFirstAncestor("AppChromeDev").Parent.Parent

return function(p1)
	local function _(p2, p3)
		-- upvalues: p1 (copy)
		return if p1 then math.round(p2 * p1.getTokenScale(p3)) else p2
	end
	
	return table.freeze({
		headerBarHeight = function(_, p2): number
			-- upvalues: p1 (copy)
			return if p1 then math.round(50 * p1.getTokenScale(p2)) else 50
		end,
		headerRow = table.freeze({
			frame = function(p2: number, p3, p4: number, _, _): number
				return if p3 == "none" then p2 else math.min(p2, p4)
			end,
			trailingInset = function(p2: number, p3, p4: number, _, p5): number
				-- upvalues: p1 (copy)
				return (p2 - (if p3 == "none" then p2 else math.min(p2, p4))) / 2 + (if p1 then math.round(10 * p1.getTokenScale(p5)) else 10)
			end,
			rowLeading = function(p2: number, p3, p4: number, _, p5): number
				-- upvalues: p1 (copy)
				return (p2 - (if p3 == "none" then p2 else math.min(p2, p4))) / 2 + (if p1 then math.round(10 * p1.getTokenScale(p5)) else 10)
			end,
			row = function(p2, p3): number
				-- upvalues: p1 (copy)
				return p2 - (if p1 then math.round(10 * p1.getTokenScale(p3)) else 10) * 2
			end,
			contentInset = function(_): number
				return 0
			end,
			fieldHeight = function(p2): number
				-- upvalues: p1 (copy)
				return if p1 then math.round(40 * p1.getTokenScale(p2)) else 40
			end,
			leadingRowField = function(p2, p3)
				-- upvalues: p1 (copy)
				local Left = (if p1 then math.round(10 * p1.getTokenScale(p3)) else 10) + (if p1 then math.round(40 * p1.getTokenScale(p3)) else 40) + (if p1 then math.round(8 * p1.getTokenScale(p3)) else 8)
				
				return {
					left = Left,
					width = math.max(0, p2 - Left - (if p1 then math.round(10 * p1.getTokenScale(p3)) else 10))
				}
			end,
			slotGap = function(_): number
				return 0
			end,
			contentGap = function(_): number
				return 0
			end,
			leadingGap = function(p2): number
				-- upvalues: p1 (copy)
				return if p1 then math.round(8 * p1.getTokenScale(p2)) else 8
			end,
			trailingGap = function(p2): number
				-- upvalues: p1 (copy)
				return if p1 then math.round(4 * p1.getTokenScale(p2)) else 4
			end,
			iconRun = function(p2: number, p3): number
				-- upvalues: p1 (copy)
				return if p2 == 0 then 0 else p2 * (if p1 then math.round(40 * p1.getTokenScale(p3)) else 40) + (p2 - 1) * (if p1 then math.round(4 * p1.getTokenScale(p3)) else 4)
			end,
			trailingWidth = function(List, Callback, p2): number
				-- upvalues: p1 (copy)
				local Total = 0
				local Count = 0
				local Count1 = 0
				
				local function _()
					-- upvalues: Count1 (ref), Total (ref), p2 (copy), p1 (upval), Count (ref)
					if Count1 > 0 then
						local Count2: number = Count1
						Total += if Count2 == 0 then 0 else Count2 * (if p1 then math.round(40 * p1.getTokenScale(p2)) else 40) + (Count2 - 1) * (if p1 then math.round(4 * p1.getTokenScale(p2)) else 4)
						Count += 1
						Count1 = 0
					end
				end
				
				for _, value in List do
					if value.kind == "custom" then
						Count1 += 1
					else
						if Count1 > 0 then
							local Count2: number = Count1
							Total += if Count2 == 0 then 0 else Count2 * (if p1 then math.round(40 * p1.getTokenScale(p2)) else 40) + (Count2 - 1) * (if p1 then math.round(4 * p1.getTokenScale(p2)) else 4)
							Count += 1
							Count1 = 0
						end
						Total += Callback(value.id, p2)
						Count += 1
					end
				end
				if Count1 > 0 then
					local Count3: number = Count1
					Total += if Count3 == 0 then 0 else Count3 * (if p1 then math.round(40 * p1.getTokenScale(p2)) else 40) + (Count3 - 1) * (if p1 then math.round(4 * p1.getTokenScale(p2)) else 4)
					Count += 1
					Count1 = 0
				end
				return Total + math.max(0, Count - 1) * (if p1 then math.round(4 * p1.getTokenScale(p2)) else 4)
			end,
			iconButton = function(p3): number
				-- upvalues: p1 (copy)
				return if p1 then math.round(40 * p1.getTokenScale(p3)) else 40
			end,
			titleWidth = function(p3, _, p4): number
				-- upvalues: p1 (copy)
				return #p3 * (if p1 then math.round(10 * p1.getTokenScale(p4)) else 10)
			end,
			slotGeometry = function(p3)
				-- upvalues: p1 (copy)
				return table.freeze({
					gaps = table.freeze({
						center = 0,
						leading = if p1 then math.round(8 * p1.getTokenScale(p3)) else 8,
						trailing = if p1 then math.round(4 * p1.getTokenScale(p3)) else 4
					}),
					required = function(p4: number, p5: number, p6: number): number
						return if p5 > 0 then p5 + math.max(p4, p6) * 2 else p4 + p6
					end,
					room = function(p4, p5: number, p6: number): number
						return p4 - math.max(p5, p6) * 2
					end,
					trailingRoom = function(p4: number, p5: number, p6: number): number
						return if p6 > 0 then (p4 - p6) / 2 else p4 - p5
					end
				})
			end
		}),
		navigationBarHeight = function(p3, p4): number
			-- upvalues: p1 (copy)
			local v1: number = if p3 then 72 else 60
			
			return if p1 then math.round(v1 * p1.getTokenScale(p4)) else v1
		end,
		navigationRailWidth = function(p3, p4): number
			-- upvalues: p1 (copy)
			local v1: number = if p3 then 250 else 70
			
			return if p1 then math.round(v1 * p1.getTokenScale(p4)) else v1
		end,
		containedNavWidth = function(p3): number
			-- upvalues: p1 (copy)
			return if p1 then math.round(48 * p1.getTokenScale(p3)) else 48
		end,
		panelMargin = function(p3): number
			-- upvalues: p1 (copy)
			return if p1 then math.round(16 * p1.getTokenScale(p3)) else 16
		end,
		navButtonHeight = function(p3): number
			-- upvalues: p1 (copy)
			return if p1 then math.round(40 * p1.getTokenScale(p3)) else 40
		end,
		navigationRailExpandsAt = function(p3: number, _): boolean
			return p3 >= 1200
		end,
		navigationRailCaptionsFit = function(List, _): boolean
			for _, value in List do
				if (utf8.len(value) or 1e999) > 6 then
					return false
				end
			end
			return true
		end,
		subtabRowHeight = function(p3): number
			-- upvalues: p1 (copy)
			return if p1 then math.round(40 * p1.getTokenScale(p3)) else 40
		end
	})
end