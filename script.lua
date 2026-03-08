_G.name_game = "King_Legacy2ug"
_G.Setting = {
    main_tool = {
        "Tool : Mele"
    },
    auto_farm = {
        false,
        "m_b2"
    },
    mobdis = {
        false,
        "m_b3"
    },
    distancemob = {
        200
    },
    distance = {
        8
    },
    lowheath = {
        50
    },
    mele = {
        false,
        "s_b1"
    },
    defense = {
        false,
        "s_b2"
    },
    sword = {
        false,
        "s_b3"
    },
    fruit = {
        false,
        "s_b4"
    },
    buso = {
        true,
        "st_b1"
    },
    ken = {
        true,
        "st_b2"
    },
    hao = {
        true,
        "st_b3"
    },
    z = {
        true,
        "st_b4"
    },
    x = {
        true,
        "st_b5"
    },
    c = {
        true,
        "st_b6"
    },
    v = {
        true,
        "st_b7"
    },
    f = {
        true,
        "st_b8"
    },
    b = {
        true,
        "st_b9"
    },
    e = {
        true,
        "st_b10"
    },
    hidenitemdrop = {
        false,
        "st_b11"
    },
    infjump = {
        false,
        "pm_b1"
    },
    speed = {
        false,
        "pm_b2"
    },
    vspeed = {
        200
    },
    snowclick = {
        false,
        "pm_b3"
    },
    wow = {
        false,
        "pm_b4"
    },
    modskill = {
        false,
        "pm_b5"
    },
    player = {
        "Player : Select"
    },
    aimbot = {
        false,
        "cb_b4"
    },
    aimbotnear = {
        false,
        "cb_b5"
    },
    aimbotd = {
        400
    },
    circle = {
        false,
        "cb_b6"
    },
    circlez = {
        0
    },
    esp_prl = {
        false,
        "e_b1"
    },
    material = {
        "Material : Select"
    },
    farmmaterial = {
        false,
        "ib_mb"
    },
    allboss = {
        false,
        "ib_b"
    },
    skhd = {
        false,
        "ib_b2"
    },
    gs = {
        false,
        "ib_b3"
    },
    ship = {
        false,
        "ib_b4"
    },
    seaevent = {
        false,
        "ib_b6"
    },
    island = {
        "Island : Select"
    },
    dungeon_select = {
        "Dungeon : Select"
    },
    dungeon = {
        false,
        "d_b2"
    },
    dungeon2 = {
        false,
        "d_b3"
    },
    dodgev2 = {
        true,
        "d_b4"
    },
    fish_cf = {
        "CFrame.new(0,0,0)"
    },
    fish = {
        false,
        "f_b2"
    },
    key_count = {
        1
    },
    key1 = {
        "Key : Select"
    },
    key2 = {
        "Key : Select"
    },
    buykey = {
        false,
        "shop_bkey"
    },
    _end = {
        "_end"
    }
}
function LoadSettings()
    if readfile and (writefile and (isfile and isfolder)) then
        if not isfolder("NGAWI HUB") then
            makefolder("NGAWI HUB")
        end
        if not isfolder("NGAWI HUB/Save Script/") then
            makefolder("NGAWI HUB/Save Script/")
        end
        local vu1 = "NGAWI HUB/Save Script/" .. _G.name_game .. ".json"
        if isfile(vu1) and readfile(vu1) ~= "" then
            local v2, v3 = pcall(function()
                return game:GetService("HttpService"):JSONDecode(readfile(vu1))
            end)
            if v2 then
                local v4, v5, v6 = pairs(v3)
                while true do
                    local v7
                    v6, v7 = v4(v5, v6)
                    if v6 == nil then
                        break
                    end
                    _G.Setting[v6] = v7
                end
            else
                writefile(vu1, game:GetService("HttpService"):JSONEncode(_G.Setting))
            end
        else
            writefile(vu1, game:GetService("HttpService"):JSONEncode(_G.Setting))
        end
    else
        local _ = warn
    end
