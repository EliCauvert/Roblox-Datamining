-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local SignalsModule = require(CorePackages.Packages.Signals)
local InExperienceSideSheetModule = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local ServiceModule = require(Chrome.Service)
local ConstantsModule = require(Chrome.ChromeShared.Unibar.Constants)
local GetSideSheetVisibilityFunction = InExperienceSideSheetModule.getSideSheetVisibility
local List = {
	ConstantsModule.IN_EXPERIENCE_SHOP_ID,
	ConstantsModule.AVATAR_SWITCHER_ID
}
local v1 = nil

return function()
	-- upvalues: ServiceModule (copy), SignalsModule (copy), GetSideSheetVisibilityFunction (copy), List (copy), v1 (ref)
	local function canToggleWindow(p1): boolean --[[ Line: 27 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: ServiceModule (upval)
		local IntegrationsResultEntry = ServiceModule:integrations()[p1]
		local Components = if IntegrationsResultEntry then IntegrationsResultEntry.components else nil
		
		return Components ~= nil and Components.Window ~= nil
	end
	
	local function closeIfOpen(p1)
		-- upvalues: ServiceModule (upval), canToggleWindow (copy)
		if canToggleWindow(p1) and ServiceModule:isWindowOpen(p1) then
			ServiceModule:toggleWindow(p1)
		end
	end
	
	local Effect = SignalsModule.createEffect(function(p1)
		-- upvalues: GetSideSheetVisibilityFunction (upval), List (upval), ServiceModule (upval), canToggleWindow (copy)
		if not GetSideSheetVisibilityFunction(p1) then return end
		for _, Value in List do
			if canToggleWindow(Value) and ServiceModule:isWindowOpen(Value) then
				ServiceModule:toggleWindow(Value)
			end
		end
	end)
	local _ = nil
	
	local function v12()
		-- upvalues: v1 (upval), v12 (ref), Effect (copy)
		if v1 == v12 then
			v1 = nil
		end
		Effect()
	end
	
	v1 = v12
	
	return v12
end