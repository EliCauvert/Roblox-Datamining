-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
local ReparentableHostModule = require(ViewRecyclerRoblox.RobloxAdapter.ReparentableHost)
local TransparentFrameModule = require(ViewRecyclerRoblox.RobloxAdapter.transparentFrame)
local Meta = setmetatable({}, { __mode = "k" })

local function scaleOf(Frame): number
	local ScaledScale = 1
	while Frame ~= nil do
		local UIScale = Frame:FindFirstChildOfClass("UIScale")
		
		if UIScale ~= nil then
			ScaledScale *= UIScale.Scale
		end
		Frame = Frame.Parent
	end
	return ScaledScale
end

local function hide(Frame) --[[ Line: 66 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ReparentableHostModule (copy)
	ReparentableHostModule.clearSelection(Frame)
	
	if Frame.Visible then
		Frame.Visible = false
	end
end

return {
	register = function(Key, p1)
		-- upvalues: Meta (copy)
		Meta[Key] = p1
	end,
	forScope = function(p1)
		-- upvalues: Meta (copy)
		local Entry = Meta[p1]
		assert(Entry ~= nil, "ViewRecycler: the Recycling scope has no place for Vacant Hosts; create it with RobloxAdapter.createRecyclingScope")
		
		return Entry
	end,
	new = function()
		-- upvalues: TransparentFrameModule (copy), scaleOf (copy), ReparentableHostModule (copy), hide (copy)
		local ViewRecyclerVacantHosts = TransparentFrameModule("ViewRecyclerVacantHosts")
		ViewRecyclerVacantHosts.Size = UDim2.fromScale(1, 1)
		ViewRecyclerVacantHosts.Visible = false
		local Tbl = {}
		local Meta = setmetatable({}, { __mode = "k" })
		
		local function frameFor(Scale: number)
			-- upvalues: ViewRecyclerVacantHosts (copy), Tbl (copy), TransparentFrameModule (upval)
			if math.abs(Scale - 1) < 0.000001 then
				return ViewRecyclerVacantHosts
			end
			local Formatted = string.format("%.6f", Scale)
			local Entry = Tbl[Formatted]
			
			if Entry == nil then
				Entry = TransparentFrameModule("Scaled")
				Entry.Size = UDim2.fromScale(1, 1)
				local Scale1 = Instance.new("UIScale")
				Scale1.Scale = Scale
				Scale1.Parent = Entry
				Entry.Parent = ViewRecyclerVacantHosts
				Tbl[Formatted] = Entry
			end
			return Entry
		end
		
		local function hold(List)
			-- upvalues: ViewRecyclerVacantHosts (copy), scaleOf (upval), Meta (copy), ReparentableHostModule (upval), frameFor (copy), hide (upval)
			local HasLayerCollector = ViewRecyclerVacantHosts:FindFirstAncestorWhichIsA("LayerCollector") ~= nil
			local ScaleOfResult = scaleOf(ViewRecyclerVacantHosts)
			local Buffer = table.create(#List)
			local Buffer1 = table.create(#List)
			
			for i, Frame in List do
				Meta[Frame] = nil
				hide(Frame)
				if Frame:FindFirstAncestorWhichIsA("LayerCollector") == nil then
					Buffer[i] = false
				elseif HasLayerCollector then
					Buffer[i] = Frame.AbsoluteSize / scaleOf(Frame)
					Buffer1[i] = scaleOf(Frame.Parent) / ScaleOfResult
				end
			end
			for i, Value in List do
				local BufferEntry = Buffer[i]
				
				if BufferEntry == false then
					Value.Position = UDim2.new()
					Value.Parent = ViewRecyclerVacantHosts
				elseif BufferEntry ~= nil then
					Value.Position = UDim2.new()
					Value.Size = UDim2.fromOffset(BufferEntry.X, BufferEntry.Y)
					Value.Parent = frameFor(Buffer1[i])
				end
			end
		end
		
		return {
			setParent = function(Parent)
				-- upvalues: ViewRecyclerVacantHosts (copy)
				if ViewRecyclerVacantHosts.Parent ~= Parent then
					ViewRecyclerVacantHosts.Parent = Parent
				end
			end,
			leave = function(Key)
				-- upvalues: ReparentableHostModule (upval), Meta (copy), hide (upval)
				hide(Key)
				Meta[Key] = true
			end,
			reclaim = function(Key)
				-- upvalues: Meta (copy)
				Meta[Key] = nil
			end,
			evacuate = function(Callback)
				-- upvalues: Meta (copy), hold (copy)
				local List = {}
				
				for i in Meta do
					local Parent = i.Parent
					
					if Parent ~= nil and Callback(Parent) then
						table.insert(List, i)
					end
				end
				if #List > 0 then
					hold(List)
				end
			end,
			hold = hold,
			destroy = function()
				-- upvalues: ViewRecyclerVacantHosts (copy), Tbl (copy), Meta (copy)
				ViewRecyclerVacantHosts:Destroy()
				table.clear(Tbl)
				table.clear(Meta)
			end
		}
	end
}