end
function SaveSettings()
    if readfile and (writefile and (isfile and isfolder)) then
        local v8 = "NGAWI HUB/Save Script/" .. _G.name_game .. ".json"
        if isfile(v8) then
            local v9, v10, v11 = pairs(_G.Setting)
            local v12 = {}
            while true do
                local v13
                v11, v13 = v9(v10, v11)
                if v11 == nil then
                    break
                end
                v12[v11] = v13
            end
            writefile(v8, game:GetService("HttpService"):JSONEncode(v12))
        else
            LoadSettings()
        end
    else
        local _ = warn
    end
end
LoadSettings()
var = {}
var1 = {}
local v14, v15, v16 = pairs(_G.Setting)
while true do
    local v17, _ = v14(v15, v16)
    if v17 == nil then
        break
    end
    v16 = v17
    if # _G.Setting[v17] > 1 then
        table.insert(var1, v17)
        table.insert(var, _G.Setting[v17][2])
    end
end
value = 1
spawn(function()
    while task.wait() do
        pcall(function()
            if value >= # var then
                value = 1
                SaveSettings()
            else
                value = value + 1
                if _G.Setting[var1[value] ][1] then
                    loadstring(var[value] .. ".Text=\'X\'")()
                else
                    loadstring(var[value] .. ".Text=\'\'")()
                end
            end
        end)
    end
end)
if _G.linkdis == nil then
    _G.linkdis = 111
