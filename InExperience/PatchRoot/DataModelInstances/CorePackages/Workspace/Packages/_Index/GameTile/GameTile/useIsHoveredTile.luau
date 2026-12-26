-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.AppCommonLib)
local HoverTileCoordinatorModule = require(GameTile.HoverTileCoordinator)

return function(p1, p2, p3, p4)
	-- upvalues: HoverTileCoordinatorModule (copy), ReactModule (copy)
	local p5 = p4 or HoverTileCoordinatorModule.default
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: p3 (copy), p2 (copy), UseStateResult2 (copy), p5 (copy)
		if not p3 then return end
		local function checkAndUpdateState(HoveredKey) --[[ Line: 31 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: p2 (upval), UseStateResult2 (upval)
			UseStateResult2(HoveredKey ~= nil and HoveredKey == p2)
		end
		
		local HoveredKey = p5.hoveredKey
		checkAndUpdateState(HoveredKey)
		local ChangedConnection = p5.changed:connect(function(Value)
			-- upvalues: p2 (upval), UseStateResult2 (upval), checkAndUpdateState (copy)
			checkAndUpdateState(Value)
		end)
		
		return function()
			-- upvalues: ChangedConnection (ref)
			if ChangedConnection ~= nil then
				ChangedConnection:disconnect()
				ChangedConnection = nil
			end
		end
	end, { p3, p2, p5 })
	ReactModule.useEffect(function()
		-- upvalues: p3 (copy), p1 (copy), p5 (copy), p2 (copy)
		if not p3 then return end
		local List = {}
		
		if p1.current ~= nil then
			table.insert(List, p1.current.MouseLeave:Connect(function()
				-- upvalues: p5 (upval), p2 (upval)
				p5:cancelHover(p2)
			end))
			table.insert(List, p1.current.MouseEnter:Connect(function()
				-- upvalues: p5 (upval), p2 (upval)
				p5:requestHover(p2)
			end))
		end
		return function()
			-- upvalues: List (copy)
			for _, Connection in List do
				Connection:Disconnect()
			end
		end
	end, { p2, p1, p3, p5 })
	ReactModule.useEffect(function()
		-- upvalues: p2 (copy), p5 (copy)
		return function()
			-- upvalues: p2 (upval), p5 (upval)
			if p2 then
				p5:cancelHover(p2)
			end
		end
	end, { p2, p5 })
	
	return p3 and UseStateResult
end