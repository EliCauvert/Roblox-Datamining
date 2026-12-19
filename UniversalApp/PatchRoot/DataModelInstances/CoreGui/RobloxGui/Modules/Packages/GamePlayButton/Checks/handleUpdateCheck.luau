local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local IsEngineFeatureEnabledFunction = require(Parent.EngineSignals.engineMembers).isEngineFeatureEnabled
local PromiseModule = require(Parent.Promise)
local StubSurfacesModule = require(GamePlayButton.stubSurfaces)

local function _(AppUpdateStatus): boolean
	return AppUpdateStatus == Enum.AppUpdateStatus.Available or (AppUpdateStatus == Enum.AppUpdateStatus.AvailableBoundChannel or AppUpdateStatus == Enum.AppUpdateStatus.AvailableBetaProgram)
end

local _ = function(AppUpdateService)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.new(function(Callback1, Callback: (any) -> ())
		-- upvalues: AppUpdateService (copy)
		local Success, Result = pcall(function()
			-- upvalues: AppUpdateService (upval), Callback1 (copy)
			AppUpdateService:CheckForUpdate(function(p1)
				-- upvalues: Callback1 (upval)
				Callback1(p1)
			end)
		end)
		
		if not Success then
			Callback(Result)
		end
	end)
end

return {
	name = "HandleUpdate",
	applies = function(p1): boolean
		return p1.source ~= "action"
	end,
	run = function()
		-- upvalues: IsEngineFeatureEnabledFunction (copy), PromiseModule (copy), StubSurfacesModule (copy), Parent (copy)
		local AppUpdateService = game:GetService("AppUpdateService")
		
		return if IsEngineFeatureEnabledFunction("CanPerformBinaryUpdateEnabled") and not AppUpdateService:CanPerformBinaryUpdate() then "continue" else PromiseModule.new(function(Callback1, Callback: (any) -> ())
			-- upvalues: AppUpdateService (copy)
			local Success, Result = pcall(function()
				-- upvalues: AppUpdateService (upval), Callback1 (copy)
				AppUpdateService:CheckForUpdate(function(p1)
					-- upvalues: Callback1 (upval)
					Callback1(p1)
				end)
			end)
			
			if not Success then
				Callback(Result)
			end
		end):andThen(function(Result): string
			-- upvalues: StubSurfacesModule (upval)
			if Result == Enum.AppUpdateStatus.Available or (Result == Enum.AppUpdateStatus.AvailableBoundChannel or Result == Enum.AppUpdateStatus.AvailableBetaProgram) then
				StubSurfacesModule.open("UpdateRequiredPrompt")
				
				return "stop"
			else
				return "continue"
			end
		end, function(): string
			-- upvalues: Parent (upval)
			local RuntimeHost = require(Parent.Host.RuntimeHost).getRuntimeHost()
			local v1 = require(Parent.HttpClient.networkingErrorSnackbar)(nil)
			
			if v1 ~= nil then
				RuntimeHost.showSnackbar(v1)
			end
			return "stop"
		end)
	end
}