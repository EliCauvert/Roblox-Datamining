-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local Parent = script:FindFirstAncestor("Graphing").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local MaxControlPoints = nil

local function getMaxPointsPerPath() --[[ Line: 42 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: MaxControlPoints (ref)
	if not MaxControlPoints then
		local Path2D = Instance.new("Path2D")
		MaxControlPoints = Path2D:GetMaxControlPoints()
		Path2D:Destroy()
	end
	assert(MaxControlPoints, "MAX_POINTS_PER_PATH was nil")
	
	return MaxControlPoints
end

function Path2DWrapper(p1)
	-- upvalues: ReactModule (copy), MaxControlPoints (ref), SignalsModule (copy), getMaxPointsPerPath (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local MaxPointsPerPath: number = getMaxPointsPerPath()
	local PointCount = p1.PointCount or (p1.ControlPoints and #p1.ControlPoints or 0)
	
	local function applyControlPoints(ControlPoints)
		-- upvalues: UseRefResult (copy), MaxPointsPerPath (copy)
		local Current = UseRefResult.current
		
		if not Current then return end
		local Total = 1
		
		for _, Child in Current:GetChildren() do
			local List = {}
			local CountControlPoints = #ControlPoints
			
			for i = Total, Total + MaxPointsPerPath - 1 do
				if CountControlPoints < i then break end
				table.insert(List, ControlPoints[i])
			end
			Child:SetControlPoints(List)
			Total += MaxPointsPerPath - 1
		end
	end
	
	ReactModule.useLayoutEffect(function()
		-- upvalues: p1 (copy), SignalsModule (upval), applyControlPoints (copy)
		if p1.ObserveControlPoints then
			local ObserveControlPointsFunction = p1.ObserveControlPoints
			
			return SignalsModule.createEffect(function(p2)
				-- upvalues: applyControlPoints (upval), ObserveControlPointsFunction (copy)
				applyControlPoints(ObserveControlPointsFunction(p2))
			end)
		end
		if p1.ControlPoints then
			applyControlPoints(p1.ControlPoints)
		end
		return function() end
	end, { p1.ObserveControlPoints, p1.ControlPoints })
	local Tag = p1.Tag or ""
	local NoClipContents = p1.ClipContents == nil or p1.ClipContents
	local Path2Ds = {}
	local Count = 1
	
	for _ = 2, PointCount, MaxPointsPerPath - 1 do
		Path2Ds[tostring(Count)] = ReactModule.createElement("Path2D", {
			Color3 = p1.Color3,
			Thickness = p1.Thickness,
			ZIndex = p1.ZIndex,
			[ReactModule.Tag] = Tag
		})
		Count += 1
	end
	return ReactModule.createElement(if NoClipContents then "CanvasGroup" else "Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ref = UseRefResult,
		Size = UDim2.fromScale(1, 1),
		ZIndex = p1.ZIndex
	}, Path2Ds)
end

return Path2DWrapper