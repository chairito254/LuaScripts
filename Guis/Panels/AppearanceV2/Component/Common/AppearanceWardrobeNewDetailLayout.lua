-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AppearanceV2\\Component\\Common\\AppearanceWardrobeNewDetailLayout.lua

local Layout = {}

function Layout.centerDropButton(row, items, width, itemSize, columns)
	local padding = items:GetPaddings()
	local gridWidth = columns * itemSize + (columns - 1) * (items.colSpacing or 16)
	local anchorX = (padding[2] + gridWidth / 2) / math.max(1, width)
	local refs = row:GetComponent("ObjectReference")
	local dropDown = refs:GetRefValue("dropDownRectTransform")
	local dropArrow = refs:GetRefValue("dropArrowRectTransform")
	local dropRayBox = refs:GetRefValue("dropRayBoxRectTransform")
	local hitWidth = math.min(width, dropDown.rect.width)

	for _, rect in ipairs({
		dropDown,
		dropArrow,
		dropRayBox
	}) do
		rect.anchorMin = CS.UnityEngine.Vector2(anchorX, rect.anchorMin.y)
		rect.anchorMax = CS.UnityEngine.Vector2(anchorX, rect.anchorMax.y)
		rect.anchoredPosition = CS.UnityEngine.Vector2(0, rect.anchoredPosition.y)

		if rect == dropRayBox then
			rect.sizeDelta = CS.UnityEngine.Vector2(hitWidth, rect.sizeDelta.y)
		end
	end
end

function Layout.content(row, items, width, hasTitle, navigable)
	local refs = row:GetComponent("ObjectReference")

	row.adaptiveWidth = false
	row.adaptiveHeight = true

	row:SetSizeX(width)

	items.adaptiveWidth = false
	items.adaptiveHeight = true
	items.minHeight = 0
	items.maxHeight = 0

	items:SetSizeX(width)

	for _, widget in ipairs({
		refs:GetRefValue("txtNameUSDFText"),
		refs:GetRefValue("btnDropUButton")
	}) do
		widget:SetSizeX(width)
	end

	local line = refs:GetRefValue("lineUWidget")
	local arrow = refs:GetRefValue("lineArrowUButton")
	local ray = refs:GetRefValue("lineRayBoxUWidget")

	arrow.luaClick = nil

	arrow.gameObject:SetActiveEx(navigable == true)
	ray.gameObject:SetActiveEx(navigable == true)

	if navigable then
		local titleHeight = refs:GetRefValue("txtNameUSDFText").rectTransform.rect.height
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

	refs:GetRefValue("lineUImage").url = "$UI_Com_Line_TwoPoint.png"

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

		local visual = template:GetComponent("ObjectReference"):GetRefValue("visualRectTransform")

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

	local original = template:GetComponent("ObjectReference"):GetRefValue("visualRectTransform")
	local visual = button:GetComponent("ObjectReference"):GetRefValue("visualRectTransform")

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

	local refs = row:GetComponent("ObjectReference")
	local title = refs:GetRefValue("titleUSDFText")
	local line = refs:GetRefValue("lineUImage")
	local list = refs:GetRefValue("listUList")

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