end
local v18 = Instance.new("ScreenGui")
local vu19 = Instance.new("Frame")
local vu20 = Instance.new("TextLabel")
local v21 = Instance.new("TextLabel")
local vu22 = Instance.new("ScrollingFrame")
local vu23 = Instance.new("ScrollingFrame")
local vu24 = Instance.new("ScrollingFrame")
local vu25 = Instance.new("ScrollingFrame")
local vu26 = Instance.new("ScrollingFrame")
local vu27 = Instance.new("ScrollingFrame")
local vu28 = Instance.new("ScrollingFrame")
local vu29 = Instance.new("ScrollingFrame")
local vu30 = Instance.new("ScrollingFrame")
local vu31 = Instance.new("ScrollingFrame")
local vu32 = Instance.new("ScrollingFrame")
local vu33 = Instance.new("ScrollingFrame")
Instance.new("ScrollingFrame")
Instance.new("ScrollingFrame")
Instance.new("ScrollingFrame")
local vu34 = Instance.new("Frame")
local vu35 = Instance.new("ScrollingFrame")
bar_1 = Instance.new("Frame")
local v36 = Instance.new("TextButton")
local v37 = Instance.new("TextButton")
local v38 = Instance.new("TextButton")
local v39 = Instance.new("TextButton")
local v40 = Instance.new("TextButton")
local v41 = Instance.new("TextButton")
local v42 = Instance.new("TextButton")
local v43 = Instance.new("TextButton")
local v44 = Instance.new("TextButton")
local v45 = Instance.new("TextButton")
local v46 = Instance.new("TextButton")
local v47 = Instance.new("TextButton")
Instance.new("TextButton")
Instance.new("TextButton")
m_tbar = Instance.new("ScrollingFrame")
m_f1 = Instance.new("TextLabel")
m_b1 = Instance.new("TextButton")
m_f2 = Instance.new("TextLabel")
m_b2 = Instance.new("TextButton")
m_f3 = Instance.new("TextLabel")
m_b3 = Instance.new("TextButton")
m_f4 = Instance.new("TextLabel")
m_b4 = Instance.new("TextButton")
m_f5 = Instance.new("TextLabel")
m_b5 = Instance.new("TextButton")
m_f6 = Instance.new("TextLabel")
m_b6 = Instance.new("TextButton")
s_f1 = Instance.new("TextLabel")
s_b1 = Instance.new("TextButton")
s_f2 = Instance.new("TextLabel")
s_b2 = Instance.new("TextButton")
s_f3 = Instance.new("TextLabel")
s_b3 = Instance.new("TextButton")
s_f4 = Instance.new("TextLabel")
s_b4 = Instance.new("TextButton")
s_f5 = Instance.new("TextLabel")
s_b5 = Instance.new("TextButton")
t_ibar = Instance.new("ScrollingFrame")
t_itp = Instance.new("TextButton")
t_npcbar = Instance.new("ScrollingFrame")
t_npctp = Instance.new("TextButton")
t_f1 = Instance.new("TextLabel")
t_f2 = Instance.new("TextLabel")
t_f3 = Instance.new("TextLabel")
t_f4 = Instance.new("TextLabel")
t_f5 = Instance.new("TextLabel")
t_f6 = Instance.new("TextLabel")
t_f7 = Instance.new("TextLabel")
t_b1 = Instance.new("TextButton")
t_b2 = Instance.new("TextButton")
t_b3 = Instance.new("TextButton")
t_b4 = Instance.new("TextButton")
t_b5 = Instance.new("TextButton")
t_b6 = Instance.new("TextButton")
t_b7 = Instance.new("TextButton")
st_f1 = Instance.new("TextLabel")
st_f2 = Instance.new("TextLabel")
st_f3 = Instance.new("TextLabel")
st_f4 = Instance.new("TextLabel")
st_f5 = Instance.new("TextLabel")
st_f6 = Instance.new("TextLabel")
st_f7 = Instance.new("TextLabel")
st_f8 = Instance.new("TextLabel")
st_f9 = Instance.new("TextLabel")
st_f10 = Instance.new("TextLabel")
st_f11 = Instance.new("TextLabel")
st_b1 = Instance.new("TextButton")
st_b2 = Instance.new("TextButton")
st_b3 = Instance.new("TextButton")
st_b4 = Instance.new("TextButton")
st_b5 = Instance.new("TextButton")
st_b6 = Instance.new("TextButton")
st_b7 = Instance.new("TextButton")
st_b8 = Instance.new("TextButton")
st_b9 = Instance.new("TextButton")
st_b10 = Instance.new("TextButton")
st_b11 = Instance.new("TextButton")
cb_tbar = Instance.new("ScrollingFrame")
cb_pbar = Instance.new("ScrollingFrame")
cb_b1 = Instance.new("TextButton")
cb_b2 = Instance.new("TextButton")
cb_b3 = Instance.new("TextButton")
cb_b4 = Instance.new("TextButton")
cb_b5 = Instance.new("TextButton")
cb_b6 = Instance.new("TextButton")
cb_f1 = Instance.new("TextLabel")
cb_f2 = Instance.new("TextLabel")
cb_f3 = Instance.new("TextLabel")
cb_f4 = Instance.new("TextLabel")
cb_f5 = Instance.new("TextLabel")
cb_f6 = Instance.new("TextLabel")
pm_f1 = Instance.new("TextLabel")
pm_f2 = Instance.new("TextLabel")
pm_f3 = Instance.new("TextLabel")
pm_f4 = Instance.new("TextLabel")
pm_f5 = Instance.new("TextLabel")
pm_f6 = Instance.new("TextLabel")
pm_f7 = Instance.new("TextLabel")
pm_b1 = Instance.new("TextButton")
pm_b2 = Instance.new("TextButton")
pm_b3 = Instance.new("TextButton")
pm_b4 = Instance.new("TextButton")
pm_b5 = Instance.new("TextButton")
pm_b6 = Instance.new("TextButton")
pm_b7 = Instance.new("TextButton")
ib_mbar = Instance.new("ScrollingFrame")
ib_mb = Instance.new("TextButton")
ib_f1 = Instance.new("TextLabel")
ib_b1 = Instance.new("TextButton")
ib_f = Instance.new("TextLabel")
ib_b = Instance.new("TextButton")
ib_f2 = Instance.new("TextLabel")
ib_b2 = Instance.new("TextButton")
ib_f3 = Instance.new("TextLabel")
ib_b3 = Instance.new("TextButton")
ib_f4 = Instance.new("TextLabel")
ib_b4 = Instance.new("TextButton")
ib_f5 = Instance.new("TextLabel")
ib_b5 = Instance.new("TextButton")
ib_f6 = Instance.new("TextLabel")
ib_b6 = Instance.new("TextButton")
sever_t1 = Instance.new("TextBox")
sever_f1 = Instance.new("TextLabel")
sever_b1 = Instance.new("TextButton")
d_dbar = Instance.new("ScrollingFrame")
d_b1 = Instance.new("TextButton")
d_b2 = Instance.new("TextButton")
d_b3 = Instance.new("TextButton")
d_b4 = Instance.new("TextButton")
d_b5 = Instance.new("TextButton")
d_b6 = Instance.new("TextButton")
d_f1 = Instance.new("TextLabel")
d_f2 = Instance.new("TextLabel")
d_f3 = Instance.new("TextLabel")
d_f4 = Instance.new("TextLabel")
d_f5 = Instance.new("TextLabel")
d_f6 = Instance.new("TextLabel")
f_f1 = Instance.new("TextLabel")
f_b1 = Instance.new("TextButton")
f_f2 = Instance.new("TextLabel")
f_b2 = Instance.new("TextButton")
e_b1 = Instance.new("TextButton")
e_b2 = Instance.new("TextButton")
e_b3 = Instance.new("TextButton")
e_b4 = Instance.new("TextButton")
e_b5 = Instance.new("TextButton")
e_b6 = Instance.new("TextButton")
e_f1 = Instance.new("TextLabel")
e_f2 = Instance.new("TextLabel")
e_f3 = Instance.new("TextLabel")
e_f4 = Instance.new("TextLabel")
e_f5 = Instance.new("TextLabel")
e_f6 = Instance.new("TextLabel")
shop_keybar = Instance.new("ScrollingFrame")
shop_bkey = Instance.new("TextButton")
shop_f1 = Instance.new("TextLabel")
shop_b1 = Instance.new("TextButton")
shop_randombar = Instance.new("ScrollingFrame")
shop_b2 = Instance.new("TextButton")
shop_f2 = Instance.new("TextLabel")
shop_b3 = Instance.new("TextButton")
shop_f3 = Instance.new("TextLabel")
shop_b4 = Instance.new("TextButton")
shop_f4 = Instance.new("TextLabel")
shop_b5 = Instance.new("TextButton")
shop_f5 = Instance.new("TextLabel")
function _(p48)
    return _G.Setting[p48][1]
