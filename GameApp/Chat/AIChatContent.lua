-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Chat\\AIChatContent.lua

local AIChatContent = {}
local singleTags = {
	meta = true,
	img = true,
	hr = true,
	embed = true,
	col = true,
	br = true,
	base = true,
	area = true,
	track = true,
	sprite = true,
	wbr = true,
	input = true,
	source = true,
	param = true
}

local function getImageUrl(tag)
	local src = tag:match("%s+[sS][rR][cC]%s*=%s*\"(.-)\"") or tag:match("%s+[sS][rR][cC]%s*=%s*'(.-)'") or tag:match("%s+[sS][rR][cC]%s*=%s*([^%s>]+)")

	if src then
		return (src:gsub("&amp;", "&"):gsub("&#38;", "&"):gsub("&#[xX]26;", "&"))
	end
end

function AIChatContent.appendHtml(content, html)
	if not html:lower():find("<img[%s/>]") then
		content[#content + 1] = {
			tIndex = 1,
			text = html
		}

		return
	end

	local parts, openTags = {}, {}

	local function flushText()
		local text = table.concat(parts)
		local plainText = text:gsub("<[^>]*>", ""):gsub("&nbsp;", " ")

		if plainText:find("%S") or text:lower():find("<sprite[%s=]") then
			for i = #openTags, 1, -1 do
				parts[#parts + 1] = "</" .. openTags[i].name .. ">"
			end

			content[#content + 1] = {
				tIndex = 1,
				text = table.concat(parts)
			}
		end

		parts = {}

		for i = 1, #openTags do
			parts[#parts + 1] = openTags[i].tag
		end
	end

	local cursor = 1

	while cursor <= #html do
		local first = html:find("<", cursor, true)

		if not first then
			parts[#parts + 1] = html:sub(cursor)

			break
		end

		parts[#parts + 1] = html:sub(cursor, first - 1)

		local last, quote = first + 1

		while last <= #html do
			local char = html:sub(last, last)

			if quote then
				if char == quote then
					quote = nil
				end
			elseif char == "\"" or char == "'" then
				quote = char
			elseif char == ">" then
				break
			end

			last = last + 1
		end

		if last > #html then
			parts[#parts + 1] = html:sub(first)

			break
		end

		local tag = html:sub(first, last)
		local closing, name = tag:match("^<%s*(/?)%s*([%w]+)")

		name = name and name:lower()

		if name == "img" and closing == "" then
			local url = getImageUrl(tag)

			if url and url ~= "" then
				flushText()

				content[#content + 1] = {
					tIndex = 2,
					size = -1,
					url = url
				}
			end
		else
			parts[#parts + 1] = tag

			if name then
				if closing == "/" then
					for i = #openTags, 1, -1 do
						if openTags[i].name == name then
							for j = #openTags, i, -1 do
								openTags[j] = nil
							end

							break
						end
					end
				elseif not singleTags[name] and not tag:find("/%s*>$") then
					openTags[#openTags + 1] = {
						name = name,
						tag = tag
					}
				end
			end
		end

		cursor = last + 1
	end

	flushText()
end

return AIChatContent
