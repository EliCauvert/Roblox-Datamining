-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local AppStorageService = game:GetService("AppStorageService")
local Parent = script.Parent.Parent
local RoactUtilsModule = require(Parent.Parent.RoactUtils)
local ConstantsModule = require(Parent.Constants)
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector

local function v4()
	-- upvalues: AppStorageService (copy), ConstantsModule (copy)
	pcall(function()
		-- upvalues: AppStorageService (upval), ConstantsModule (upval)
		AppStorageService:SetItem(ConstantsModule.LastFlashOccurrenceTsLocalStorageKey, (tostring(DateTime.now().UnixTimestampMillis)))
		AppStorageService:Flush()
	end)
end

return function(p1)
	-- upvalues: AppStorageService (copy), UseSelectorFunction (copy), ConstantsModule (copy), v4 (copy)
	local AppStorageService1 = if p1 then p1 else AppStorageService
	
	if not UseSelectorFunction(function(p2)
		-- upvalues: ConstantsModule (upval)
		return p2[ConstantsModule.RoduxKey].IsOverlayFlashActive
	end) then
		return false, v4
	end
	local Success, Result = pcall(function()
		-- upvalues: AppStorageService1 (copy), ConstantsModule (upval)
		return AppStorageService1:GetItem(ConstantsModule.LastFlashOccurrenceTsLocalStorageKey)
	end)
	
	if not Success then
		return false, v4
	end
	local Number: number? = tonumber(Result)
	
	if Number == nil then
		return false, v4
	end
	assert(Number ~= nil, "lastFlashOccurrenceTs cannot be nil")
	
	if DateTime.now().UnixTimestampMillis - Number < 500 then
		return false, v4
	else
		return true, v4
	end
end