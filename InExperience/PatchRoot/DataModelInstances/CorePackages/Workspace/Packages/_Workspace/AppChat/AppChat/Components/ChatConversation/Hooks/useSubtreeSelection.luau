-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local GuiService = game:GetService("GuiService")
local Parent = script:FindFirstAncestor("AppChat").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)

local function getSelectedGuiObject()
	-- upvalues: GuiService (copy)
	local Success, Result = pcall(function()
		-- upvalues: GuiService (upval)
		return GuiService.SelectedCoreObject
	end)
	
	return if Success and Result ~= nil then Result else GuiService.SelectedObject
end

local function getSelectionScope(GetResult, Object): string --[[ Line: 19 | Recovered 1 call inlined by the compiler ]]
	return if Object == nil or not Object:IsDescendantOf(game) then "none" elseif Object == GetResult then "self" elseif Object:IsDescendantOf(GetResult) then "descendant" else "none"
end

return function()
	-- upvalues: ReactModule (copy), SignalsModule (copy), GuiService (copy), getSelectionScope (copy)
	local None, None2 = ReactModule.useState("none")
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval)
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		
		return {
			get = Signal,
			set = function(p1)
				-- upvalues: Signal2 (copy)
				Signal2(p1)
			end
		}
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: SignalsModule (upval), UseMemoResult (copy), None2 (copy), GuiService (upval), getSelectionScope (upval)
		local SelectionChangedConnection = nil
		local Connection = nil
		
		local function disconnectAncestry() --[[ Line: 50 | Recovered 4 calls inlined by the compiler ]]
			-- upvalues: Connection (ref)
			if Connection then
				Connection:Disconnect()
				Connection = nil
			end
		end
		
		local function disconnectAll() --[[ Line: 57 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: Connection (ref), SelectionChangedConnection (ref), disconnectAncestry (copy)
			disconnectAncestry()
			if SelectionChangedConnection then
				SelectionChangedConnection:Disconnect()
				SelectionChangedConnection = nil
			end
		end
		
		local Effect = SignalsModule.createEffect(function(p1)
			-- upvalues: Connection (ref), SelectionChangedConnection (ref), UseMemoResult (upval), None2 (upval), GuiService (upval), disconnectAncestry (copy), disconnectAll (copy), getSelectionScope (upval)
			disconnectAll()
			local GetResult = UseMemoResult.get(p1)
			
			if not GetResult then
				None2("none")
				
				return
			end
			local function syncSelectionScope() --[[ Line: 73 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: Connection (upval), GuiService (upval), GetResult (copy), syncSelectionScope (copy), None2 (upval), disconnectAncestry (upval), getSelectionScope (upval)
				disconnectAncestry()
				local Success, Result = pcall(function()
					-- upvalues: GuiService (upval)
					return GuiService.SelectedCoreObject
				end)
				local Result1 = if Success and Result ~= nil then Result else GuiService.SelectedObject
				local SelectionScope: string = getSelectionScope(GetResult, Result1)
				
				if SelectionScope ~= "none" and Result1 ~= nil then
					Connection = Result1.AncestryChanged:Connect(syncSelectionScope)
				end
				None2(SelectionScope)
			end
			
			
			syncSelectionScope()
			SelectionChangedConnection = GetResult.SelectionChanged:Connect(syncSelectionScope)
		end)
		
		return function()
			-- upvalues: Effect (copy), Connection (ref), SelectionChangedConnection (ref), disconnectAncestry (copy), disconnectAll (copy)
			Effect()
			disconnectAll()
		end
	end, { UseMemoResult })
	
	return None, UseMemoResult.set
end