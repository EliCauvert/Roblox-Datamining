-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local SignalsModule = require(InExperienceSideSheet.Parent.Signals)
local ConstantsModule = require(InExperienceSideSheet.Common.Constants)
local FlagsModule = require(InExperienceSideSheet.Flags)
local GetSideSheetVisibilityModule = require(InExperienceSideSheet.Utils.getSideSheetVisibility)
local SideSheetLoadBehavior = ConstantsModule.SideSheetLoadBehavior
local FIntSideSheetLoadBehavior = FlagsModule.FIntSideSheetLoadBehavior
local IsFIntSideSheetLoadBehaviorMatch = FIntSideSheetLoadBehavior == SideSheetLoadBehavior.Startup
local IsFIntSideSheetLoadBehaviorMatch1 = FIntSideSheetLoadBehavior == SideSheetLoadBehavior.AfterGameLoaded
local T = {}

local function getGameLoadState()
	return {
		isLoaded = function()
			return game:IsLoaded()
		end,
		loaded = game.Loaded
	}
end

return function(Callback: () -> (), p1)
	-- upvalues: IsFIntSideSheetLoadBehaviorMatch (copy), IsFIntSideSheetLoadBehaviorMatch1 (copy), T (copy), SignalsModule (copy), GetSideSheetVisibilityModule (copy)
	local p2 = p1 or {
		isLoaded = function()
			return game:IsLoaded()
		end,
		loaded = game.Loaded
	}
	
	if IsFIntSideSheetLoadBehaviorMatch or IsFIntSideSheetLoadBehaviorMatch1 and p2.isLoaded() then
		Callback()
		
		return
	end
	local Flag = false
	local Callback1: (() -> ())? = nil
	local Connection = nil
	
	local function createOnce()
		-- upvalues: Flag (ref), T (upval), createOnce (copy), Callback1 (ref), Connection (ref), Callback (copy)
		if Flag then return end
		Flag = true
		T[createOnce] = nil
		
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
	
	T[createOnce] = true
	Callback1 = SignalsModule.createEffect(function(p3)
		-- upvalues: GetSideSheetVisibilityModule (upval), createOnce (copy)
		if GetSideSheetVisibilityModule(p3) then
			task.defer(createOnce)
		end
	end)
	
	if IsFIntSideSheetLoadBehaviorMatch1 then
		Connection = p2.loaded:Once(createOnce)
	end
end