end
function __(p49, p50)
    _G.Setting[p49][1] = p50
end
function make_screengui(p51)
    p51.Name = "name1"
    p51.Parent = game.CoreGui
    p51.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
end
function make_select3(p52, p53, p54, p55, p56, p57)
    p52.Parent = p55
    p52.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
    p52.Position = p57
    p52.Size = UDim2.new(0, 498, 0, 30)
    p52.BorderColor3 = Color3.fromRGB(250, 250, 250)
    p52.Font = Enum.Font.Ubuntu
    p52.Text = ""
    p52.TextColor3 = Color3.fromRGB(255, 255, 255)
    p52.TextSize = 14
    p52.TextWrapped = true
    p52.TextXAlignment = Enum.TextXAlignment.Left
    p53.Name = "name2"
    p53.Parent = p52
    p53.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    p53.Size = UDim2.new(0, 180, 0, 30)
    p53.BorderColor3 = Color3.fromRGB(250, 250, 250)
    p53.Font = Enum.Font.SourceSans
    p53.Text = p56
    p53.TextColor3 = Color3.fromRGB(250, 250, 250)
    p53.TextSize = 18
    p53.TextXAlignment = Enum.TextXAlignment.Left
    p54.Name = "name3"
    p54.Parent = p52
    p54.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    p54.Position = UDim2.new(0.94, 0, 0.12, 0)
    p54.Size = UDim2.new(0, 20, 0, 20)
    p54.BorderColor3 = Color3.fromRGB(250, 250, 250)
    p54.Font = Enum.Font.SourceSans
    p54.Text = ""
    p54.TextColor3 = Color3.fromRGB(250, 250, 250)
    p54.TextSize = 30
end
function make_mainscrollingframe(p58, _, p59)
    p58.Name = "name1"
    p58.Parent = vu19
    p58.Active = true
    p58.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    p58.BackgroundTransparency = 1
    p58.BorderSizePixel = 0
    p58.Size = UDim2.new(0, 498, 0, 230)
    p58.ScrollBarThickness = 0
    p58.Position = UDim2.new(0.17631148, 0, 0.094285722, 0)
    p58.Visible = p59
