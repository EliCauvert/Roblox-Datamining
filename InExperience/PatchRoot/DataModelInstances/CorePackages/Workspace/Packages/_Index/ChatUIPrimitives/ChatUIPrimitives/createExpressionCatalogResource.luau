-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local SignalsModule = require(ChatUIPrimitives.Parent.Signals)
local _ = require(ChatUIPrimitives.UniversalMessage.Types)
local CreateSignalFunction = SignalsModule.createSignal
local List = {}

local function createExpressionCatalogResource(p1)
	-- upvalues: CreateSignalFunction (copy), List (copy)
	local GameSettings = UserSettings().GameSettings
	local Signal, Signal2 = CreateSignalFunction(nil)
	local Count = 0
	local Connections = {}
	local Count1 = 0
	
	local function refresh()
		-- upvalues: Count1 (ref), p1 (copy), Signal2 (copy)
		Count1 += 1
		local Count: number = Count1
		task.spawn(function()
			-- upvalues: p1 (upval), Count (copy), Count1 (upval), Signal2 (upval)
			local Success, Result = pcall(p1)
			
			if Count == Count1 and Success then
				Signal2(Result)
			end
		end)
	end
	
	return {
		getCatalog = Signal,
		acquire = function()
			-- upvalues: Count (ref), Count1 (ref), p1 (copy), Signal2 (copy), List (upval), refresh (copy), Connections (copy), GameSettings (copy)
			Count += 1
			
			if not (Count > 1) then
				Count1 += 1
				local Count2: number = Count1
				task.spawn(function()
					-- upvalues: p1 (upval), Count2 (copy), Count1 (upval), Signal2 (upval)
					local Success, Result = pcall(p1)
					
					if Count2 == Count1 and Success then
						Signal2(Result)
					end
				end)
				table.insert(List, refresh)
				table.insert(Connections, GameSettings:GetPropertyChangedSignal("ChatTranslationLocale"):Connect(refresh))
				table.insert(Connections, GameSettings:GetPropertyChangedSignal("ChatTranslationEnabled"):Connect(refresh))
			end
		end,
		release = function()
			-- upvalues: Count (ref), Connections (copy), List (upval), refresh (copy), Count1 (ref)
			if Count == 0 then return end
			Count -= 1
			
			if Count > 0 then return end
			for _, Connection in Connections do
				Connection:Disconnect()
			end
			table.clear(Connections)
			local FoundIndex: number? = table.find(List, refresh)
			
			if FoundIndex ~= nil then
				table.remove(List, FoundIndex)
			end
			Count1 += 1
		end
	}
end

return (setmetatable({
	_notifySettingsChangedForTesting = function()
		-- upvalues: List (copy)
		for _, Value in table.clone(List) do
			Value()
		end
	end
}, {
	__call = function(_, p2)
		-- upvalues: createExpressionCatalogResource (copy)
		return (createExpressionCatalogResource(p2))
	end
}))