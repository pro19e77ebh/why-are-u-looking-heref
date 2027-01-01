-- Byster Hub: Discord invite only. Does not download or execute other scripts.
-- Run on the Roblox client (LocalScript or a compatible executor).
local Players = game:GetService("Players")
local player = Players.LocalPlayer
assert(player, "Byster Hub must run on the client")

local INVITE = "https://discord.gg/e4Gr5akS"
local env = getfenv()
local globals = type(getgenv) == "function" and getgenv() or env
local getHiddenUI = globals.gethui or env.gethui
local copyText = globals.setclipboard or env.setclipboard or globals.toclipboard or env.toclipboard
local parent = player:WaitForChild("PlayerGui")
if type(getHiddenUI) == "function" then
    local ok, hiddenUI = pcall(getHiddenUI)
    if ok and typeof(hiddenUI) == "Instance" then parent = hiddenUI end
end

-- Replace only a previous copy of this menu.
for _, child in ipairs(parent:GetChildren()) do
    if child:IsA("ScreenGui") and child:GetAttribute("BysterInviteMenu") == true then
        child:Destroy()
    end
end

local function create(className, properties, owner)
    local object = Instance.new(className)
    for key, value in pairs(properties) do object[key] = value end
    object.Parent = owner
    return object
end

local gui = create("ScreenGui", {
    Name = "BysterHubInvite",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 1000,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
gui:SetAttribute("BysterInviteMenu", true)

local panel = create("Frame", {
    Name = "InvitePanel",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.new(0.9, 0, 0, 300),
    BackgroundColor3 = Color3.fromRGB(20, 22, 30),
    BorderSizePixel = 0,
    Active = true,
}, gui)
create("UISizeConstraint", { MaxSize = Vector2.new(460, 300) }, panel)
create("UICorner", { CornerRadius = UDim.new(0, 16) }, panel)
create("UIStroke", { Color = Color3.fromRGB(83, 90, 145), Thickness = 1, Transparency = 0.3 }, panel)

create("TextLabel", {
    Name = "Title",
    Position = UDim2.fromOffset(24, 20),
    Size = UDim2.new(1, -80, 0, 32),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamBold,
    Text = "Byster Hub",
    TextSize = 25,
    TextColor3 = Color3.fromRGB(242, 243, 255),
    TextXAlignment = Enum.TextXAlignment.Left,
}, panel)

local close = create("TextButton", {
    Name = "Close",
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -14, 0, 14),
    Size = UDim2.fromOffset(36, 36),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamBold,
    Text = "X",
    TextSize = 18,
    TextColor3 = Color3.fromRGB(167, 172, 194),
}, panel)

create("TextLabel", {
    Name = "Message",
    Position = UDim2.fromOffset(24, 65),
    Size = UDim2.new(1, -48, 0, 66),
    BackgroundTransparency = 1,
    Font = Enum.Font.Gotham,
    Text = "The main script is available on Discord.\nThis menu only contains an invite link.",
    TextSize = 15,
    TextWrapped = true,
    TextColor3 = Color3.fromRGB(186, 192, 212),
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
}, panel)

local link = create("TextBox", {
    Name = "InviteLink",
    Position = UDim2.fromOffset(24, 139),
    Size = UDim2.new(1, -48, 0, 42),
    BackgroundColor3 = Color3.fromRGB(30, 33, 45),
    BorderSizePixel = 0,
    Font = Enum.Font.Gotham,
    Text = INVITE,
    TextSize = 14,
    TextColor3 = Color3.fromRGB(210, 216, 255),
    ClearTextOnFocus = false,
    MultiLine = false,
}, panel)
create("UICorner", { CornerRadius = UDim.new(0, 8) }, link)

local copy = create("TextButton", {
    Name = "CopyInvite",
    Position = UDim2.fromOffset(24, 195),
    Size = UDim2.new(1, -48, 0, 42),
    BackgroundColor3 = Color3.fromRGB(88, 101, 242),
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBold,
    Text = "Copy Discord Invite",
    TextSize = 15,
    TextColor3 = Color3.fromRGB(255, 255, 255),
}, panel)
create("UICorner", { CornerRadius = UDim.new(0, 8) }, copy)

local status = create("TextLabel", {
    Name = "Status",
    Position = UDim2.fromOffset(24, 245),
    Size = UDim2.new(1, -48, 0, 38),
    BackgroundTransparency = 1,
    Font = Enum.Font.Gotham,
    Text = "Join our Discord to access the main script.",
    TextSize = 12,
    TextWrapped = true,
    TextColor3 = Color3.fromRGB(145, 152, 177),
}, panel)

link.FocusLost:Connect(function() link.Text = INVITE end)
copy.Activated:Connect(function()
    local copied = false
    if type(copyText) == "function" then copied = pcall(copyText, INVITE) end
    if copied then
        status.Text = "Invite copied! Paste it into Discord or your browser."
    else
        status.Text = "Automatic copying is unavailable. Select the link and copy it manually."
        link.Text = INVITE
        link:CaptureFocus()
        link.CursorPosition = #INVITE + 1
        link.SelectionStart = 1
    end
end)
close.Activated:Connect(function() gui:Destroy() end)
gui.Parent = parent

return gui