end
function make_textlabel(p60, p61, p62)
    local v63 = Instance.new("TextLabel")
    v63.Parent = p60
    v63.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
    v63.Position = UDim2.new(0, 0, p62, 0)
    v63.Size = UDim2.new(0, 498, 0, 30)
    v63.BorderColor3 = Color3.fromRGB(250, 250, 250)
    v63.Font = Enum.Font.Ubuntu
    v63.Text = p61
    v63.TextColor3 = Color3.fromRGB(255, 255, 255)
    v63.TextSize = 14
    v63.TextWrapped = true
end
function make_mainbutton(p64, p65, p66, p67)
    p64.Parent = p65
    p64.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    p64.Position = p67
    p64.Size = UDim2.new(0, 100, 0, 25)
    p64.Font = Enum.Font.Ubuntu
    p64.BorderColor3 = Color3.fromRGB(250, 250, 250)
    p64.Text = p66
    p64.TextColor3 = Color3.fromRGB(255, 255, 255)
    p64.TextSize = 14
    p64.TextWrapped = false
    p64.TextXAlignment = Enum.TextXAlignment.Left
end
function make_together(p68, p69, p70, p71, p72)
    p68.Parent = p70
    p68.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
    p68.Position = UDim2.new(0, 0, p72, 0)
    p68.Size = UDim2.new(0, 498, 0, 30)
    p68.BorderColor3 = Color3.fromRGB(250, 250, 250)
    p68.Font = Enum.Font.Ubuntu
    p68.Text = p71
    p68.TextColor3 = Color3.fromRGB(255, 255, 255)
    p68.TextSize = 14
    p68.TextWrapped = true
    p68.TextXAlignment = Enum.TextXAlignment.Left
    p69.Name = "name2"
    p69.Parent = p68
    p69.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    p69.Position = UDim2.new(0.94, 0, 0.12, 0)
    p69.Size = UDim2.new(0, 20, 0, 20)
    p69.BorderColor3 = Color3.fromRGB(250, 250, 250)
    p69.Font = Enum.Font.SourceSans
    p69.Text = ""
    p69.TextColor3 = Color3.fromRGB(250, 250, 250)
    p69.TextSize = 30
end
function make_select2(p73, p74, p75, p76, p77, p78)
    p73.Parent = p76
    p73.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
    p73.Position = UDim2.new(0, 0, p78, 0)
    p73.Size = UDim2.new(0, 498, 0, 30)
    p73.BorderColor3 = Color3.fromRGB(250, 250, 250)
    p73.Font = Enum.Font.Ubuntu
    p73.Text = ""
    p73.TextColor3 = Color3.fromRGB(255, 255, 255)
    p73.TextSize = 14
    p73.TextWrapped = true
    p73.TextXAlignment = Enum.TextXAlignment.Left
    p74.Name = "name2"
    p74.Parent = p73
    p74.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    p74.Size = UDim2.new(0, 350, 0, 30)
    p74.BorderColor3 = Color3.fromRGB(250, 250, 250)
    p74.Font = Enum.Font.SourceSans
    p74.Text = p77
    p74.TextColor3 = Color3.fromRGB(250, 250, 250)
    p74.TextSize = 18
    p74.TextXAlignment = Enum.TextXAlignment.Left
    p75.Name = "name3"
    p75.Parent = p73
    p75.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    p75.Position = UDim2.new(0.94, 0, 0.12, 0)
    p75.Size = UDim2.new(0, 20, 0, 20)
    p75.BorderColor3 = Color3.fromRGB(250, 250, 250)
    p75.Font = Enum.Font.SourceSans
    p75.Text = ""
    p75.TextColor3 = Color3.fromRGB(250, 250, 250)
    p75.TextSize = 30
