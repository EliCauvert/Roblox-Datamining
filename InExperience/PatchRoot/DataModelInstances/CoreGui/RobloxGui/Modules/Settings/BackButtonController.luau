-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local AdService = game:GetService("AdService")
local TeleportService = game:GetService("TeleportService")
local CorePackages = game:GetService("CorePackages")
local PromiseModule = require(CorePackages.Packages.Promise)
local RoactModule = require(CorePackages.Packages.Roact)
local v1 = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.Common.httpRequest)((game:GetService("HttpRbxApiService")))
local TeleportHistoryButtonsEngineFeature = game:GetEngineFeature("TeleportHistoryButtons")
local FFlagMoveTraversalButtonToSideSheet = require(CorePackages.Workspace.Packages.SharedFlags).FFlagMoveTraversalButtonToSideSheet
local RobloxTranslatorModule = require(CorePackages.Workspace.Packages.RobloxTranslator)
local GetGameNameAndDescriptionFunction = require(CorePackages.Workspace.Packages.GameDetailRodux).GetGameNameAndDescription
local Flag = false
local A = 0
local AdTeleportInfo, AdTeleportInfo2 = AdService:GetAdTeleportInfo()

if AdTeleportInfo > 0 and (AdTeleportInfo2 == 0 or AdTeleportInfo2 == game.GameId) then
	A = AdTeleportInfo
	
	if TeleportHistoryButtonsEngineFeature then
		Flag = true
	end
end
if TeleportHistoryButtonsEngineFeature and A == 0 then
	local ThirdPartyTeleportInfo, _ = TeleportService:GetThirdPartyTeleportInfo(false)
	
	if ThirdPartyTeleportInfo > 0 then
		A = ThirdPartyTeleportInfo
	end
	Flag = false
end
local function truncateWithEllipsis(Text: string, A: number): string
	return if A < #Text then string.sub(Text, 1, A - 3) .. "..." else Text
end

local Name = nil
local DeferResult = PromiseModule.defer(function(Callback: () -> ())
	-- upvalues: A (ref), GetGameNameAndDescriptionFunction (copy), v1 (copy), Name (ref), TeleportHistoryButtonsEngineFeature (copy)
	if A > 0 then
		GetGameNameAndDescriptionFunction(v1, A):andThen(function(Result)
			-- upvalues: Name (upval), TeleportHistoryButtonsEngineFeature (upval)
			Name = Result.Name
			
			if TeleportHistoryButtonsEngineFeature then
				local Name1: string = Result.Name
				Name = if #Name1 > 30 then string.sub(Name1, 1, 27) .. "..." else Name1
			end
		end):await()
		Callback()
	else
		Callback()
	end
end)
local Module = {
	getTooltipText = function()
		-- upvalues: Name (ref), RobloxTranslatorModule (copy)
		if Name == nil then
			return RobloxTranslatorModule:FormatByKey("InGame.CommonUI.Label.ReturnFallback")
		else
			return RobloxTranslatorModule:FormatByKey("InGame.CommonUI.Label.ReturnTo", { placeName = Name })
		end
	end
}

function Module.getTooltipTextTimeout()
	-- upvalues: Name (ref), PromiseModule (copy), DeferResult (copy), Module (copy)
	if Name == nil then
		PromiseModule.any({ DeferResult, PromiseModule.delay(1) }):await()
	end
	return Module.getTooltipText()
end

if FFlagMoveTraversalButtonToSideSheet then
	function Module.onTooltipTextReady(p1)
		-- upvalues: DeferResult (copy)
		DeferResult:andThen(p1)
	end
end
function Module.getMenuText()
	-- upvalues: RoactModule (copy), Module (copy), Name (ref), DeferResult (copy)
	local Binding, Binding2 = RoactModule.createBinding(Module.getTooltipText())
	
	if Name == nil then
		pcall(function()
			-- upvalues: DeferResult (upval), Binding2 (copy), Module (upval)
			DeferResult:andThen(function()
				-- upvalues: Binding2 (upval), Module (upval)
				Binding2(Module.getTooltipText())
			end)
		end)
	end
	return Binding
end

function Module.initiateBackButtonTeleport(AdTeleportMethod)
	-- upvalues: TeleportHistoryButtonsEngineFeature (copy), Flag (ref), AdService (copy), TeleportService (copy)
	if TeleportHistoryButtonsEngineFeature then
		if Flag then
			AdService:ReturnToPublisherExperience(AdTeleportMethod)
		else
			TeleportService:TeleportTrustedBackForth(false)
		end
	end
	AdService:ReturnToPublisherExperience(AdTeleportMethod)
end

function Module.hasReturnUniverse(): boolean
	-- upvalues: A (ref)
	return A > 0
end

return Module