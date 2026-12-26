-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Module = {}

function Module:Expt(p1, p2, p3, p4)
	-- upvalues: Module (copy)
	return if math.abs(p2 - p1) < 0.01 then p2 else p1 + (p2 - p1) * Module:Expty(p1, p2, p3, p4)
end

function Module:Expty(_, _, A: number, Scale): number
	return 1 - math.exp(-(-math.log(1 - A)) * Scale)
end

function Module:Sign(A: number): number
	return if A > 0 then 1 elseif A < 0 then -1 else 0
end

function Module:BezierValForT(Scale, Scale1, Scale2, Scale3, A: number)
	return (1 - A) * (1 - A) * (1 - A) * Scale + 3 * A * (1 - A) * (1 - A) * Scale1 + 3 * A * A * (1 - A) * Scale2 + A * A * A * Scale3
end

Module._BezierPt2ForT = { x = 0, y = 0 }

function Module:BezierPt2ForT(p1, p2, p3, p4, p5, p6, p7, p8, p9)
	-- upvalues: Module (copy)
	Module._BezierPt2ForT.x = Module:BezierValForT(p1, p3, p5, p7, p9)
	Module._BezierPt2ForT.y = Module:BezierValForT(p2, p4, p6, p8, p9)
	
	return Module._BezierPt2ForT
end

function Module:YForPointOf2PtLine(Vector, _BezierPt2ForT, Scale)
	local YRatio = (Vector.y - _BezierPt2ForT.y) / (Vector.x - _BezierPt2ForT.x)
	
	return YRatio * Scale + (Vector.y - YRatio * Vector.x)
end

function Module:DeltaTimeToTimescale(A: number): number
	return A / 1 / 60
end

function Module:SecondsToTick(A: number): number
	return 1 / 60 / A
end

function Module:ExptValueInSeconds(p1, p2, Scale: number): number
	return 1 - math.pow(p1 / p2, 1 / (60 * Scale))
end

function Module.NormalizedDefaultExptValueInSeconds(p1, p2)
	return p1:ExptValueInSeconds(0.01, 1, p2)
end

return Module