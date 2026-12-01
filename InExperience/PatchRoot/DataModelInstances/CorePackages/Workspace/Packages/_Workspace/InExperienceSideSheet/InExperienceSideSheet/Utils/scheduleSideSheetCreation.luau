local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local SignalsModule = require(InExperienceSideSheet.Parent.Signals)
local FlagsModule = require(InExperienceSideSheet.Flags)
local GetSideSheetVisibilityModule = require(InExperienceSideSheet.Utils.getSideSheetVisibility)
local SideSheetLoadBehavior = require(InExperienceSideSheet.Common.Constants).SideSheetLoadBehavior
local FIntSideSheetLoadBehavior = FlagsModule.FIntSideSheetLoadBehavior
local IsFIntSideSheetLoadBehaviorMatch = FIntSideSheetLoadBehavior == SideSheetLoadBehavior.Startup
local IsFIntSideSheetLoadBehaviorMatch1 = FIntSideSheetLoadBehavior == SideSheetLoadBehavior.AfterGameLoaded
local t = {}

local function _()
	return {
		isLoaded = function()
			return game:IsLoaded()
		end,
		loaded = game.Loaded
	}
end

return function(Callback: () -> (), p1)
	-- upvalues: IsFIntSideSheetLoadBehaviorMatch (copy), IsFIntSideSheetLoadBehaviorMatch1 (copy), t (copy), SignalsModule (copy), GetSideSheetVisibilityModule (copy)
	local P0 = p1 or {
		isLoaded = function()
			return game:IsLoaded()
		end,
		loaded = game.Loaded
	}
	
	if IsFIntSideSheetLoadBehaviorMatch or IsFIntSideSheetLoadBehaviorMatch1 and P0.isLoaded() then
		Callback()
		
		return
	end
	local Flag = false
	local Callback1: (() -> ())? = nil
	local Connection = nil
	
	local function createOnce()
		-- upvalues: Flag (ref), t (upval), createOnce (copy), Callback1 (ref), Connection (ref), Callback (copy)
		if Flag then return end
		Flag = true
		t[createOnce] = nil
		
		if Callback1 then
			Callback1()
			Callback1 = nil
		end
		if Connection then
			Connection:Disconnect()
			Connection = nil
		end
		Callback()
	end
	
	t[createOnce] = true
	Callback1 = SignalsModule.createEffect(function(p2)
		-- upvalues: GetSideSheetVisibilityModule (upval), createOnce (copy)
		if GetSideSheetVisibilityModule(p2) then
			task.defer(createOnce)
		end
	end)
	
	if IsFIntSideSheetLoadBehaviorMatch1 then
		Connection = P0.loaded:Once(createOnce)
	end
end