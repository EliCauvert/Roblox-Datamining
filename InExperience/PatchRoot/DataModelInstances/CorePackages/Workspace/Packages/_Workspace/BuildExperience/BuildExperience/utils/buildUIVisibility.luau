-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local FFlagReportBuildUIVisibilityModule = require(script:FindFirstAncestor("BuildExperience").Flags.FFlagReportBuildUIVisibility)
local SSMetabuiLuaEngineFeature = game:GetEngineFeature("SSMetabuiLua")

local function getSafetyService()
	local Success, Result = pcall(function()
		return game:GetService("SafetyService")
	end)
	
	return if Success then Result else nil
end

local function createBuildUIVisibility(SafetyService)
	local Count = 0
	
	return {
		acquire = function()
			-- upvalues: Count (ref), SafetyService (copy)
			Count += 1
			
			if Count == 1 and SafetyService ~= nil then
				pcall(function()
					-- upvalues: SafetyService (upval)
					SafetyService:ReportBuildUIOpen()
				end)
			end
		end,
		release = function()
			-- upvalues: Count (ref), SafetyService (copy)
			if Count == 0 then return end
			Count -= 1
			
			if Count == 0 and SafetyService ~= nil then
				pcall(function()
					-- upvalues: SafetyService (upval)
					SafetyService:ReportBuildUIClose()
				end)
			end
		end,
		getOpenPanelCountForTests = function()
			-- upvalues: Count (ref)
			return Count
		end
	}
end
local v1 = nil

if FFlagReportBuildUIVisibilityModule and SSMetabuiLuaEngineFeature then
	local Success, Result = pcall(function()
		return game:GetService("SafetyService")
	end)
	v1 = if Success then Result else nil
else
	v1 = nil
end
local BuildUIVisibility = createBuildUIVisibility(v1)

return {
	acquire = BuildUIVisibility.acquire,
	release = BuildUIVisibility.release,
	getOpenPanelCountForTests = BuildUIVisibility.getOpenPanelCountForTests,
	createForTests = createBuildUIVisibility
}