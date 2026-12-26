-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Set = { ar = true, fa = true, he = true, ur = true }

return {
	DEFAULT_SPEED = 25,
	DEFAULT_MAX_LOOPS = 2,
	GAP = 24,
	textDirectionFromLocale = function(Text: string)
		-- upvalues: Set (copy)
		return if Set[string.lower(string.match(Text, "^([^%-]+)") or Text)] then Enum.TextDirection.RightToLeft else Enum.TextDirection.LeftToRight
	end,
	travelDistance = function(A: number, B: number): number
		return if A <= 0 or B <= 0 then 0 else math.max(A + 24, B)
	end,
	overflows = function(p1, p2: number): boolean
		return p2 > 0 and p2 < p1
	end,
	advance = function(p1, p2: number, p3: number, p4: number, p5: number)
		if p1.finished or p2 <= 0 or p5 <= 0 then
			return {
				offset = 0,
				finished = true,
				loopsCompleted = p1.loopsCompleted
			}
		end
		if p3 <= 0 or p4 <= 0 then
			return p1
		end
		if p2 <= p1.offset then
			return p1
		end
		local NewOffset = p1.offset + p3 * p4
		local LoopsCompleted = p1.loopsCompleted
		while p2 <= NewOffset and LoopsCompleted < p5 do
			NewOffset -= p2
			LoopsCompleted += 1
		end
		return if p5 <= LoopsCompleted then {
			offset = 0,
			finished = true,
			loopsCompleted = LoopsCompleted
		} else {
			finished = false,
			offset = NewOffset,
			loopsCompleted = LoopsCompleted
		}
	end,
	signedOffset = function(p6, TextDirection)
		return if TextDirection == Enum.TextDirection.RightToLeft then p6 else -p6
	end
}