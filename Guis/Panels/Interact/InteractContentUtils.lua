-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Interact\\InteractContentUtils.lua

local InteractContentUtils = {}

function InteractContentUtils.clearButton(button)
	button.luaClick = nil
	button.luaPress = nil
	button.luaHover = nil
	button.luaUnhover = nil
	button.customData = nil

	local binding = button:GetComponent("KeyBindingPro")

	if binding then
		binding.luaTrigger = nil
	end
end

function InteractContentUtils.unbindList(list)
	list.luaRenderItem = nil
	list.luaSelectedChanged = nil
	list.luaClick = nil

	local buttons = list:GetAllButtons()

	for i = 0, buttons.Length - 1 do
		InteractContentUtils.clearButton(buttons[i])
	end
end

function InteractContentUtils.clearList(list)
	InteractContentUtils.unbindList(list)
	list:SetList({})
end

return InteractContentUtils
