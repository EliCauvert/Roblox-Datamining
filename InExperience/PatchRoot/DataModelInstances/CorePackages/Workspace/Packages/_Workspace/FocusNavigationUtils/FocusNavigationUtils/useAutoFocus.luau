-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local Parent = script:FindFirstAncestor("FocusNavigationUtils").Parent
local ReactModule = require(Parent.React)
local FocusNavigationContext = require(Parent.ReactFocusNavigation).FocusNavigationContext

local function v5(Delay, Ancestors, UseContextResult)
	-- upvalues: GuiService (copy), CoreGui (copy)
	local Flag = #Ancestors == 0
	local Connections = {}
	local DelayedThreads = {}
	
	local function disconnect() --[[ Line: 22 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Flag (ref), Connections (copy)
		if not Flag then
			Flag = true
			
			for _, Connection in Connections do
				Connection:Disconnect()
			end
		end
	end
	
	local function onFocusChange(_, _, p1)
		-- upvalues: Flag (ref), Connections (copy)
		if p1 and not Flag then
			Flag = true
			
			for _, Connection in Connections do
				Connection:Disconnect()
			end
		end
	end
	
	local function focus(A)
		-- upvalues: Delay (copy), Flag (ref), GuiService (upval), Ancestors (copy), Connections (copy), CoreGui (upval), UseContextResult (copy), focus (copy), DelayedThreads (copy), disconnect (copy)
		table.insert(DelayedThreads, (task.delay(Delay, function()
			-- upvalues: Flag (upval), GuiService (upval), Ancestors (upval), Connections (upval), A (copy), CoreGui (upval), UseContextResult (upval), focus (upval), disconnect (upval)
			if not Flag then
				local SelectedCoreObject = GuiService.SelectedCoreObject
				
				if SelectedCoreObject then
					for _, Ancestor1 in Ancestors do
						if SelectedCoreObject == Ancestor1 or SelectedCoreObject:IsDescendantOf(Ancestor1) then
							disconnect()
							return
						end
					end
				end
				local Ancestor = Ancestors[A]
				
				if Ancestor and Ancestor:IsDescendantOf(CoreGui) then
					UseContextResult:focusGuiObject(Ancestor, false)
				end
				focus(if #Ancestors < A then 1 else A % #Ancestors + 1)
			end
		end)))
	end
	
	for _, Ancestor in Ancestors do
		table.insert(Connections, Ancestor.SelectionChanged:Connect(onFocusChange))
	end
	local A = 1
	table.insert(DelayedThreads, (task.delay(Delay, function()
		-- upvalues: Flag (ref), GuiService (upval), Ancestors (copy), Connections (copy), A (copy), CoreGui (upval), UseContextResult (copy), focus (copy)
		if not Flag then
			local SelectedCoreObject = GuiService.SelectedCoreObject
			
			if SelectedCoreObject then
				for _, Ancestor1 in Ancestors do
					if SelectedCoreObject == Ancestor1 or SelectedCoreObject:IsDescendantOf(Ancestor1) then
						disconnect()
						return
					end
				end
			end
			local Ancestor = Ancestors[A]
			
			if Ancestor and Ancestor:IsDescendantOf(CoreGui) then
				UseContextResult:focusGuiObject(Ancestor, false)
			end
			focus(if #Ancestors < A then 1 else A % #Ancestors + 1)
		end
	end)))
	
	return {
		cancel = function()
			-- upvalues: DelayedThreads (copy), Flag (ref), Connections (copy), disconnect (copy)
			for _, DelayedThread in DelayedThreads do
				task.cancel(DelayedThread)
			end
			table.clear(DelayedThreads)
			disconnect()
		end
	}
end

return function(p2, Delay)
	-- upvalues: ReactModule (copy), FocusNavigationContext (copy), v5 (copy)
	local UseContextResult = ReactModule.useContext(FocusNavigationContext)
	
	return ReactModule.useCallback(function()
		-- upvalues: UseContextResult (copy), v5 (upval), Delay (copy), p2 (copy)
		return if UseContextResult then v5(Delay, p2, UseContextResult) else nil
	end, { UseContextResult, p2, Delay })
end