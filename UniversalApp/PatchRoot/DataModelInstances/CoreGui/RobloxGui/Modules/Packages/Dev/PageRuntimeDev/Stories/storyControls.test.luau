local JestGlobalsModule = require(script:FindFirstAncestor("PageRuntimeDev").Parent.Parent.Dev.JestGlobals)
local ConstantGetterModule = require(script.Parent.Parent.constantGetter)
local StoryControlsModule = require(script.Parent.storyControls)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Count = 0

local function sample()
	-- upvalues: Count (ref), ConstantGetterModule (copy)
	Count += 1
	
	return {
		title = ConstantGetterModule("Song"),
		tile = ConstantGetterModule({
			isContained = false,
			content = { title = "Tile", lines = 1 }
		}),
		isWide = ConstantGetterModule(false),
		meta = { badge = "new" },
		onTap = function() end
	}
end

local config = {
	Zebra = function(p1)
		-- upvalues: ConstantGetterModule (copy)
		p1.title = ConstantGetterModule("Variant title")
		p1.isWide = ConstantGetterModule(true)
	end,
	Alpha = function(p1)
		-- upvalues: ConstantGetterModule (copy)
		p1.tile = ConstantGetterModule({
			isContained = true,
			content = { title = "Variant tile", lines = 2 }
		})
	end
}
DescribeFunction("storyControls", function()
	-- upvalues: ItFunction (copy), StoryControlsModule (copy), sample (copy), config (copy), ExpectFunction (copy), ConstantGetterModule (copy), Count (ref)
	ItFunction("derives a variant dropdown, a width and one control per plain scalar, nested ones by dotted path", function()
		-- upvalues: StoryControlsModule (upval), sample (upval), config (upval), ExpectFunction (upval)
		ExpectFunction(StoryControlsModule(sample, config).controls).toEqual({
			variant = { "Sample", "Alpha", "Zebra" },
			containerWidth = 360,
			title = "Song",
			isWide = false,
			["tile.content.title"] = "Tile",
			["tile.content.lines"] = 1,
			["tile.isContained"] = false,
			["meta.badge"] = "new"
		})
	end)
	ItFunction("takes the width control from the sample's own containerWidth", function()
		-- upvalues: StoryControlsModule (upval), ConstantGetterModule (upval), ExpectFunction (upval)
		local StoryControlsModuleResult = StoryControlsModule(function()
			-- upvalues: ConstantGetterModule (upval)
			return { containerWidth = ConstantGetterModule(500) }
		end, nil)
		ExpectFunction(StoryControlsModuleResult.controls).toEqual({ containerWidth = 500, variant = { "Sample" } })
		ExpectFunction(StoryControlsModuleResult.apply({ containerWidth = 320 }).containerWidth).toBe(320)
		ExpectFunction(StoryControlsModuleResult.apply({ containerWidth = 320 }).viewModel.containerWidth(false)).toBe(320)
	end)
	ItFunction("applies the sample, then the chosen variant, then edited scalar controls", function()
		-- upvalues: StoryControlsModule (upval), sample (upval), config (upval), ExpectFunction (upval)
		local StoryControlsModuleResult = StoryControlsModule(sample, config)
		local ApplyResult = StoryControlsModuleResult.apply({ variant = "Sample" })
		ExpectFunction(ApplyResult.viewModel.title(false)).toBe("Song")
		ExpectFunction(ApplyResult.variant).toBe("Sample")
		local Song = StoryControlsModuleResult.apply({
			variant = "Zebra",
			title = "Song",
			isWide = false,
			["tile.content.lines"] = 1
		})
		ExpectFunction(Song.viewModel.title(false)).toBe("Variant title")
		ExpectFunction(Song.viewModel.isWide(false)).toBe(true)
		local Edited = StoryControlsModuleResult.apply({ variant = "Zebra", title = "Edited" })
		ExpectFunction(Edited.viewModel.title(false)).toBe("Edited")
		ExpectFunction(Edited.viewModel.isWide(false)).toBe(true)
		local ApplyResult1 = StoryControlsModuleResult.apply({
			variant = "Alpha",
			["tile.content.lines"] = 5,
			["meta.badge"] = "hot"
		})
		local TileResult = ApplyResult1.viewModel.tile(false)
		ExpectFunction(TileResult.content.lines).toBe(5)
		ExpectFunction(TileResult.content.title).toBe("Variant tile")
		ExpectFunction(TileResult.isContained).toBe(true)
		ExpectFunction(ApplyResult1.viewModel.meta.badge).toBe("hot")
	end)
	ItFunction("builds a fresh sample for every apply and leaves actions alone", function()
		-- upvalues: StoryControlsModule (upval), sample (upval), config (upval), Count (upval), ExpectFunction (upval)
		local StoryControlsModuleResult = StoryControlsModule(sample, config)
		local A = StoryControlsModuleResult.apply({ title = "A" })
		local B = StoryControlsModuleResult.apply({ title = "B" })
		ExpectFunction(Count - Count).toBe(2)
		ExpectFunction(A.viewModel).never.toBe(B.viewModel)
		ExpectFunction(A.viewModel.title(false)).toBe("A")
		ExpectFunction(B.viewModel.title(false)).toBe("B")
		ExpectFunction((type(A.viewModel.onTap))).toBe("function")
	end)
	ItFunction("treats nil, missing and mistyped controls as their defaults", function()
		-- upvalues: StoryControlsModule (upval), sample (upval), config (upval), ExpectFunction (upval)
		local StoryControlsModuleResult = StoryControlsModule(sample, config)
		
		for _, value in {
			StoryControlsModuleResult.apply(nil),
			StoryControlsModuleResult.apply({}),
			StoryControlsModuleResult.apply({ variant = "Nope", title = 3, isWide = "yes" })
		} do
			ExpectFunction(value.variant).toBe("Sample")
			ExpectFunction(value.containerWidth).toBe(360)
			ExpectFunction(value.viewModel.title(false)).toBe("Song")
			ExpectFunction(value.viewModel.isWide(false)).toBe(false)
			ExpectFunction(value.viewModel.tile(false).content.lines).toBe(1)
		end
		ExpectFunction(StoryControlsModuleResult.apply({ variant = { "Zebra", "Alpha" } }).viewModel.title(false)).toBe("Variant title")
	end)
end)