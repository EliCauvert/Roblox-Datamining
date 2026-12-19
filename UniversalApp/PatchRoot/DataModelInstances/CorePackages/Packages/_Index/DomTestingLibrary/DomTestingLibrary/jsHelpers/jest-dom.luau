local Document = require(script.Parent.Parent.Parent.DomTestingLibrary).document

return {
	toBeInTheDocument = function(p1, Object, _)
		-- upvalues: Document (copy)
		local config = { isNot = p1.isNot, promise = p1.promise }
		
		return {
			message = function(): string
				-- upvalues: p1 (copy), config (copy)
				return p1.utils.matcherHint("toBeInTheDocument", nil, nil, config) .. "\n\n" .. (if p1.isNot then "element was found in the document" else "element could not be found in the document")
			end,
			pass = Object:IsDescendantOf(Document)
		}
	end,
	toBeEmptyDOMElement = function(p1, Object, _)
		local config = { isNot = p1.isNot, promise = p1.promise }
		
		return {
			message = function(): string
				-- upvalues: p1 (copy), config (copy)
				return p1.utils.matcherHint("toBeEmptyDOMElement", nil, nil, config) .. "\n\n" .. (if p1.isNot then "element is empty" else "element is not empty")
			end,
			pass = #Object:GetChildren() == 0
		}
	end,
	toHaveTextContent = function(p1, TextBox, Pattern)
		if TextBox:IsA("TextBox") then
			error("toHaveTextContent is not meant to be used with TextBox")
		end
		local Text: string = TextBox.Text
		local NoPattern: boolean = not Pattern or (Pattern == "" or Text == "")
		local FoundAt = nil
		
		if typeof(Pattern) == "string" then
			FoundAt = string.find(Text, Pattern, 1, true)
		elseif typeof(Pattern) == "table" and typeof(Pattern.test) == "function" then
			FoundAt = Pattern:test(Text)
		else
			error("Unhandled expected value type: string or regex is required")
		end
		local config = { isNot = p1.isNot, promise = p1.promise }
		
		return {
			message = function(): string
				-- upvalues: p1 (copy), config (copy), NoPattern (copy)
				return p1.utils.matcherHint("toHaveTextContent", nil, nil, config) .. "\n\n" .. (if NoPattern then "Checking with empty string will always match, use .toBeEmptyDOMElement() instead" else "Expected element " .. (if p1.isNot then "not to" else "to") .. " have text content")
			end,
			pass = not NoPattern and not not FoundAt
		}
	end,
	toHaveValue = function(p1, TextBox: TextBox, Pattern)
		if not TextBox:IsA("TextBox") then
			error("toHaveValue is meant to be used only with TextBox")
		end
		local Text: string = TextBox.Text
		local FoundAt = nil
		
		if typeof(Pattern) == "string" then
			FoundAt = string.find(Text, Pattern, 1, true)
		elseif typeof(Pattern) == "table" and typeof(Pattern.test) == "function" then
			FoundAt = Pattern:test(Text)
		else
			error("Unhandled expected value type: string or regex is required")
		end
		local config = { isNot = p1.isNot, promise = p1.promise }
		
		return {
			message = function(): string
				-- upvalues: p1 (copy), config (copy)
				return p1.utils.matcherHint("toHaveValue", nil, nil, config) .. "\n\n" .. "Expected element " .. (if p1.isNot then "not to" else "to") .. " have value"
			end,
			pass = not not FoundAt
		}
	end
}