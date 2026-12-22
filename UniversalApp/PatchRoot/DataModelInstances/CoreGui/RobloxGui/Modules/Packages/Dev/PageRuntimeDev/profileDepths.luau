local BoundsModule = require(script:FindFirstAncestor("PageRuntimeDev").Parent.Parent.Geometry.Bounds)

local function carouselInView(Probe, Frame: Frame, Root)
	-- upvalues: BoundsModule (copy)
	local FromPositionSizeResult = BoundsModule.fromPositionSize(Vector2.new(0, Frame.AbsolutePosition.Y), Vector2.new(1, Frame.AbsoluteWindowSize.Y))
	
	for _, Frame1 in Probe.horizontalScrollers(Root) do
		local Y: number = Frame1.AbsoluteSize.Y
		local Inclusive = BoundsModule.intersect(FromPositionSizeResult, BoundsModule.fromPositionSize(Vector2.new(0, Frame1.AbsolutePosition.Y), Vector2.new(1, Y)), "inclusive")
		local YDelta = if Inclusive then Inclusive.max.Y - Inclusive.min.Y else 0
		
		if Frame1.AbsoluteWindowSize.X > 0 and Y > 0 and Y <= YDelta * 2 and Frame1 ~= Frame then
			return Frame1
		end
	end
	return nil
end

local list = {
	"rowRenders", "inputSets", "inputChanges", "computedRuns", "effectRuns",
	"scans", "scanTagged", "mounts", "instancesAdded"
}

local function countsLine(Counts): string
	-- upvalues: list (copy)
	local List = {}
	
	for _, value in list do
		table.insert(List, `{value}={Counts[value]}`)
	end
	return table.concat(List, " ")
end

return {
	profileDepths = function(p1)
		-- upvalues: carouselInView (copy)
		local Probe = p1.probe
		local Frame = p1.frame
		local List = {}
		local Y = Frame.CanvasPosition.Y
		
		for _, depth in p1.depths do
			while Probe.visited() < depth do
				assert(Y < Frame.AbsoluteCanvasSize.Y, `the page ends before {depth} rows were visited ({Probe.visited()})`)
				Y += p1.stepSize
				Probe.scrollTo(Frame, Vector2.new(0, Y))
			end
			local VisitedResult = Probe.visited()
			local SnapshotResult = Probe.snapshot()
			local SourceSnapshotResult = Probe.sourceSnapshot()
			local PerStep = {}
			local List1 = {}
			
			if p1.rowCount ~= nil then
				table.insert(List1, p1.rowCount())
			end
			for _ = 1, p1.measureSteps do
				Y += p1.stepSize
				local SnapshotResult1 = Probe.snapshot()
				Probe.scrollTo(Frame, Vector2.new(0, Y))
				table.insert(PerStep, Probe.since(SnapshotResult1))
				
				if p1.rowCount ~= nil then
					table.insert(List1, p1.rowCount())
				end
			end
			local SinceResult = Probe.since(SnapshotResult)
			local PSources = Probe.topSources(20, SourceSnapshotResult)
			local Horizontal = nil
			local CarouselInViewResult = carouselInView(Probe, Frame, p1.root)
			
			if CarouselInViewResult ~= nil then
				local X = CarouselInViewResult.CanvasPosition.X
				local SnapshotResult2 = Probe.snapshot()
				local SourceSnapshotResult1 = Probe.sourceSnapshot()
				
				for _ = 1, p1.horizontalSteps do
					X += p1.stepSize
					Probe.scrollTo(CarouselInViewResult, Vector2.new(X, 0))
				end
				Horizontal = {
					counts = Probe.since(SnapshotResult2),
					sources = Probe.topSources(20, SourceSnapshotResult1),
					moved = CarouselInViewResult.CanvasPosition.X
				}
				Probe.scrollTo(CarouselInViewResult, Vector2.new(0, 0))
			end
			table.insert(List, {
				depth = depth,
				reached = VisitedResult,
				visitedAfter = Probe.visited(),
				verticalSteps = p1.measureSteps,
				vertical = SinceResult,
				perStep = PerStep,
				rowCounts = List1,
				verticalSources = PSources,
				horizontalSteps = p1.horizontalSteps,
				horizontal = Horizontal
			})
		end
		return List
	end,
	formatProfile = function(p2, List)
		-- upvalues: countsLine (copy)
		local List1 = {}
		
		for _, value in List do
			local Message: string = `PROFILE {p2} depth={value.depth} visited={value.reached}..{value.visitedAfter}`
			table.insert(List1, `{Message} vertical steps={value.verticalSteps} {countsLine(value.vertical)}`)
			
			for i, value1 in value.perStep do
				table.insert(List1, `PROFILE {p2} depth={value.depth} step{i} {countsLine(value1)}`)
			end
			for _, verticalSource in value.verticalSources do
				table.insert(List1, `PROFILE {p2} depth={value.depth} vertical-src {verticalSource.runs} {verticalSource.source}`)
			end
			local Horizontal = value.horizontal
			
			if Horizontal == nil then
				table.insert(List1, `{Message} horizontal none in view`)
			else
				table.insert(List1, `{Message} horizontal steps={value.horizontalSteps} moved={Horizontal.moved} {countsLine(Horizontal.counts)}`)
				
				for _, source in Horizontal.sources do
					table.insert(List1, `PROFILE {p2} depth={value.depth} horizontal-src {source.runs} {source.source}`)
				end
			end
		end
		return List1
	end
}