-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AppearanceV2\\Component\\Common\\AppearanceWardrobeNewDetailLayout.lua

local Layout = {}

function Layout.centerDropButton(row, items, width, itemSize, columns)
	local padding = items:GetPaddings()
	local gridWidth = columns * itemSize + (columns - 1) * (items.colSpacing or 16)
	local anchorX = (padding[2] + gridWidth / 2) / math.max(1, width)
	local drop = row.transform:Find("BtnDrop")
	local hitWidth = math.min(width, drop:Find("ImgDropDown").rect.width)

	for _, name in ipairs({
		"ImgDropDown",
		"Arrow",
		"RayBox"
	}) do
		local rect = drop:Find(name)

		rect.anchorMin = CS.UnityEngine.Vector2(anchorX, rect.anchorMin.y)
		rect.anchorMax = CS.UnityEngine.Vector2(anchorX, rect.anchorMax.y)
		rect.anchoredPosition = CS.UnityEngine.Vector2(0, rect.anchoredPosition.y)

		if name == "RayBox" then
			rect.sizeDelta = CS.UnityEngine.Vector2(hitWidth, rect.sizeDelta.y)
		end
	end
end

function Layout.content(row, items, width, hasTitle, navigable)
	row.adaptiveWidth = false
	row.adaptiveHeight = true

	row:SetSizeX(width)

	items.adaptiveWidth = false
	items.adaptiveHeight = true
	items.minHeight = 0
	items.maxHeight = 0

	items:SetSizeX(width)

	for _, name in ipairs({
		"TxtName",
		"BtnDrop"
	}) do
		local widget = row.transform:Find(name):GetComponent("UWidget")

		widget:SetSizeX(width)
	end

	local line = row.transform:Find("Line"):GetComponent("UWidget")
	local arrow = line.transform:Find("ImgBtn"):GetComponent("UButton")
	local ray = line.transform:Find("RayBox"):GetComponent("UWidget")

	arrow.luaClick = nil

	arrow.gameObject:SetActiveEx(navigable == true)
	ray.gameObject:SetActiveEx(navigable == true)

	if navigable then
		local titleHeight = row.transform:Find("TxtName").rect.height
		local rect = ray.rectTransform

		rect.anchorMin = CS.UnityEngine.Vector2(0, 1)
		rect.anchorMax = rect.anchorMin
		rect.pivot = CS.UnityEngine.Vector2(0, 0)
		rect.anchoredPosition = CS.UnityEngine.Vector2(0, 0)

		ray:SetSizeX(width)
		ray:SetSizeY(titleHeight)

		rect = arrow.rectTransform
		rect.anchorMin = CS.UnityEngine.Vector2(1, 1)
		rect.anchorMax = rect.anchorMin
		rect.pivot = CS.UnityEngine.Vector2(1, 0)
		rect.anchoredPosition = CS.UnityEngine.Vector2(-16, (titleHeight - rect.rect.height) / 2)
	end

	line.transform:Find("ImgLine"):GetComponent("UImage").url = "$UI_Com_Line_TwoPoint.png"

	line:SetForceActive(CS.XGUI.ForceActiveSource.Business, hasTitle == true)
	line:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, hasTitle ~= true)

	local padding = items:GetPaddings()
	local template = items:GetTemplateItem(0)
	local templateSize = 192

	if NotNil(template) then
		local rect = template.rectTransform.rect
		local rootSize = math.max(rect.width, rect.height)

		if rootSize > 0 then
			templateSize = rootSize
		end

		local visual = template.transform:Find("Widget/Contect")

		if NotNil(visual) then
			templateSize = math.max(templateSize, visual.rect.width * math.abs(visual.localScale.x), visual.rect.height * math.abs(visual.localScale.y))
		end
	end

	local available = math.max(1, width - padding[2] - padding[3])
	local spacing = items.colSpacing or 16
	local columns = math.max(1, math.floor((available + spacing) / (templateSize + spacing)))
	local itemSize = math.min(templateSize, available)

	Layout.centerDropButton(row, items, width, itemSize, columns)

	return itemSize, columns, templateSize, template
end

function Layout.sizeContentItem(button, size, template, templateSize)
	button:SetSizeX(size)
	button:SetSizeY(size)

	if not NotNil(template) then
		return
	end

	local original = template.transform:Find("Widget/Contect")
	local visual = button.transform:Find("Widget/Contect")

	if NotNil(original) and NotNil(visual) then
		local scale = original.localScale
		local factor = math.min(1, size / templateSize)

		visual.localScale = CS.UnityEngine.Vector3(scale.x * factor, scale.y * factor, scale.z)
	end
end

local function place(widget, y, width, height)
	widget.ignoreLayout = true
	widget.adaptiveWidth = false
	widget.adaptiveHeight = false

	local rect = widget.rectTransform

	rect.anchorMin = CS.UnityEngine.Vector2(0, 1)
	rect.anchorMax = rect.anchorMin
	rect.pivot = rect.anchorMin
	rect.anchoredPosition = CS.UnityEngine.Vector2(0, -y)

	widget:SetSizeX(width)
	widget:SetSizeY(height)
end

function Layout.privilege(row, width)
	local titleHeight, spacing, iconHeight = 96, 24, 164
	local height = titleHeight + spacing + iconHeight

	row.adaptiveHeight = false

	row:SetSizeX(width)
	row:SetSizeY(height)

	local layout = row:GetComponent("ULayoutBox")

	if NotNil(layout) then
		layout.adaptiveHeight = false

		layout:SetSizeY(height)
	end

	local title = row.transform:Find("Title"):GetComponent("UWidget")
	local line = row.transform:Find("Line"):GetComponent("UImage")
	local list = row.transform:Find("List"):GetComponent("UList")

	place(title, 0, width, titleHeight)
	place(line, titleHeight, width, 16)

	line.url = "$UI_Com_Line_TwoPoint.png"

	line:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, false)
	place(list, titleHeight + spacing, width, iconHeight)

	list.rowCount = 1
	list.ScrollType = CS.XGUI.EScrollType.Horizontal
	list.EnableDrag = true
end

return Layout
