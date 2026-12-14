local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Parent.React)
local ConstantsModule = require(Foundation.Constants)
local FlagsModule = require(Foundation.Utility.Flags)
local ImageModule = require(Foundation.Components.Image)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local SHADOWIMAGE = ConstantsModule.SHADOW_IMAGE
local PLUGINSHADOWSIZE = if FlagsModule.FoundationPluginShadowSize then ConstantsModule.PLUGIN_SHADOW_SIZE else ConstantsModule.SHADOW_SIZE
local Slices = {
	function(p1): UDim2
		-- upvalues: PLUGINSHADOWSIZE (copy)
		return p1 + UDim2.fromOffset(PLUGINSHADOWSIZE, PLUGINSHADOWSIZE)
	end,
	{ "Color", plainKeys = true },
	function(p1): UDim2
		-- upvalues: PLUGINSHADOWSIZE (copy)
		return p1 + UDim2.fromOffset(PLUGINSHADOWSIZE, PLUGINSHADOWSIZE)
	end,
	false
}

local function PopoverShadow(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), PopoverShadow (copy), UseTokensModule (copy), FlagsModule (copy), Slices (copy), ViewModule (copy), PLUGINSHADOWSIZE (copy), ImageModule (copy), SHADOWIMAGE (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(22, PopoverShadow)
	local UseTokensModuleResult = UseTokensModule()
	
	if FlagsModule.FoundationPluginShadowSize then
		local CgResultEntry = CgResult[11]
		
		if CgResult[10] ~= Frame.contentSize then
			CgResultEntry = Frame.contentSize.map(Frame.contentSize, Slices[1])
			CgResult[10] = Frame.contentSize
			CgResult[11] = CgResultEntry
		end
		local CgResultEntry2 = CgResult[13]
		
		if CgResult[12] ~= Frame.radiusTag then
			CgResultEntry2 = { [Frame.radiusTag] = true }
			CgResult[12] = Frame.radiusTag
			CgResult[13] = CgResultEntry2
		end
		local BlackColor3 = UseTokensModuleResult.Color.Extended.Black.Black_100.Color3
		local CgResultEntry3 = CgResult[15]
		
		if CgResult[14] ~= BlackColor3 then
			CgResultEntry3 = ReactCompilerRuntimeModule.el("UIShadow", {
				Transparency = 0.92,
				ZIndex = -1,
				Offset = UDim2.fromOffset(0, 2),
				BlurRadius = UDim.new(0, 4),
				Color = BlackColor3,
				Spread = UDim2.fromOffset(-1, -1)
			}, nil, Slices[2])
			CgResult[14] = BlackColor3
			CgResult[15] = CgResultEntry3
		end
		local CgResultEntry4 = CgResult[22]
		
		if CgResult[16] ~= Frame.ZIndex or CgResult[17] ~= Frame.position or CgResult[18] ~= Frame.testId or CgResult[19] ~= CgResultEntry or CgResult[20] ~= CgResultEntry2 or CgResult[21] ~= CgResultEntry3 then
			CgResultEntry4 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				Transparency = 1,
				Size = CgResultEntry,
				Position = Frame.position,
				ZIndex = Frame.ZIndex,
				tag = CgResultEntry2,
				testId = Frame.testId
			}, CgResultEntry3)
			local Position = Frame.position
			local TestId = Frame.testId
			CgResult[16] = Frame.ZIndex
			CgResult[17] = Position
			CgResult[18] = TestId
			CgResult[19] = CgResultEntry
			CgResult[20] = CgResultEntry2
			CgResult[21] = CgResultEntry3
			CgResult[22] = CgResultEntry4
		end
		return CgResultEntry4
	else
		local CgResultEntry1 = CgResult[2]
		
		if CgResult[1] ~= Frame.contentSize then
			CgResultEntry1 = Frame.contentSize.map(Frame.contentSize, Slices[3])
			CgResult[1] = Frame.contentSize
			CgResult[2] = CgResultEntry1
		end
		local _Rect = Rect.new(PLUGINSHADOWSIZE, PLUGINSHADOWSIZE, PLUGINSHADOWSIZE + 1, PLUGINSHADOWSIZE + 1)
		local Slice = Slices[4]
		
		if Slice == false then
			Slice = { center = _Rect }
			Slices[4] = Slice
		end
		local Black20 = UseTokensModuleResult.Color.Extended.Black.Black_20
		local JsxResult = CgResult[9]
		
		if CgResult[3] ~= Frame.AnchorPoint or CgResult[4] ~= Frame.ZIndex or CgResult[5] ~= Frame.position or CgResult[6] ~= Frame.testId or CgResult[7] ~= Black20 or CgResult[8] ~= CgResultEntry1 then
			JsxResult = ReactCompilerRuntimeModule.jsx(ImageModule, {
				AnchorPoint = Frame.AnchorPoint,
				Image = SHADOWIMAGE,
				Size = CgResultEntry1,
				Position = Frame.position,
				ZIndex = Frame.ZIndex,
				slice = Slice,
				imageStyle = Black20,
				testId = Frame.testId
			})
			local ZIndex = Frame.ZIndex
			local Position = Frame.position
			local TestId = Frame.testId
			CgResult[3] = Frame.AnchorPoint
			CgResult[4] = ZIndex
			CgResult[5] = Position
			CgResult[6] = TestId
			CgResult[7] = Black20
			CgResult[8] = CgResultEntry1
			CgResult[9] = JsxResult
		end
		return JsxResult
	end
end

return PopoverShadow