end
function make_auto_selectbutton(p79, p80, p81, p82, p83, p84)
    loadstring("name1=" .. # p81)()
    for v85 = 1, name1 do
        if v85 == 1 then
            make_selectbutton(p79, p80, p81[v85], p82 .. " : " .. p81[v85], UDim2.new(0, 0, 0, 0), p84)
        elseif v85 >= 2 then
            make_selectbutton(p79, p80, p81[v85], p82 .. " : " .. p81[v85], UDim2.new(0, 0, p83 * (v85 - 1), 0), p84)
        end
    end
end
function make_selectbutton(pu86, pu87, p88, pu89, p90, pu91)
    name1 = Instance.new("TextLabel")
    name1.Parent = pu87
    name1.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
    name1.Position = p90
    name1.Size = UDim2.new(0, 340, 0, 20)
    name1.BorderColor3 = Color3.fromRGB(250, 250, 250)
    name1.Font = Enum.Font.Ubuntu
    name1.Text = p88
    name1.TextColor3 = Color3.fromRGB(255, 255, 255)
    name1.TextSize = 14
    name1.TextWrapped = true
    name1.TextXAlignment = Enum.TextXAlignment.Left
    name2 = Instance.new("TextButton")
    name2.Parent = name1
    name2.BackgroundColor3 = Color3.fromRGB(250, 250, 250)
    name2.Position = UDim2.new(0.8, 0, 0, 0)
    name2.Size = UDim2.new(0, 65, 0, 20)
    name2.BorderColor3 = Color3.fromRGB(0, 0, 0)
    name2.Font = Enum.Font.SourceSans
    name2.Text = "Button"
    name2.TextColor3 = Color3.fromRGB(0, 0, 0)
    name2.TextSize = 14
    name2.MouseButton1Down:connect(function()
        pu86.Text = pu89
        pu87.Visible = false
        __(pu91, pu86.Text)
    end)
end
function make_selectscrollingframe(p92, p93, p94)
    p92.Name = "name1"
    p92.Parent = p93
    p92.Active = true
    p92.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    p92.BorderColor3 = Color3.fromRGB(250, 250, 250)
    p92.Position = UDim2.new(0, 0, p94, 0)
    p92.Size = UDim2.new(0, 350, 0, 140)
    p92.BorderSizePixel = 1
    p92.ZIndex = 2
    p92.Visible = false
end
function make_mainframe(p95, p96, p97, p98, p99)
    p95.Name = "name1"
    p95.Parent = p98
    p95.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    p95.Position = UDim2.new(0.180126051, 0, 0.228999169, 0)
    p95.Size = UDim2.new(0, 640, 0, 280)
    p95.BorderColor3 = Color3.fromRGB(250, 250, 250)
    p95.Active = true
    p95.Draggable = true
    p95.Visible = false
    p96.Parent = p95
    p96.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
    p96.BackgroundTransparency = 0
    p96.Position = UDim2.new(0, 0, 0, 0)
    p96.Size = UDim2.new(0, 640, 0, 26)
    p96.Font = Enum.Font.Ubuntu
    p96.Text = p99
    p96.TextColor3 = Color3.fromRGB(255, 255, 255)
    p96.TextSize = 14
    p96.TextWrapped = true
    p96.TextXAlignment = Enum.TextXAlignment.Left
    p96.BorderColor3 = Color3.fromRGB(250, 250, 250)
    p97.Name = "name3"
    p97.Parent = p95
    p97.Active = true
    p97.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
    p97.Size = UDim2.new(0, 100, 0, 250)
    p97.ScrollBarThickness = 0
    p97.BorderColor3 = Color3.fromRGB(250, 250, 250)
    p97.Position = UDim2.new(0, 0, 0.102285722, 0)
end
function make_select1(p100, p101, p102, p103, p104)
    p100.Parent = p102
    p100.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
    p100.Position = UDim2.new(0, 0, p104, 0)
    p100.Size = UDim2.new(0, 498, 0, 30)
    p100.BorderColor3 = Color3.fromRGB(250, 250, 250)
    p100.Font = Enum.Font.Ubuntu
    p100.Text = ""
    p100.TextColor3 = Color3.fromRGB(255, 255, 255)
    p100.TextSize =
