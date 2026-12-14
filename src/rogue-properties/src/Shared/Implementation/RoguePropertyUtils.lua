--!nonstrict
--[=[
	@class RoguePropertyUtils
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local JSONUtils = require("JSONUtils")

local RoguePropertyUtils = {}

function RoguePropertyUtils.decodeProperty(definition, value)
	if definition:GetValueType() == "table" then
		local ok, decoded, err = JSONUtils.jsonDecode(value)
		if not ok then
			warn(string.format("Failed to decode current value of %s. %q", definition:GetName(), tostring(err)))
			return definition:GetDefaultValue()
		end

		return decoded
	else
		return value
	end
end

function RoguePropertyUtils.encodeProperty(definition, value)
	if definition:GetValueType() == "table" then
		local ok, encoded, err = JSONUtils.jsonEncode(value)
		if not ok then
			warn(string.format("Failed to encode current value of %s. %q", definition:GetName(), tostring(err)))
			return definition:GetEncodedDefaultValue()
		end

		return encoded
	else
		return value
	end
end

return RoguePropertyUtils
