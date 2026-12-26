-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Parent = script:FindFirstAncestor("SplitPane").Parent
local ReactModule = require(Parent.React)
local ResponsiveModule = require(Parent.Responsive)
local UseIsTvRemoteDeviceFunction = require(Parent.RoactUtils).Hooks.useIsTvRemoteDevice
local FFlagSplitPaneMicroGamepadPointerControls = require(Parent.SharedFlags).FFlagSplitPaneMicroGamepadPointerControls
local SplitPaneEducationalTourStepsModule = require(script.Parent.SplitPaneEducationalTourSteps)
local GetSplitPaneEducationalTourVideoAssetIdModule = require(script.Parent.getSplitPaneEducationalTourVideoAssetId)

local function getPreloadAssetIds(p1)
	-- upvalues: SplitPaneEducationalTourStepsModule (copy), GetSplitPaneEducationalTourVideoAssetIdModule (copy)
	local Keys = {}
	local T = {}
	
	local function add(Key) --[[ Line: 23 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: T (copy), Keys (copy)
		if not T[Key] then
			T[Key] = true
			table.insert(Keys, Key)
		end
	end
	
	for i, Value in SplitPaneEducationalTourStepsModule do
		local SplitPaneEducationalTourVideoAssetIdModule = GetSplitPaneEducationalTourVideoAssetIdModule(Value, p1, false)
		add(SplitPaneEducationalTourVideoAssetIdModule)
		if i == 1 then
			local SplitPaneEducationalTourVideoAssetIdModule1 = GetSplitPaneEducationalTourVideoAssetIdModule(Value, p1, true)
			add(SplitPaneEducationalTourVideoAssetIdModule1)
		end
	end
	return Keys
end

return function(p2, p3)
	-- upvalues: FFlagSplitPaneMicroGamepadPointerControls (copy), UseIsTvRemoteDeviceFunction (copy), ResponsiveModule (copy), ReactModule (copy), getPreloadAssetIds (copy)
	local UseIsTvRemoteDeviceResult = if FFlagSplitPaneMicroGamepadPointerControls then UseIsTvRemoteDeviceFunction() else false
	local NoUseIsTvRemoteDeviceResult: boolean = ResponsiveModule.usePreferredInput() == ResponsiveModule.Input.Directional and not UseIsTvRemoteDeviceResult
	local UseRefResult = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: p2 (copy), UseRefResult (copy), p3 (copy), getPreloadAssetIds (upval), NoUseIsTvRemoteDeviceResult (copy)
		if p2 and not UseRefResult.current then
			UseRefResult.current = true
			local p4 = p3 or game:GetService("ContentProvider")
			local PreloadAssetIds = getPreloadAssetIds(NoUseIsTvRemoteDeviceResult)
			task.spawn(function()
				-- upvalues: p4 (copy), PreloadAssetIds (copy)
				pcall(function()
					-- upvalues: p4 (upval), PreloadAssetIds (upval)
					p4:PreloadAsync(PreloadAssetIds)
				end)
			end)
		end
	end, { p2, NoUseIsTvRemoteDeviceResult, p3 })
end