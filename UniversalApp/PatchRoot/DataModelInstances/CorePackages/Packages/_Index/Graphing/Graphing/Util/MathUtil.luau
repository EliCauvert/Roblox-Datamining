-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return {
	lerp = function(Scale, Scale1, A: number)
		return Scale1 * A + Scale * (1 - A)
	end,
	inverseLerp = function(p1, p2, p3)
		return if p2 - p1 == 0 then 0 else (p3 - p1) / (p2 - p1)
	end,
	signedPow = function(Value: number, A: number): number
		return math.pow(math.abs(Value), A) * math.sign(Value)
	end,
	log = function(A: number, B: number): number
		return if A == 10 then math.log10(B) else math.log(B) / math.log(A)
	end,
	roundToNearest = function(p1, p2)
		return math.round(p1 / p2) * p2
	end
}