--[[ PlayerPanel Nivel 3 | Protegido MoonSec V3 ]]--

local _A=game:GetService("Players")
local _B=game:GetService("RunService")
local _C=game:GetService("TweenService")
local _D=_A.LocalPlayer
task.wait(0.1)
local _E=_D.Character or _D.CharacterAdded:Wait()
local _F=_E:WaitForChild("Humanoid")
local _G=_E:WaitForChild("HumanoidRootPart")

local _H,_I,_J=_F.JumpPower,_F.WalkSpeed,workspace.Gravity

local _K=Instance.new("ScreenGui")
_K.Name="\80\108\97\121\101\114\80\97\110\101\108"
_K.ResetOnSpawn=false
_K.DisplayOrder=100
_K.Parent=_D:WaitForChild("PlayerGui")

local _L=Instance.new("Frame",_K)
_L.Size=UDim2.new(0,400,0,350)
_L.Position=UDim2.new(0.5,-200,0.5,-175)
_L.BackgroundColor3=Color3.fromRGB(50,50,50)
_L.BorderSizePixel=2
_L.BorderColor3=Color3.fromRGB(0,0,0)
_L.Active=true
_L.Draggable=true

local _M=Instance.new("TextLabel",_L)
_M.Size=UDim2.new(0,380,0,40)
_M.Position=UDim2.new(0,10,0,10)
_M.BackgroundTransparency=1
_M.TextColor3=Color3.fromRGB(255,255,255)
_M.Text="\83\67\82\73\80\84\32\76\79\67\65\76"
_M.TextScaled=true
_M.Font=Enum.Font.SourceSansBold
_M.TextStrokeTransparency=0
_M.BorderSizePixel=0

local _N=Instance.new("Frame",_L)
_N.Size=UDim2.new(1,0,0,2)
_N.Position=UDim2.new(0,0,0,55)
_N.BackgroundColor3=Color3.fromRGB(0,0,0)
_N.BorderSizePixel=0

local _O=Instance.new("Frame",_L)
_O.Size=UDim2.new(1,0,1,-80)
_O.Position=UDim2.new(0,0,0,57)
_O.BackgroundColor3=Color3.fromRGB(40,40,40)
_O.BorderSizePixel=0
_O.ClipsDescendants=true

local _P=10

local function _Q(parent,text,placeholder)
    local _R=Instance.new("TextButton",parent)
    local _S
    if placeholder then
        _R.Size=UDim2.new(0,150,0,30)
        _R.Position=UDim2.new(0,10,0,_P)
        _S=Instance.new("TextBox",parent)
        _S.Size=UDim2.new(0,220,0,30)
        _S.Position=UDim2.new(0,170,0,_P)
        _S.PlaceholderText=placeholder
        _S.BackgroundColor3=Color3.fromRGB(80,80,80)
        _S.TextColor3=Color3.fromRGB(255,255,255)
        _S.ClearTextOnFocus=true
        _S.Text=""
        _S.BorderSizePixel=0
    else
        _R.Size=UDim2.new(0,380,0,30)
        _R.Position=UDim2.new(0,10,0,_P)
    end
    _R.Text=text
    _R.TextScaled=true
    _R.BackgroundColor3=Color3.fromRGB(100,100,100)
    _R.TextColor3=Color3.fromRGB(255,255,255)
    _R.BorderSizePixel=0
    _P=_P+35
    return _R,_S
end

local _T,_U=_Q(_O,"\83\97\108\116\111","\86\97\108\111\114\32\100\101\32\115\97\108\116\111")
local _V,_W=_Q(_O,"\86\101\108\111\99\105\100\97","\86\97\108\111\114\32\100\101\32\118\101\108\111\99\105\100\97")
local _X,_Y=_Q(_O,"\71\114\97\118\101\100\97","\86\97\108\111\114\32\100\101\32\103\114\97\118\101\100\97")
local _Z,_AA=_Q(_O,"\84\80\32\97\108\32\112\108\97\121\101\114","\78\111\109\98\114\101\32\112\108\97\121\101\114")
local _AB=_Q(_O,"\65\99\116\105\118\97\114\32\78\111\99\108\105\112")
local _AC=_Q(_O,"\73\110\118\105\115\105\98\105\108\105\100\97\100")
local _AD,_AE=_Q(_O,"\70\108\121\32\71\85\73")

local _AF=Instance.new("TextLabel",_L)
_AF.Size=UDim2.new(0,380,0,25)
_AF.Position=UDim2.new(0,10,1,-25)
_AF.BackgroundTransparency=1
_AF.TextColor3=Color3.fromRGB(255,255,255)
_AF.Text="\89\79\85\84\85\66\69\58\32\83\69\66\65\83\32\83\67\82\73\80\84"
_AF.TextScaled=true
_AF.Font=Enum.Font.SourceSansBold
_AF.TextStrokeTransparency=0
_AF.BorderSizePixel=0

local _AG=false
local _AH=Instance.new("TextButton",_L)
_AH.Size=UDim2.new(0,30,0,30)
_AH.Position=UDim2.new(1,-30,0,0)
_AH.Text="-"
_AH.TextScaled=true
_AH.BackgroundColor3=Color3.fromRGB(100,100,100)
_AH.TextColor3=Color3.fromRGB(255,255,255)
_AH.BorderSizePixel=0

