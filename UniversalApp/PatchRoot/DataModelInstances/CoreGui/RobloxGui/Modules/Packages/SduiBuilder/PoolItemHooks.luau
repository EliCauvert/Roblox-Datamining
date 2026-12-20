local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local RunAppSduiInstallerOnceFunction = require(SduiBuilder.AppSduiInstaller).runAppSduiInstallerOnce
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local SduiParseHelpersModule = require(SduiBuilder.SduiParseHelpers)
local SduiBuilderPoolItemHookRegistry = require(SduiBuilder.Parent.Data.hostScopedRegistry)("SduiBuilder.poolItemHookRegistry", function(Callback, _)
	return Callback()
end)

local function _(Name, p1, p2)
	-- upvalues: SduiLoggerModule (copy), SduiErrorsModule (copy), SduiParseHelpersModule (copy)
	SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.CodeError, {
		name = Name,
		message = SduiParseHelpersModule.stringifyValue(p1)
	}, p2)
end

return {
	getPoolItemHooks = SduiBuilderPoolItemHookRegistry,
	listHooks = function()
		-- upvalues: RunAppSduiInstallerOnceFunction (copy), SduiBuilderPoolItemHookRegistry (copy)
		RunAppSduiInstallerOnceFunction()
		local SduiBuilderPoolItemHookRegistryResult = SduiBuilderPoolItemHookRegistry()
		local GetResults = {}
		
		for _, value in SduiBuilderPoolItemHookRegistryResult.keys() do
			local GetResult = SduiBuilderPoolItemHookRegistryResult.get(value)
			
			if GetResult ~= nil then
				table.insert(GetResults, GetResult)
			end
		end
		return GetResults
	end,
	track = function(List, p1, p2)
		local OnNormalizeResult = nil
		for _, value in List do
			OnNormalizeResult = value.onNormalize(p1, p2)
			
			if OnNormalizeResult ~= nil then
				return OnNormalizeResult, value
			end
		end
		return p1, nil
	end,
	notifyPlaced = function(p3, List, p4: number, p5)
		-- upvalues: SduiLoggerModule (copy), SduiErrorsModule (copy), SduiParseHelpersModule (copy)
		if p3 == nil then return end
		for i, value in List do
			local RealIndex = value.realIndex
			local v1 = if RealIndex == nil then nil else p3[RealIndex]
			local OnPlaced = if v1 == nil then nil else v1.onPlaced
			local Item = value.item
			local v2: boolean = v1 == nil or OnPlaced == nil or Item == nil
			local Result = nil
			
			if not v2 then
				local Success
				Success, Result = pcall(OnPlaced, Item, { gridRow = math.ceil(i / p4), gridCol = (i - 1) % p4 + 1 }, p5)
				v2 = Success
			end
			if not v2 then
				SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.CodeError, {
					name = `{v1.name}Placed`,
					message = SduiParseHelpersModule.stringifyValue(Result)
				}, p5)
			end
		end
	end,
	notifySkipped = function(p6, p7, p8, p9)
		-- upvalues: SduiLoggerModule (copy), SduiErrorsModule (copy), SduiParseHelpersModule (copy)
		local v3 = if p6 == nil then nil else p6[p7]
		local OnSkipped = if v3 == nil then nil else v3.onSkipped
		
		if v3 ~= nil and OnSkipped ~= nil and p8 ~= nil then
			local Success, Result = pcall(OnSkipped, p8, p9)
			
			if not Success then
				SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.CodeError, {
					name = `{v3.name}Skipped`,
					message = SduiParseHelpersModule.stringifyValue(Result)
				}, p9)
			end
		end
	end
}