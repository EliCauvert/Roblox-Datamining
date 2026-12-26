-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local ByteFunction = string.byte

local function isContinuation(A: number): boolean --[[ Line: 15 | Recovered 2 calls inlined by the compiler ]]
	return A ~= nil and (A >= 128 and A <= 191)
end

local function decode(p1, p2: number)
	-- upvalues: ByteFunction (copy), isContinuation (copy)
	local ByteResult: number = ByteFunction(p1, p2 + 1)
	
	if ByteResult < 128 then
		return ByteResult, 1
	end
	local v1: number? = nil
	local v2: number? = nil
	local v3: number? = nil
	
	if ByteResult >= 194 and ByteResult <= 223 then
		v1 = 2
		v2 = ByteResult - 192
		v3 = 128
	elseif ByteResult >= 224 and ByteResult <= 239 then
		v1 = 3
		v2 = ByteResult - 224
		v3 = 2048
	elseif ByteResult >= 240 and ByteResult <= 244 then
		v1 = 4
		v2 = ByteResult - 240
		v3 = 65536
	else
		return -1, 1
	end
	for i = 1, v1 - 1 do
		local ByteResult1: number = ByteFunction(p1, p2 + 1 + i)
		
		if isContinuation(ByteResult1) then
			v2 = v2 * 64 + (ByteResult1 - 128)
		else
			return -1, 1
		end
	end
	if v2 < v3 or v2 > 1114111 or v2 >= 55296 and v2 <= 57343 then
		return -1, 1
	else
		return v2, v1
	end
end

return {
	INVALID = -1,
	codePointAt = function(p3, p4)
		-- upvalues: decode (copy)
		return (decode(p3, p4))
	end,
	codePointBefore = function(p3, p4: number)
		-- upvalues: ByteFunction (copy), decode (copy), isContinuation (copy)
		local A = p4 - 1
		while A > 0 and p4 - 4 < A do
			local ByteResult: number = ByteFunction(p3, A + 1)
			
			if not isContinuation(ByteResult) then break end
			A -= 1
		end
		local DecodeResult, DecodeResult2 = decode(p3, A)
		
		return if A + DecodeResult2 == p4 then DecodeResult else -1
	end
}