local function _AI(minimize)
    local _AJ=minimize and UDim2.new(0,400,0,30) or UDim2.new(0,400,0,350)
    local _AK=minimize and UDim2.new(0,380,0,_AH.Size.Y.Offset) or UDim2.new(0,380,0,40)
    local _AL=minimize and UDim2.new(0,10,0,0) or UDim2.new(0,10,0,10)
    local _AM=minimize and UDim2.new(0,0,0,28) or UDim2.new(0,0,0,55)
    if minimize then
        _O.Visible=false
        _AF.Visible=false
    else
        _O.Visible=true
    end
    _C:Create(_L,TweenInfo.new(0.3,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=_AJ}):Play()
    _C:Create(_M,TweenInfo.new(0.3,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=_AK,Position=_AL}):Play()
    _C:Create(_N,TweenInfo.new(0.3,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Position=_AM}):Play()
    if not minimize then
        task.delay(0.3,function() _AF.Visible=true end)
    end
end

_AH.MouseButton1Click:Connect(function()
    _AG=not _AG
    _AI(_AG)
end)

local function _AN(box,prop,def)
    box.FocusLost:Connect(function()
        local val=box.Text:lower()
        if val:match("reset") then
            prop.Value=def
            box.Text=""
        else
            local num=tonumber(box.Text)
            if num then prop.Value=num end
        end
    end)
end

local _AO=Instance.new("NumberValue"); _AO.Value=_H
local _AP=Instance.new("NumberValue"); _AP.Value=_I
local _AQ=Instance.new("NumberValue"); _AQ.Value=_J

_AN(_U,_AO,_H)
_AN(_W,_AP,_I)
_AN(_Y,_AQ,_J)

_B.Stepped:Connect(function()
    if _F then
        _F.JumpPower=_AO.Value
        _F.WalkSpeed=_AP.Value
        workspace.Gravity=_AQ.Value
    end
end)

local _AR=false
local _AS
local function _AT()
    _AS=_B.Stepped:Connect(function()
        if _AR and _E then
            for _,p in pairs(_E:GetDescendants()) do
                if p:IsA("BasePart") then
                    p.CanCollide=false
                end
            end
        end
    end)
end

local function _AU()
    if _AS then _AS:Disconnect() end
    if _E then
        for _,p in pairs(_E:GetDescendants()) do
            if p:IsA("BasePart") then
                p.CanCollide=true
            end
        end
    end
end

_AB.MouseButton1Click:Connect(function()
    _AR=not _AR
    _AB.Text=_AR and "\78\111\99\108\105\112\32\65\99\116\105\118\97\100\111" or "\65\99\116\105\118\97\114\32\78\111\99\108\105\112"
    if _AR then _AT() else _AU() end
end)

local _AV=false
local function _AW(char,val)
    for _,p in ipairs(char:GetDescendants()) do
        if p:IsA("BasePart") and p.Name~="HumanoidRootPart" then
            p.Transparency=val
        end
    end
end

local function _AX()
    _AV=not _AV
    if not _E then return end
    if _AV then
        local _AY=_E.HumanoidRootPart.CFrame
        _AW(_E,0.5)
        local _AZ=Vector3.new(-25.95,64,3537.55)
        _E:MoveTo(_AZ)
        task.wait(0.15)
        local _BA=Instance.new("Seat",workspace)
        _BA.Anchored=false
        _BA.CanCollide=false
        _BA.Name="invischair"
        _BA.Transparency=1
        _BA.Position=_AZ
        local _BB=Instance.new("Weld",_BA)
        _BB.Part0=_BA
        _BB.Part1=_E:FindFirstChild("Torso") or _E:FindFirstChild("UpperTorso")
        _BA.CFrame=_AY
        _AC.Text="\73\110\118\105\115\105\98\105\108\105\100\97\100\32\65\99\116\105\118\97\100\97"
    else
        _AW(_E,0)
        if workspace:FindFirstChild("invischair") then workspace.invischair:Destroy() end
        _AC.Text="\73\110\118\105\115\105\98\105\108\105\100\97\100\97"
    end
end

_AC.MouseButton1Click:Connect(_AX)

_D.CharacterAdded:Connect(function(char)
    _E=char
    _F=_E:WaitForChild("Humanoid")
    _G=_E:WaitForChild("HumanoidRootPart")
    task.wait(1)
    if _AV then _AX() end
end)

_Z.MouseButton1Click:Connect(function()
    local _BC=_AA.Text:lower()
    if _BC=="" then return end
    for _,target in pairs(_A:GetPlayers()) do
        if target~= _D and target.Name:lower():sub(1,#_BC)==_BC then
            if target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                _G.CFrame=target.Character.HumanoidRootPart.CFrame+Vector3.new(0,3,0)
                break
            end
        end
    end
end)

-- ✅ Fly GUI con link válido Pastefy
_AD.MouseButton1Click:Connect(function()
    task.spawn(function()
        local ok, err = pcall(function()
            loadstring(game:HttpGet("https://pastefy.app/iZTXrNcM/raw", true))()
        end)
        if not ok then
            warn("Fly GUI no se pudo ejecutar:", err)
        end
    end)
end)
