-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(A: number, B: number): string
	local Str = "--"
	
	if A == nil or A < 0 then
		A = 0
	end
	if B == nil or B < 0 then
		B = 0
	end
	local C = A + B
	
	if C > 0 then
		Str = tostring((math.floor(A / C * 100)))
	end
	return Str
end