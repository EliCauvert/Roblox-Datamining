local Parent = script:FindFirstAncestor("GameTileDev").Parent.Parent
local SignalsModule = require(Parent.Signals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local MeasureChildCostModule = require(Parent.Dev.PageRuntimeDev.measureChildCost)
local GameTileModule = require(Parent.GameTile.Components.GameTile)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(function() end)

local function inputsOf(p1: number)
	return {
		appPage = "Charts",
		universeId = tostring(p1),
		placeId = tostring(p1 + 1000),
		hoverPlayButtonInputs = function()
			-- upvalues: p1 (copy)
			return { fetchDelaySec = 0, universeId = tostring(p1) }
		end
	}
end

local function build()
	-- upvalues: CreateViewModelParentModule (copy), inputsOf (copy), GameTileModule (copy), SignalsModule (copy)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	local ViewModels = {}
	local Effects = {}
	
	for i = 1, 200 do
		local InputsOfResult = inputsOf(i)
		local v1 = ViewModelParentModule.createChild(GameTileModule.definition, function()
			-- upvalues: InputsOfResult (copy)
			return InputsOfResult
		end)()
		ViewModels[i] = v1
		table.insert(Effects, SignalsModule.createEffect(function(p1)
			-- upvalues: v1 (copy)
			v1.content(p1)
			v1.isHovered(p1)
			v1.isAgeRatingFooterShown(p1)
			v1.hoverStep(p1)
			v1.isHidden(p1)
			v1.playButton(p1)
			v1.tile(p1)
		end))
	end
	return {
		viewModels = ViewModels,
		dispose = function()
			-- upvalues: Effects (copy), ViewModelParentModule2 (copy)
			for _, effect in Effects do
				effect()
			end
			ViewModelParentModule2()
		end
	}
end

local function _(p1)
	p1.onMouseEnter()
	p1.onSelectionGained()
	p1.onSelectionLost()
	p1.onMouseLeave()
end

local _ = function(Tbl)
	local Copy = table.clone(Tbl)
	table.sort(Copy)
	
	return Copy[(#Copy + 1) // 2]
end

local function spread(Tbl): string
	local Copy = table.clone(Tbl)
	table.sort(Copy)
	
	return `{string.format("%.0f", Copy[1])}..{string.format("%.0f", Copy[#Copy])}`
end

return function()
	-- upvalues: Callback (copy), build (copy), MeasureChildCostModule (copy), spread (copy)
	Callback(nil, nil)
	local BuildResult = build()
	BuildResult.viewModels[1].onMouseEnter()
	assert(BuildResult.viewModels[1].isHovered(false) == true, "hover did not reach the tile")
	BuildResult.viewModels[1].onMouseLeave()
	BuildResult.dispose()
	local List = {}
	local List1 = {}
	
	for _ = 1, 7 do
		local LiveBytesResult = MeasureChildCostModule.liveBytes()
		local BuildResult1 = build()
		table.insert(List1, (os.clock() - os.clock()) * 1000000 / 200)
		table.insert(List, (MeasureChildCostModule.liveBytes() - LiveBytesResult) / 200)
		BuildResult1.dispose()
	end
	local _ = table.create(8388608, 1)
	local BuildResult2 = build()
	
	for _, viewModel in BuildResult2.viewModels do
		viewModel.onMouseEnter()
		viewModel.onSelectionGained()
		viewModel.onSelectionLost()
		viewModel.onMouseLeave()
	end
	local GcinfoResultRatios = {}
	local List2 = {}
	
	for _ = 1, 21 do
		local GcinfoResult = gcinfo()
		local ClockTime = os.clock()
		
		for _, viewModel1 in BuildResult2.viewModels do
			viewModel1.onMouseEnter()
			viewModel1.onSelectionGained()
			viewModel1.onSelectionLost()
			viewModel1.onMouseLeave()
		end
		local Elapsed = os.clock() - ClockTime
		table.insert(GcinfoResultRatios, (gcinfo() - GcinfoResult) * 1024 / 200)
		table.insert(List2, Elapsed * 1000000 / 200)
	end
	BuildResult2.dispose()
	local t = {}
	local v2 = 0
	local v3 = 0
	
	for _, gcinfoResultRatio in GcinfoResultRatios do
		local ScaledFloored = math.floor(gcinfoResultRatio / 10 + 0.5) * 10
		t[ScaledFloored] = (t[ScaledFloored] or 0) + 1
		
		if v3 < t[ScaledFloored] then
			v2 = ScaledFloored
			v3 = t[ScaledFloored]
		end
	end
	local ConcatFunction = table.concat
	local FormatResults = {}
	local Message: string = `[tileCost] {200} GameTile ViewModels, one View effect each`
	local v4 = "retained B/tile: median %* (%*)"
	local FormatFunction = string.format
	local v5 = "%.0f"
	local Copy = table.clone(List)
	table.sort(Copy)
	local FormatResult: string = v4:format(FormatFunction(v5, Copy[(#Copy + 1) // 2]), (spread(List)))
	local v6 = "alloc B/tile/cycle (enter, select, deselect, leave): mode %* (median %*, %*)"
	local FormatFunction1 = string.format
	local v7 = "%.0f"
	local Copy1 = table.clone(GcinfoResultRatios)
	table.sort(Copy1)
	local FormatResult1: string = v6:format(v2, FormatFunction1(v7, Copy1[(#Copy1 + 1) // 2]), (spread(GcinfoResultRatios)))
	local v8 = "mount us/tile: median %* (%*)"
	local FormatFunction2 = string.format
	local v9 = "%.1f"
	local Copy2 = table.clone(List1)
	table.sort(Copy2)
	local FormatResult2: string = v8:format(FormatFunction2(v9, Copy2[(#Copy2 + 1) // 2]), (spread(List1)))
	local v10 = "cycle us/tile: median %* (%*)"
	local FormatFunction3 = string.format
	local v11 = "%.1f"
	local Copy3 = table.clone(List2)
	table.sort(Copy3)
	FormatResults[1] = Message
	FormatResults[2] = FormatResult
	FormatResults[3] = FormatResult1
	FormatResults[4] = FormatResult2
	FormatResults[5] = v10:format(FormatFunction3(v11, Copy3[(#Copy3 + 1) // 2]), (spread(List2)))
	
	return ConcatFunction(FormatResults, "\n")
end