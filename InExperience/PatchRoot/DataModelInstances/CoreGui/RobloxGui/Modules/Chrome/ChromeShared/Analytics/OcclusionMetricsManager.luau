-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local ReactModule = require(CorePackages.Packages.React)
local RoactUtilsModule = require(CorePackages.Workspace.Packages.RoactUtils)
local SignalsModule = require(CorePackages.Packages.Signals)
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local ConstantsModule = require(script:FindFirstAncestor("ChromeShared").Unibar.Constants)
local CoreGuiCommonModule = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local FFlagTopBarSignalizeKeepOutAreas = CoreGuiCommonModule.Flags.FFlagTopBarSignalizeKeepOutAreas
local FIntLuaUIOcclusionMetricsReportingPeriodSeconds = require(CorePackages.Workspace.Packages.SharedFlags).GetFIntLuaUIOcclusionMetricsReportingPeriodSeconds()
local GuiServiceSendUIOcclusionMetricsForQueryRegionEngineFeature = game:GetEngineFeature("GuiServiceSendUIOcclusionMetricsForQueryRegion")

local function convertCoreUIPointToHardwareSafeAreaPoint(Position) --[[ Line: 28 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: GuiService (copy)
	return Position + GuiService:GetGuiInset()
end

local function vector2ToUDim2(Vector): UDim2
	return UDim2.fromOffset(Vector.X, Vector.Y)
end

local function reportOcclusionMetrics(Current) --[[ Line: 37 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GuiService (copy), convertCoreUIPointToHardwareSafeAreaPoint (copy)
	local ConvertCoreUIPointToHardwareSafeAreaPointResult = convertCoreUIPointToHardwareSafeAreaPoint(Current.position)
	local Size = Current.size
	GuiService:SendUIOcclusionMetricsForQueryRegion(UDim2.fromOffset(ConvertCoreUIPointToHardwareSafeAreaPointResult.X, ConvertCoreUIPointToHardwareSafeAreaPointResult.Y), UDim2.fromOffset(Size.X, Size.Y), "currentSizeTR")
end

return function()
	-- upvalues: GuiServiceSendUIOcclusionMetricsForQueryRegionEngineFeature (copy), ReactModule (copy), ConstantsModule (copy), FFlagTopBarSignalizeKeepOutAreas (copy), CoreGuiCommonModule (copy), SignalsModule (copy), UseSelectorFunction (copy), GuiService (copy), FIntLuaUIOcclusionMetricsReportingPeriodSeconds (copy), convertCoreUIPointToHardwareSafeAreaPoint (copy), reportOcclusionMetrics (copy)
	if not GuiServiceSendUIOcclusionMetricsForQueryRegionEngineFeature then return end
	local Callback = nil
	local UseRefResult = ReactModule.useRef({
		id = ConstantsModule.UNIBAR_KEEP_OUT_AREA_ID,
		position = Vector2.new(),
		size = Vector2.new()
	})
	
	if FFlagTopBarSignalizeKeepOutAreas then
		local KeepOutAreasStore = CoreGuiCommonModule.Stores.GetKeepOutAreasStore(false)
		Callback = SignalsModule.createEffect(function(_)
			-- upvalues: UseRefResult (copy), KeepOutAreasStore (copy), ConstantsModule (upval)
			UseRefResult.current = KeepOutAreasStore.getKeepOutAreas(false)[ConstantsModule.UNIBAR_KEEP_OUT_AREA_ID]
		end)
	else
		local UseSelectorResult = UseSelectorFunction(function(p1)
			-- upvalues: ConstantsModule (upval)
			return p1.displayOptions.keepOutAreas[ConstantsModule.UNIBAR_KEEP_OUT_AREA_ID]
		end)
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult (copy), UseSelectorResult (copy)
			UseRefResult.current = UseSelectorResult
		end, { UseSelectorResult })
	end
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), GuiService (upval), FIntLuaUIOcclusionMetricsReportingPeriodSeconds (upval), FFlagTopBarSignalizeKeepOutAreas (upval), Callback (ref), convertCoreUIPointToHardwareSafeAreaPoint (upval), reportOcclusionMetrics (upval)
		local SpawnedThread = task.spawn(function()
			-- upvalues: UseRefResult (upval), GuiService (upval), FIntLuaUIOcclusionMetricsReportingPeriodSeconds (upval), convertCoreUIPointToHardwareSafeAreaPoint (upval), reportOcclusionMetrics (upval)
			while true do
				if UseRefResult.current then
					local Current = UseRefResult.current
					reportOcclusionMetrics(Current)
				end
				task.wait(FIntLuaUIOcclusionMetricsReportingPeriodSeconds)
			end
		end)
		
		return function()
			-- upvalues: SpawnedThread (copy), FFlagTopBarSignalizeKeepOutAreas (upval), Callback (upval)
			task.cancel(SpawnedThread)
			
			if FFlagTopBarSignalizeKeepOutAreas then
				Callback()
			end
		end
	end, {})
end