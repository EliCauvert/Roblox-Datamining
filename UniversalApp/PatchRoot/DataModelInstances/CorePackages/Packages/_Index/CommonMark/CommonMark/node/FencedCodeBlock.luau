-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local NodeModule = require(script:FindFirstAncestor("CommonMark").node.Node)

local function checkFenceLengths(OpeningFenceLength, ClosingFenceLength) --[[ Line: 28 | Recovered 2 calls inlined by the compiler ]]
	if OpeningFenceLength ~= nil and ClosingFenceLength ~= nil and ClosingFenceLength < OpeningFenceLength then
		error("fence lengths required to be: closingFenceLength >= openingFenceLength")
	end
end

local function getOpeningFenceLength(p1)
	return p1._openingFenceLength
end

local function setOpeningFenceLength(p1, _openingFenceLength: number)
	-- upvalues: checkFenceLengths (copy)
	if _openingFenceLength ~= nil and _openingFenceLength < 3 then
		error("openingFenceLength needs to be >= 3")
	end
	local ClosingFenceLength = p1._closingFenceLength
	checkFenceLengths(_openingFenceLength, ClosingFenceLength)
	p1._openingFenceLength = _openingFenceLength
end

local function getClosingFenceLength(p1)
	return p1._closingFenceLength
end

local function setClosingFenceLength(p1, _closingFenceLength: number)
	-- upvalues: checkFenceLengths (copy)
	if _closingFenceLength ~= nil and _closingFenceLength < 3 then
		error("closingFenceLength needs to be >= 3")
	end
	local OpeningFenceLength = p1._openingFenceLength
	checkFenceLengths(OpeningFenceLength, _closingFenceLength)
	p1._closingFenceLength = _closingFenceLength
end

return function()
	-- upvalues: NodeModule (copy), getOpeningFenceLength (copy), setOpeningFenceLength (copy), getClosingFenceLength (copy), setClosingFenceLength (copy)
	local FencedCodeBlock = NodeModule.new("FencedCodeBlock", true)
	FencedCodeBlock.fenceCharacter = nil
	FencedCodeBlock._openingFenceLength = nil
	FencedCodeBlock._closingFenceLength = nil
	FencedCodeBlock.fenceIndent = 0
	FencedCodeBlock.info = nil
	FencedCodeBlock.literal = nil
	FencedCodeBlock.getOpeningFenceLength = getOpeningFenceLength
	FencedCodeBlock.setOpeningFenceLength = setOpeningFenceLength
	FencedCodeBlock.getClosingFenceLength = getClosingFenceLength
	FencedCodeBlock.setClosingFenceLength = setClosingFenceLength
	
	return FencedCodeBlock
end