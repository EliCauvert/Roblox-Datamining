local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ImageModule = require(Foundation.Components.Image)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = { testId = "--foundation-circular-progress-bar" }
local list = {
	{
		tag = "position-top-left clip",
		Size = UDim2.fromScale(0.5, 1)
	},
	function(p1: number): number
		return (math.clamp(p1 * 360, 180, 360))
	end,
	{
		tag = "position-top-center clip",
		Size = UDim2.fromScale(0.5, 1)
	},
	function(p1: number): number
		return (math.clamp(p1 * 360, 0, 180))
	end
}

local function CircularProgressBar(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), CircularProgressBar (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), WithCommonPropsModule (copy), list (copy), ImageModule (copy), ReactModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(31, CircularProgressBar)
	local CgResultEntry = CgResult[4]
	
	if CgResult[3] ~= p1 then
		CgResultEntry = WithDefaultsModule(p1, config)
		CgResult[3] = p1
		CgResult[4] = CgResultEntry
	end
	local UseTokensModuleResult = UseTokensModule()
	local Transparency = UseTokensModuleResult.Color.Content.Emphasis.Transparency
	local Transparency1 = UseTokensModuleResult.Color.Content.Muted.Transparency
	local CgResultEntry1 = CgResult[7]
	
	if CgResult[5] ~= Transparency or CgResult[6] ~= Transparency1 then
		CgResultEntry1 = NumberSequence.new({
			NumberSequenceKeypoint.new(0, UseTokensModuleResult.Color.Content.Emphasis.Transparency),
			NumberSequenceKeypoint.new(0.4999, UseTokensModuleResult.Color.Content.Emphasis.Transparency),
			NumberSequenceKeypoint.new(0.5, UseTokensModuleResult.Color.Content.Muted.Transparency),
			NumberSequenceKeypoint.new(1, UseTokensModuleResult.Color.Content.Muted.Transparency)
		})
		CgResult[5] = Transparency
		CgResult[6] = Transparency1
		CgResult[7] = CgResultEntry1
	end
	local EmphasisColor3 = UseTokensModuleResult.Color.Content.Emphasis.Color3
	local MutedColor3 = UseTokensModuleResult.Color.Content.Muted.Color3
	local CgResultEntry3 = CgResult[10]
	
	if CgResult[8] ~= EmphasisColor3 or CgResult[9] ~= MutedColor3 then
		CgResultEntry3 = ColorSequence.new({
			ColorSequenceKeypoint.new(0, UseTokensModuleResult.Color.Content.Emphasis.Color3),
			ColorSequenceKeypoint.new(0.4999, UseTokensModuleResult.Color.Content.Emphasis.Color3),
			ColorSequenceKeypoint.new(0.5, UseTokensModuleResult.Color.Content.Muted.Color3),
			ColorSequenceKeypoint.new(1, UseTokensModuleResult.Color.Content.Muted.Color3)
		})
		CgResult[8] = EmphasisColor3
		CgResult[9] = MutedColor3
		CgResult[10] = CgResultEntry3
	end
	local CgResultEntry4 = CgResult[13]
	
	if CgResult[11] ~= Ref or CgResult[12] ~= CgResultEntry then
		CgResultEntry4 = WithCommonPropsModule(CgResultEntry, { tag = "size-full-full", ref = Ref })
		CgResult[11] = Ref
		CgResult[12] = CgResultEntry
		CgResult[13] = CgResultEntry4
	end
	local Text = ("" .. tostring(CgResultEntry.testId)) .. "--left-gradient"
	local Progress = CgResultEntry.progress
	local CgResultEntry5 = CgResult[15]
	
	if CgResult[14] ~= Progress then
		CgResultEntry5 = Progress.map(Progress, list[2])
		CgResult[14] = Progress
		CgResult[15] = CgResultEntry5
	end
	local IsNotCgResultEntryMatch = CgResult[1] ~= CgResultEntry1
	local IsNotCgResultEntryMatch1 = CgResult[2] ~= CgResultEntry3
	local _ = CgResult[18]
	local _ = CgResult[19]
	local Element = CgResult[20]
	
	if IsNotCgResultEntryMatch or IsNotCgResultEntryMatch1 or CgResult[16] ~= Text or CgResult[17] ~= CgResultEntry5 then
		local UIGradient = ReactCompilerRuntimeModule.el("UIGradient", {
			Transparency = CgResultEntry1,
			Color = CgResultEntry3,
			Rotation = CgResultEntry5
		}, nil, ReactCompilerRuntimeModule.PK)
		local JsxResult = ReactCompilerRuntimeModule.jsx(ImageModule, {
			Image = "rbxasset://textures/ui/Controls/RadialFill.png",
			tag = "position-top-left content-emphasis",
			Size = UDim2.fromScale(2, 1),
			testId = Text
		}, { Gradient = UIGradient })
		Element = ReactModule.createElement(ViewModule, list[1], { Image = JsxResult })
		CgResult[16] = Text
		CgResult[17] = CgResultEntry5
		CgResult[18] = UIGradient
		CgResult[19] = JsxResult
		CgResult[20] = Element
	end
	local Text1 = ("" .. tostring(CgResultEntry.testId)) .. "--right-gradient"
	local Progress1 = CgResultEntry.progress
	local MapResult = CgResult[22]
	
	if CgResult[21] ~= Progress1 then
		MapResult = Progress1.map(Progress1, list[4])
		CgResult[21] = Progress1
		CgResult[22] = MapResult
	end
	local _ = CgResult[25]
	local _ = CgResult[26]
	local CgResultEntry6 = CgResult[27]
	
	if IsNotCgResultEntryMatch or IsNotCgResultEntryMatch1 or CgResult[23] ~= Text1 or CgResult[24] ~= MapResult then
		local UIGradient = ReactCompilerRuntimeModule.el("UIGradient", {
			Transparency = CgResultEntry1,
			Color = CgResultEntry3,
			Rotation = MapResult
		}, nil, ReactCompilerRuntimeModule.PK)
		local JsxResult = ReactCompilerRuntimeModule.jsx(ImageModule, {
			Image = "rbxasset://textures/ui/Controls/RadialFill.png",
			tag = "content-emphasis",
			Size = UDim2.fromScale(2, 1),
			Position = UDim2.fromScale(-1, 0),
			testId = Text1
		}, { Gradient = UIGradient })
		CgResultEntry6 = ReactModule.createElement(ViewModule, list[3], { Image = JsxResult })
		CgResult[23] = Text1
		CgResult[24] = MapResult
		CgResult[25] = UIGradient
		CgResult[26] = JsxResult
		CgResult[27] = CgResultEntry6
	end
	if IsNotCgResultEntryMatch then
		CgResult[1] = CgResultEntry1
	end
	if IsNotCgResultEntryMatch1 then
		CgResult[2] = CgResultEntry3
	end
	local CgResultEntry2 = CgResult[31]
	
	if CgResult[28] ~= CgResultEntry4 or CgResult[29] ~= Element or CgResult[30] ~= CgResultEntry6 then
		CgResultEntry2 = ReactModule.createElement(ViewModule, CgResultEntry4, { LeftGradient = Element, RightGradient = CgResultEntry6 })
		CgResult[28] = CgResultEntry4
		CgResult[29] = Element
		CgResult[30] = CgResultEntry6
		CgResult[31] = CgResultEntry2
	end
	return CgResultEntry2
end

return ReactModule.memo(ReactModule.forwardRef(CircularProgressBar))