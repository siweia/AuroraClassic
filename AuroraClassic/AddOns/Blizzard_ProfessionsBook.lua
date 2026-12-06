local _, ns = ...
local B, C, L, DB = unpack(ns)

local function replaceHighlight(button)
	button.highlightTexture:SetColorTexture(1, 1, 1, .25)
end

local function handleSkillButton(button)
	button:SetCheckedTexture(0)
	button:SetPushedTexture(0)
	button.IconTexture:SetInside()
	button.bg = B.ReskinIcon(button.IconTexture)
	button.highlightTexture:SetInside(button.bg)
	replaceHighlight(button)
	hooksecurefunc(button, "UpdateButton", replaceHighlight)
end

C.themes["Blizzard_ProfessionsBook"] = function()
	B.ReskinPortraitFrame(ProfessionsBookFrame)

	local content = ProfessionsBookFrame.ProfessionsContentFrame
	local professions = {content.PrimaryProfession1, content.PrimaryProfession2,
		content.SecondaryProfession1, content.SecondaryProfession2, content.SecondaryProfession3}
	for _, profession in ipairs(professions) do
		profession.ProfessionName:SetTextColor(1, 1, 1)
		profession.missingHeader:SetTextColor(1, 1, 1)
		profession.missingText:SetTextColor(1, 1, 1)

		local bar = profession.StatusBar
		B.StripTextures(bar)
		bar:SetHeight(10)
		bar:SetStatusBarTexture(DB.bdTex)
		bar:GetStatusBarTexture():SetGradient("VERTICAL", CreateColor(0, .6, 0, 1), CreateColor(0, .8, 0, 1))
		bar.rankText:SetPoint("CENTER")
		B.CreateBDFrame(bar, .25)

		local bg = B.CreateBDFrame(profession, .25)
		if profession.icon then
			profession.IconBorder:Hide()
			profession.ProfessionName:ClearAllPoints()
			profession.ProfessionName:SetPoint("TOPLEFT", 100, -4)
			profession.icon:SetAlpha(1)
			profession.icon:SetDesaturated(false)
			B.ReskinIcon(profession.icon)
			bg:SetPoint("TOPLEFT")
			bg:SetPoint("BOTTOMRIGHT", 0, -5)
		else
			bar:ClearAllPoints()
			bar:SetPoint("BOTTOMLEFT", 16, 3)
		end

		handleSkillButton(profession.SpellButton1)
		handleSkillButton(profession.SpellButton2)
	end
end