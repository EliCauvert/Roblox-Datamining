-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local LuauPolyfillModule = require(script.Parent.Parent.Parent.LuauPolyfill)
local String = LuauPolyfillModule.String
local IsNaNFunction = LuauPolyfillModule.Number.isNaN
local Callback = nil
local v1 = nil
local A = nil

local function naturalCompare(p1, p2): number
	-- upvalues: String (copy), Callback (ref), v1 (ref)
	local Count = 1
	local Count1 = 1
	while Count <= #p1 and Count1 <= #p2 do
		local CharCodeAtResult = String.charCodeAt(p1, Count)
		local CharCodeAtResult1 = String.charCodeAt(p2, Count1)
		
		if Callback(CharCodeAtResult) and Callback(CharCodeAtResult1) then
			local A = 0
			repeat
				Count += 1
				A = A * 10 + CharCodeAtResult - v1
				CharCodeAtResult = String.charCodeAt(p1, Count)
			until not (Callback(CharCodeAtResult) and A > 0)
			local B = 0
			repeat
				Count1 += 1
				B = B * 10 + CharCodeAtResult1 - v1
				CharCodeAtResult1 = String.charCodeAt(p2, Count1)
			until not (Callback(CharCodeAtResult1) and B > 0)
			if A < B then
				return -1
			end
			if B < A then
				return 1
			end
		else
			if CharCodeAtResult < CharCodeAtResult1 then
				return -1
			end
			if CharCodeAtResult1 < CharCodeAtResult then
				return 1
			end
			Count += 1
			Count1 += 1
		end
	end
	return #p1 - #p2
end

v1 = 48
A = 57

Callback = function(CharCodeAtResult): boolean
	-- upvalues: IsNaNFunction (copy), v1 (ref), A (ref)
	return not IsNaNFunction(CharCodeAtResult) and (v1 <= CharCodeAtResult and CharCodeAtResult <= A)
end

return { naturalCompare = naturalCompare }