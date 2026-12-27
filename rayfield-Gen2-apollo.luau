-- Apollo V2 bundle of Rayfield Gen2.
-- Copyright (c) 2026 Corridon Capital.
-- Distributed under Mozilla Public License 2.0.
-- Full license text: RAYFIELD-LICENSE.
-- Generated from src; rebuild with make apollo-bundle.
local a local aa,ab,ac,ad,ae,af,ag,ah,ai,aj,ak,al,am,b,c,d,e,f,g,h={function()
local b,c,d=a(1)local e return(function(...)local f,g,h,i,j,k=d(c.utility.
variables),d(c.utility.image),d(c.utility.locale),d(c.utility.constants),d(c.
utility.heartbeat),d(c.types)local l={}(l).ApolloV2=d(c.apollo)local function m(
)local n=Instance.new'ScreenGui'n.Name=f.httpService:GenerateGUID(false)n.
ClipToDeviceSafeArea=false n.DisplayOrder=i.displayOrder.banner n.IgnoreGuiInset
=true n.ResetOnSpawn=false n.Enabled=true n.SafeAreaCompatibility=Enum.
SafeAreaCompatibility.None n.ScreenInsets=Enum.ScreenInsets.DeviceSafeInsets n.
ZIndexBehavior=Enum.ZIndexBehavior.Sibling n.Parent=f.guiContainer local o=
Instance.new'ImageLabel'o.Name='Banner'o.AnchorPoint=Vector2.new(0.5,0.5)o.
BackgroundColor3=Color3.fromRGB(255,255,255)o.BackgroundTransparency=1 o.
BorderColor3=Color3.fromRGB(0,0,0)o.BorderSizePixel=0 g.assign(o,'Image',i.icons
.banner)o.Position=UDim2.fromScale(0.5,0.5)o.Size=UDim2.fromOffset(262,60)o.
Parent=n return n end function l.CreateWindow(n,o)local p,q if f.secureMode then
g.preload(function(r)if r<=0 then return end local function s()if not p or p.
unloaded then return end p:Notify{title=h.resolve'Secure mode',content=if r==1
then h.resolve"An asset couldn't be cached and won't appear."else h.resolve
"Some assets couldn't be cached and won't appear."}end if p then s()else q=s end
end)end local r,s,t=m(),pcall(function()return((d(c.components.window))).new(o)
end)if not s then r:Destroy()error(t,0)end local u=t p=u local v=if typeof(o)==
'table'then o.heartbeat or(o).Heartbeat else nil if v~=nil then j.start(v,
function()local w=(u).screenGui return not u.unloaded and(w==nil or w.Parent~=
nil)end)end if q then task.spawn(q)q=nil end if f.secureMode then task.spawn(
function()local w,x=f.fontManager:loadFont(i.fontAsset,Enum.FontWeight.Medium),f
.fontManager:loadFont(i.fontAsset,Enum.FontWeight.SemiBold)if not u.unloaded and
w and x and w~=f.fallbackFont and x~=f.fallbackFont then u:ChangeTheme{Font=w,
TitleFont=x}end end)end task.spawn(function()task.wait(0.5)r:Destroy()task.wait(
0.5)if not u.unloaded then u:Show()end end)return u end return l end)()end,
function()local b,c,d=a(2)local e return(function(...)local f={}f.__index=f
local g,h,i,j,k=d(c.Parent.utility.image),d(c.Parent.components.sidebar),d(c.
Parent.utility.functions),d(c.Parent.utility.tabMotion),d(c.Parent.utility.
elementSurface)local function l(m,...)if type(m)~='table'then return nil end for
n=1,select('#',...)do local o=m[select(n,...)]if o~=nil then return o end end
return nil end local function m(n,o)if type(n)=='table'then return n,l(n,'Id',
'Flag')end return o or{},l(n and{Id=n},'Id')end local function n(o,p)local q,r={
name=l(o,'name','Name','Text')or tostring(p or'Option'),description=l(o,
'description','Description','Tooltip'),icon=l(o,'icon','Icon'),forgetState=l(o,
'forgetState','ForgetState')},l(o,'flag','Flag','Id')or p if r~=nil then q.flag=
tostring(r)end return q end local function o(p)if type(p)~='table'then return p
end if type(p.Set)=='function'and type(p.SetValue)~='function'then function p.
SetValue(q,r,s)return q:Set(r,s)end end if type(p.Lock)=='function'and type(p.
SetDisabled)~='function'then function p.SetDisabled(q,r)if r then q:Lock
'Disabled'else q:Unlock()end return q end end return p end local function p(q,r,
s)local t,u=(q['Create'..r])if type(t)=='function'then u=t(q,s)elseif type(q.
_add)=='function'then u=q:_add(string.lower(r),s)else error(
'Rayfield Gen2 does not expose Create'..r..' on this container',2)end return o(u
)end local function q(r,s,t,u,v)local w,x=m(t,u)local y=n(w,x)for z,A in pairs(
v(w,x)or{})do y[z]=A end return p(r,s,y)end local function r(s,t)local u=s and s
.main if not u then return end if s._apolloSubtabOriginalSize==nil then s.
_apolloSubtabOriginalSize=u.Size s._apolloSubtabOriginalAutomaticSize=u.
AutomaticSize end if t then u.Size=s._apolloSubtabOriginalSize u.AutomaticSize=s
._apolloSubtabOriginalAutomaticSize u.Visible=true else local v=s.
_apolloSubtabOriginalSize u.Size=UDim2.new(v.X.Scale,v.X.Offset,0,0)u.
AutomaticSize=Enum.AutomaticSize.None u.Visible=false end end local function s(t
,u,v,w,x,y)local z,A=t.window,t._apolloSubtabBar local B=z:Create('TextButton',{
Name='SubTab_'..tostring(u),Text='',Size=UDim2.fromOffset(0,38),AutomaticSize=
Enum.AutomaticSize.X,BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,LayoutOrder=#t.
_apolloSubtabs+1,ZIndex=4,Parent=A})z:Create('UICorner',{CornerRadius=UDim.new(0
,9),Parent=B})local C=z:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),
Thickness=1,Transparency=1,Parent=B})z:Create('UIGradient',{Rotation=90,Parent=B
},{Color={'TabBackground',i.toColorSequence}})z:Create('UIGradient',{Rotation=90
,Parent=C},{Color={'TabStroke',i.toColorSequence}})local D=z:Create('Frame',{
Name='ActiveUnderline',AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1
,-3),Size=UDim2.new(1,-22,0,3),BackgroundTransparency=1,BorderSizePixel=0,ZIndex
=7,Parent=B},{BackgroundColor3='AccentColor'})z:Create('UICorner',{CornerRadius=
UDim.new(1,0),Parent=D})local E,F=z:Create('UIShadow',{BlurRadius=UDim.new(0,20)
,Color=Color3.fromRGB(255,255,255),Offset=UDim2.new(0,0,0,-15),Spread=UDim2.new(
0,10,0,-30),ZIndex=-1,Transparency=1,Parent=B}),z:Create('Frame',{Name='Content'
,Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,
BackgroundTransparency=1,ZIndex=5,Parent=B})z:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,7),
VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.
LayoutOrder,Parent=F})z:Create('UIPadding',{PaddingLeft=UDim.new(0,17),
PaddingRight=UDim.new(0,14),Parent=B})local G,H=false if v then local I=g.
lucideText(v)if I then G=true H=z:Create('TextLabel',{Name='Icon',Text=I.Text,
FontFace=I.FontFace,TextSize=15,Size=UDim2.fromOffset(15,15),
BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=1,ZIndex=6,Parent=F},{
TextColor3='TabColor'})else H=z:Create('ImageLabel',{Name='Icon',Image=v,Size=
UDim2.fromOffset(15,15),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=1
,ZIndex=6,Parent=F},{ImageColor3='TabColor'})end end local I=z:Create(
'TextLabel',{Name='Title',Text=tostring(u),Size=UDim2.new(0,0,1,0),AutomaticSize
=Enum.AutomaticSize.X,BackgroundTransparency=1,BorderSizePixel=0,TextSize=14,
TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.
Center,TextTruncate=Enum.TextTruncate.AtEnd,LayoutOrder=2,ZIndex=6,Parent=F},{
TextColor3='TabColor',FontFace='Font'})local J={name=tostring(u),description=w,
icon=v,group=x,isOverview=y==true,button=B,stroke=C,accent=D,shadow=E,
iconControl=H,iconIsText=G,title=I}table.insert(t._apolloSubtabs,J)
local function K()local L=t._apolloSelectedSubtab==J B.BackgroundTransparency=if
L then 0.4 else 1 C.Transparency=if L then 0.1 else 1 D.BackgroundTransparency=
if L then 0 else 1 I.TextTransparency=if L then 0 else 0.5 E.Transparency=if L
then 0.92 else 1 if H then local M=if L then z.theme.AccentColor else z.theme.
TabColor if G then H.TextColor3=M else H.ImageColor3=M end end end J.applyVisual
=K z:ConnectFor(t,B.Activated,function()t._apolloSelectSubtab(J)end)K()return J
end local function t(u)if u._apolloSubtabBar then return end local v,w=u.window,
{}for x,y in ipairs(u.elements or{})do if not y._apolloSubTab and y.main then
table.insert(w,{element=y,visible=y.main.Visible})end end u.
_apolloRootSubtabElements=w u._apolloSubtabs={}u._apolloSubtabBar=v:Create(
'ScrollingFrame',{Name='ApolloSubTabBar',Size=UDim2.new(1,-20,0,38),CanvasSize=
UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.X,ScrollingDirection=
Enum.ScrollingDirection.X,ScrollBarThickness=0,ElasticBehavior=Enum.
ElasticBehavior.Never,BackgroundTransparency=1,BorderSizePixel=0,Active=true,
LayoutOrder=0,Parent=u.tabPage})v:Create('UIListLayout',{FillDirection=Enum.
FillDirection.Horizontal,Padding=UDim.new(0,11),VerticalAlignment=Enum.
VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=u.
_apolloSubtabBar})u._apolloSelectSubtab=function(x)local y=u.
_apolloSelectedSubtab u._apolloSelectedSubtab=x for z,A in ipairs(u.
_apolloRootSubtabElements)do r(A.element,x.isOverview and A.visible)end for z,A
in ipairs(u._apolloSubtabs)do local B=A==x if A.group then r(A.group,B)end A.
applyVisual()end if y and y~=x then j.play(x.accent,y.accent,false)end end if#w>
0 then local x=s(u,'Overview',nil,"Show the tab's existing controls",nil,true)u.
_apolloSelectSubtab(x)end end local function u(v)if v._apolloV2Decorated then
return v end v._apolloV2Decorated=true function v.AddGroupbox(w,x)local y=type(x
)=='table'and l(x,'name','Name','Text')or x w:CreateSection{name=tostring(y or
'Options')}return w end local function w(x,y)local z=x._apolloColumnGrid if not
z then local A=x:CreateGroup{direction='row'}A.main.Size=UDim2.new(1,0,0,0)A.
layout.Padding=UDim.new(0,8)A.layout.VerticalAlignment=Enum.VerticalAlignment.
Top A.layout.Wraps=false x.window:Create('UIPadding',{PaddingLeft=UDim.new(0,10)
,PaddingRight=UDim.new(0,10),Parent=A.main})local B={}for C=1,2 do local D=u(A:
CreateGroup{direction='column'})local E=D.main:FindFirstChildOfClass'UIFlexItem'
if E then E:Destroy()end D.main.Size=UDim2.new(0.5,-4,0,0)B[C]=D end A.layout.
Padding=UDim.new(0,8)x._apolloColumnGrid=B z=B end return z[if string.lower(
tostring(y))=='right'then 2 else 1]end local function x(y,z,A)local B,C=type(z)
=='table'and l(z,'name','Name','Text')or z,w(y,A)local D=C:CreateGroup{direction
='column'}local E,F=D:CreateSection{name=tostring(B or'Options')},y.window if E.
main and E.title then local G=F:Create('Frame',{Size=UDim2.fromOffset(5,5),
BorderSizePixel=0,LayoutOrder=0,Parent=E.main},{BackgroundColor3='AccentColor'})
F:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=G})local H=E.main:
FindFirstChildOfClass'UIListLayout'if H then H.VerticalAlignment=Enum.
VerticalAlignment.Center end E.title.TextSize=13 end local G=u(D:CreateGroup{
direction='column'})G._apolloPanelRows=true G.layout.Padding=UDim.new(0,2)G.main
.BackgroundTransparency=0 k.apply(F,G.main)F:Create('UIPadding',{PaddingTop=UDim
.new(0,8),PaddingBottom=UDim.new(0,8),Parent=G.main})return G end function v.
AddLeftGroupbox(y,z)return x(y,z,'left')end function v.AddRightGroupbox(y,z)
return x(y,z,'right')end function v.AddLabel(y,z,A)local B=type(z)=='table'and
table.clone(z)or table.clone(A or{})if type(z)~='table'then B.text=tostring(z or
'')end B.text=B.text or B.Text or''B.name=B.name or B.Name return p(y,'Text',B)
end v.AddText=v.AddLabel function v.AddDivider(y,z)if type(z)=='string'then z={
text=z}end z=z or{}return p(y,'Divider',{text=l(z,'text','Text'),spacing=z.
Spacing,line=z.Line})end function v.AddButton(y,z,A)return q(y,'Button',z,A,
function(B)return{callback=l(B,'callback','Callback','Func')}end)end function v.
AddToggle(y,z,A)return q(y,'Toggle',z,A,function(B)return{value=l(B,'value',
'Value','Default')==true,callback=l(B,'callback','Callback','Func')}end)end v.
AddCheckbox=v.AddToggle function v.AddSlider(y,z,A)return q(y,'Slider',z,A,
function(B)return{range={l(B,'Min','min')or 0,l(B,'Max','max')or 100},increment=
l(B,'increment','Increment','Step')or 1,value=l(B,'value','Value','Default')or
l(B,'Min','min')or 0,suffix=l(B,'suffix','Suffix'),callback=l(B,'callback',
'Callback','Func')}end)end local function y(z,A,B,C,D)local E=q(z,A,B,C,function
(E)local F=l(E,'value','Value','Default')return{options=l(E,'options','Options',
'Values')or{},value=F,multiSelect=D or l(E,'multiSelect','MultiSelect','Multi')
==true,placeholder=l(E,'placeholder','Placeholder','Text'),callback=l(E,
'callback','Callback','Func')}end)return E end function v.AddDropdown(z,A,B)
return y(z,'Dropdown',A,B,false)end function v.AddSearchDropdown(z,A,B)return y(
z,'Dropdown',A,B,false)end function v.AddMultiDropdown(z,A,B)return y(z,
'Dropdown',A,B,true)end function v.AddDisabledDropdown(z,A,B)local C=y(z,
'Dropdown',A,B,false)if C and C.Lock then C:Lock'Disabled'end return C end
function v.AddInput(z,A,B)return q(z,'Input',A,B,function(C)return{value=
tostring(l(C,'value','Value','Default')or''),placeholder=l(C,'placeholder',
'Placeholder'),numeric=l(C,'numeric','Numeric'),clearOnFocus=l(C,'clearOnFocus',
'ClearOnFocus'),callback=l(C,'callback','Callback','Func')}end)end function v.
AddKeyPicker(z,A,B)return q(z,'Keybind',A,B,function(C)return{value=l(C,'value',
'Value','Default'),hold=l(C,'hold','Hold'),callback=l(C,'callback','Callback',
'OnKey')}end)end function v.AddColorPicker(z,A,B)return q(z,'ColorPicker',A,B,
function(C)return{color=l(C,'color','Color','Default'),alpha=l(C,'alpha','Alpha'
,'Transparency'),callback=l(C,'callback','Callback','Func')}end)end v.
AddColorPickerAlpha=v.AddColorPicker local function z(A,B)local C=if B then w(A,
B)else A local D,E=C:CreateGroup{direction='column'},A.window if B then D.main.
BackgroundTransparency=0 k.apply(E,D.main)E:Create('UIPadding',{PaddingTop=UDim.
new(0,8),PaddingBottom=UDim.new(0,8),Parent=D.main})end local F=E:Create('Frame'
,{Name='ApolloTabboxBar',Size=UDim2.new(1,-20,0,34),BackgroundTransparency=1,
BorderSizePixel=0,LayoutOrder=-1,Parent=D.main})local G,H=E:Create(
'UIGridLayout',{FillDirection=Enum.FillDirection.Horizontal,
FillDirectionMaxCells=4,CellPadding=UDim2.fromOffset(4,4),CellSize=UDim2.new(1,0
,0,34),SortOrder=Enum.SortOrder.LayoutOrder,Parent=F}),{Tabs={},Side=B,Body=D}
local function I()local J=math.max(1,math.min(4,#H.Tabs))G.FillDirectionMaxCells
=J G.CellSize=UDim2.new(1/J,-4*(J-1)/J,0,34)local K=math.ceil(#H.Tabs/4)F.Size=
UDim2.new(1,-20,0,math.max(1,K)*34+math.max(0,K-1)*4)end function H.Select(J,K)
local L=J.Selected J.Selected=K for M,N in ipairs(J.Tabs)do local O=N==K r(N,O)N
._apolloTabboxVisual(O)end if L and L~=K then j.play(K._apolloTabboxAccent,L.
_apolloTabboxAccent,false)end end function H.AddTab(J,K)local L=u(D:CreateGroup{
direction='column'})if B then L._apolloPanelRows=true L.layout.Padding=UDim.new(
0,2)end local M=E:Create('TextButton',{Text='',Size=UDim2.fromOffset(0,34),
BorderSizePixel=0,AutoButtonColor=false,BackgroundTransparency=1,LayoutOrder=#J.
Tabs+1,Parent=F,BackgroundColor3=Color3.new(1,1,1)})E:Create('UICorner',{
CornerRadius=UDim.new(0,9),Parent=M})E:Create('UIGradient',{Rotation=90,Parent=M
},{Color='TabBackground'})local N,O=E:Create('TextLabel',{Name='Title',Text=
tostring(K or'Options'),TextSize=14,Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,TextTruncate=Enum.TextTruncate.AtEnd,
TextStrokeTransparency=1,BorderSizePixel=0,ZIndex=M.ZIndex+1,Parent=M},{
TextColor3='TitlingColor',FontFace='Font'}),E:Create('UIStroke',{Color=Color3.
new(1,1,1),Thickness=1,Transparency=1,Parent=M})E:Create('UIGradient',{Rotation=
90,Parent=O},{Color='TabStroke'})local P=E:Create('Frame',{Name=
'ActiveUnderline',AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-3),
Size=UDim2.new(0.55,0,0,3),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=M.
ZIndex+1,Parent=M},{BackgroundColor3='AccentColor'})E:Create('UICorner',{
CornerRadius=UDim.new(1,0),Parent=P})E:Create('UIPadding',{PaddingLeft=UDim.new(
0,10),PaddingRight=UDim.new(0,10),Parent=M})local Q,R=false,false local function
S(T)if T~=nil then Q=T end M.BackgroundTransparency=if Q then 0.4 elseif R then
0.7 else 1 N.TextTransparency=if Q then 0 elseif R then 0.1 else 0.2 O.
Transparency=if Q then 0.1 elseif R then 0.8 else 1 P.BackgroundTransparency=if
Q then 0 elseif R then 0.7 else 1 end L._apolloTabboxButton=M L.
_apolloTabboxAccent=P L._apolloTabboxVisual=S E:ConnectFor(D,M.MouseEnter,
function()R=true S()end)E:ConnectFor(D,M.MouseLeave,function()R=false S()end)S(
false)table.insert(J.Tabs,L)I()E:ConnectFor(D,M.Activated,function()J:Select(L)
end)if not J.Selected then J:Select(L)else r(L,false)end return L end return H
end function v.AddTabbox(A,B)local C=type(B)=='table'and l(B,'Side','side')or
nil return z(A,C and string.lower(tostring(C))or nil)end function v.
AddLeftTabbox(A)return z(A,'left')end function v.AddRightTabbox(A)return z(A,
'right')end function v.AddSubTab(A,B,C,D)if not A.window or not A.tabPage then
error([[AddSubTab requires a tab or group created by an Apollo V2 window]],2)end
t(A)local E=A:CreateGroup{direction='column'}E.name=tostring(B or'Subtab')E.icon
=C E.description=D E._apolloWindow=A.window E._apolloSubTab=true E.main.Name=
'SubTab_'..E.name r(E,false)u(E)local F=s(A,E.name,C,D,E,false)E.Select=function
()A._apolloSelectSubtab(F)return E end if not A._apolloSelectedSubtab then A.
_apolloSelectSubtab(F)end local G=A.window.tabSearchInput if G and G.Text~=''and
type(A.window._apolloFilterTabNames)=='function'then A.window.
_apolloFilterTabNames(G.Text)end return E end return v end local function v(w)if
w.tabSearchInput or not w.sidebar or not w.tabList or type(w.Create)~='function'
then return false end local x=w.layout or{}local y,z,A=x.rowInset or 15,x.
railPadding or 12,36 local B=z+A+8 w.tabSearch=w:Create('Frame',{Name=
'ApolloTabSearch',Position=UDim2.new(0,y,0,z),Size=UDim2.new(1,-y*2,0,A),
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.94,
BorderSizePixel=0,ZIndex=2,Parent=w.sidebar})w:Create('UICorner',{CornerRadius=
UDim.new(0,11),Parent=w.tabSearch})w:Create('UIStroke',{Color=Color3.fromRGB(255
,255,255),Transparency=0.9,Thickness=1,Parent=w.tabSearch})w:Create('TextLabel',
{Name='SearchGlyph',Text='\u{2315}',TextSize=20,Position=UDim2.fromOffset(8,0),
Size=UDim2.fromOffset(24,A),BackgroundTransparency=1,ZIndex=3,Parent=w.tabSearch
},{TextColor3='ContentColor',FontFace='Font'})w.tabSearchInput=w:Create(
'TextBox',{Name='SearchInput',Text='',PlaceholderText='Search',Position=UDim2.
fromOffset(34,0),Size=UDim2.new(1,-66,1,0),BackgroundTransparency=1,
ClearTextOnFocus=false,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,
ZIndex=3,Parent=w.tabSearch},{TextColor3='ContentColor',FontFace='Font',
PlaceholderColor3='PlaceholderColor'})w.tabSearchClear=w:Create('TextButton',{
Name='ClearSearch',Text='\u{d7}',TextSize=18,Position=UDim2.new(1,-30,0,0),Size=
UDim2.fromOffset(28,A),BackgroundTransparency=1,Visible=false,ZIndex=4,Parent=w.
tabSearch},{TextColor3='ContentColor',FontFace='Font'})local C=w.tabSearch:
FindFirstChild'SearchGlyph'w.tabSearchEmpty=w:Create('TextLabel',{Name=
'NoMatchingTabs',Text='No matching tabs',Position=UDim2.new(0,y,0,B+24),Size=
UDim2.new(1,-y*2,0,22),BackgroundTransparency=1,TextSize=13,TextXAlignment=Enum.
TextXAlignment.Center,Visible=false,ZIndex=2,Parent=w.sidebar},{TextColor3=
'ContentColor',FontFace='Font'})local D=w.tabList:FindFirstChildOfClass
'UIPadding'local E=D and D.PaddingTop.Offset or 0 if D then D.PaddingTop=UDim.
new(0,E+B)end w._apolloReflowTabSearch=function(F)local G=F or(w.size and w.size
.X.Offset)or(x.railWidth or 219)local H=G<(x.railCollapseBelow or 589)if H then
w.tabSearch.Position=UDim2.new(0,math.max(0,(G-40)/2),0,z)w.tabSearch.Size=UDim2
.fromOffset(40,A)w.tabSearchInput.Visible=false w.tabSearchClear.Visible=false C
.Position=UDim2.new(0.5,-12,0,0)else w.tabSearch.Position=UDim2.new(0,y,0,z)w.
tabSearch.Size=UDim2.new(1,-y*2,0,A)w.tabSearchInput.Visible=true w.
tabSearchClear.Visible=w.tabSearchInput.Text~=''C.Position=UDim2.fromOffset(8,0)
end end w._apolloReflowTabSearch()w._apolloFilterTabNames=function(F)F=string.
lower(F or'')local G,H=0,{}for I,J in w.tabs do if J.neglectSelector or not J.
topbarItem then continue end local K,L,M,N=string.lower(tostring(J.name or'')),
string.lower(tostring(J._apolloSubTabParent or'')),(string.lower(tostring(J.
_apolloDescription or'')))if F~=''then for O,P in ipairs(J._apolloSubtabs or{})
do local Q,R=string.lower(tostring(P.name or'')),string.lower(tostring(P.
description or''))if string.find(Q,F,1,true)or string.find(R,F,1,true)then N=P.
group break end end end local O=F==''or(L~=''and string.find(L,F,1,true)~=nil)or
N~=nil or string.find(K,F,1,true)~=nil or string.find(M,F,1,true)~=nil J.
_apolloSearchSubtab=N J.topbarItem.Visible=O and not w.hidden and not w.
minimised if J==w.selectedTab and N then N:Select()end if O and L~=''then H[L]=
true end if O then G+=1 end end for I,J in w.tabSections do if J.main then local
K=string.lower(tostring(J._apolloParentTabName or J.name or''))local L=F==''or
string.find(K,F,1,true)~=nil or H[K]J.main.Visible=L and not w.hidden and not w.
minimised end end w.tabSearchEmpty.Visible=F~=''and G==0 end w:Connect(w.
tabSearchInput:GetPropertyChangedSignal'Text',function()local F=w.tabSearchInput
.Text w.tabSearchClear.Visible=F~=''w._apolloFilterTabNames(F)end)w:Connect(w.
tabSearchClear.MouseButton1Click,function()w.tabSearchInput.Text=''w.
tabSearchInput:CaptureFocus()end)return true end local w={WindowColor=
ColorSequence.new(Color3.fromRGB(0,0,0)),WindowGradientColor=ColorSequence.new(
Color3.fromRGB(235,64,72)),WindowGradientTransparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0.8),NumberSequenceKeypoint.new(0.08,0.88),
NumberSequenceKeypoint.new(0.2,0.97),NumberSequenceKeypoint.new(0.34,1),
NumberSequenceKeypoint.new(1,1)},ElementGradient=ColorSequence.new(Color3.
fromRGB(19,20,23),Color3.fromRGB(25,26,29)),ElementStroke=Color3.fromRGB(45,45,
50),TabBackground=ColorSequence.new(Color3.fromRGB(42,25,28),Color3.fromRGB(25,
20,22)),TabStroke=ColorSequence.new(Color3.fromRGB(95,48,54),Color3.fromRGB(52,
38,41)),SliderProgress=ColorSequence.new(Color3.fromRGB(238,62,72),Color3.
fromRGB(190,42,54)),AccentColor=Color3.fromRGB(235,64,72),AccentStroke=Color3.
fromRGB(255,106,112),DropdownHighlight=Color3.fromRGB(235,64,72)}f.Themes={
Default='Default',Crimson=w,Ember='Ember',Amethyst='Amethyst',Frost='Frost',
Cobalt='Cobalt',Rose='Rose'}f._decorateHost=u function f.new(x)if x==nil and
typeof(c)=='Instance'then local y,z=pcall(function()local y=c.Parent local z=if
y and y:IsA'ModuleScript'then y else y and y:FindFirstChild'init'return z and d(
z)or nil end)if y then x=z end end if type(x)~='table'or type(x.CreateWindow)~=
'function'then error('ApolloV2.new expects the Rayfield Gen2 library table',2)
end return setmetatable({Rayfield=x,Windows={}},f)end function f.CreateWindow(x,
y)if type(y)=='string'then y={Name=y}end y=y or{}local z=y.theme or y.Theme or
'Default'if type(z)=='string'then z=f.Themes[z]or z end local A=typeof(y.Size)==
'UDim2'and y.Size or nil A=A or(typeof(y.size)=='UDim2'and y.size or nil)local B
,C=tonumber(y.Width or y.width)or(A and A.X.Offset)or 620,tonumber(y.Height or y
.height)or(A and A.Y.Offset)or 480 local D=x.Rayfield:CreateWindow{name=y.name
or y.Name or'Oblivion',subtitle=y.subtitle or y.Subtitle or'Apollo V2',theme=z,
icon=y.icon or y.Icon or'moon-star',showName=y.showName or y.ShowName or
'Oblivion',showIcon=y.showIcon or y.ShowIcon or'moon-star',profile=y.profile or
y.Profile or'Apollo V2',sidebarLayout=true,sidebarActions=y.sidebarActions or y.
SidebarActions,size=UDim2.fromOffset(B,C),configuration=y.configuration or y.
Configuration,settingsThemes=f.Themes,settingsInitialTheme=y.theme or y.Theme or
'Default'}if type(D.SetSize)=='function'then D:SetSize(B,C)end local E=D.
CreateTab function D.CreateTab(F,G,H)if type(G)~='table'then G={name=tostring(G)
,icon=H}end local I=E(F,G)I._apolloWindow=F I._apolloDescription=l(G,
'description','Description')local J=I.Select function I.Select(K,L)local M,N=J(K
,L),K._apolloSearchSubtab if N and type(N.Select)=='function'then N:Select()end
return M end if type(F._apolloFilterTabNames)=='function'and F.tabSearchInput.
Text~=''then F._apolloFilterTabNames(F.tabSearchInput.Text)end return u(I)end
function D.AddTab(F,G,H)if type(G)=='table'then return F:CreateTab(G)end return
F:CreateTab{name=tostring(G or'Tab'),icon=H}end function D.AddSection(F,G,H)
local I=type(G)=='table'and G or{name=tostring(G or'Section'),icon=H}return F:
CreateSection(I)end function D.Toggle(F,G)if G==nil then G=F.hidden end if G
then F:Show()else F:Hide()end return G end D._apolloDialogs={}function D.
AddDialog(F,G,H)if type(G)=='table'and H==nil then H=G G=l(H,'Id','Name','Title'
)end if type(H)~='table'then H={Title=tostring(H or'Dialog')}end local I=
tostring(G or l(H,'Id','Name','Title')or'Dialog')local J=F._apolloDialogs[I]if J
then J:Destroy()end local K=workspace.CurrentCamera local L=K and K.ViewportSize
or Vector2.new(1280,720)local M,N,O,P=math.min(420,math.max(280,L.X-32)),F.theme
and F.theme.AccentColor or Color3.fromRGB(235,64,72),Color3.fromRGB(14,15,18),F:
Create('Frame',{Name='ApolloDialog_'..I,Size=UDim2.fromScale(1,1),
BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=0.42,Visible=false,
ZIndex=50,Parent=F.screenGui})local Q,R=F:Create('TextButton',{Text='',
AutoButtonColor=false,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=
50,Parent=P}),F:Create('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.
fromScale(0.5,0.5),Size=UDim2.fromOffset(M,196),BackgroundColor3=O,
BorderSizePixel=0,ZIndex=51,Parent=P})F:Create('UICorner',{CornerRadius=UDim.
new(0,14),Parent=R})F:Create('UIStroke',{Color=Color3.fromRGB(55,58,64),
Transparency=0.3,Thickness=1,Parent=R})local S,T=F:Create('TextLabel',{Text=
tostring(l(H,'Title','Name')or I),TextSize=17,Font=Enum.Font.BuilderSansBold,
TextColor3=Color3.fromRGB(241,242,245),Position=UDim2.fromOffset(18,17),Size=
UDim2.new(1,-36,0,25),BackgroundTransparency=1,TextXAlignment=Enum.
TextXAlignment.Left,ZIndex=52,Parent=R}),F:Create('TextLabel',{Text=tostring(l(H
,'Content','Description','Message')or''),TextSize=13,Font=Enum.Font.BuilderSans,
TextColor3=Color3.fromRGB(158,161,168),Position=UDim2.fromOffset(18,52),Size=
UDim2.new(1,-36,0,72),BackgroundTransparency=1,TextWrapped=true,TextYAlignment=
Enum.TextYAlignment.Top,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=52,Parent
=R})local function U(V,W,X,Y)local Z=F:Create('TextButton',{Name=V,Text=W,
TextSize=12,Font=Enum.Font.BuilderSansBold,TextColor3=Color3.fromRGB(245,246,248
),Position=UDim2.new(X,0,1,-54),Size=UDim2.new(0.46,-6,0,38),BackgroundColor3=Y,
BorderSizePixel=0,AutoButtonColor=true,ZIndex=52,Parent=R})F:Create('UICorner',{
CornerRadius=UDim.new(0,9),Parent=Z})return Z end local V,W,X,Y=U('Cancel',
tostring(H.CancelText or'Close'),0.04,Color3.fromRGB(31,33,37)),U('Confirm',
tostring(H.ConfirmText or'Okay'),0.52,N),{Id=I,Instance=P,FooterButtons={},
Connections={}},F local function Z(_,aa)table.insert(X.Connections,F:Connect(_,
aa))end local function aa(_,ab)if type(_)~='function'then return end local ac,ad
=pcall(_,X,ab)if not ac then warn('Apollo V2 dialog callback failed: '..
tostring(ad))end end local function ab()local ac={}for ad,_ in pairs(X.
FooterButtons)do table.insert(ac,{Id=ad,Button=_})end table.sort(ac,function(ad,
_)return ad.Button.LayoutOrder<_.Button.LayoutOrder end)local ad=#ac>0 R.Size=
UDim2.fromOffset(M,ad and 250 or 196)V.Position=UDim2.new(0.04,0,1,ad and-82 or-
54)W.Position=UDim2.new(0.52,0,1,ad and-82 or-54)local _=18 for ae,af in ipairs(
ac)do local ag=af.Button ag.AnchorPoint=Vector2.new(1,1)ag.Position=UDim2.new(1,
-_,1,-10)_+=ag.Size.X.Offset+8 end end function X.Show(ac)if P.Parent then P.
Visible=true end return ac end function X.Hide(ac)P.Visible=false return ac end
function X.Dismiss(ac,ad)ac:Hide()aa(H.OnDismiss,ad)return ac end function X.
SetTitle(ac,ad)S.Text=tostring(ad or'')return ac end function X.SetDescription(
ac,ad)T.Text=tostring(ad or'')return ac end function X.SetButtonDisabled(ac,ad,
ae)local af=if ad=='Cancel'then V elseif ad=='Confirm'then W else ac.
FooterButtons[ad]if af then af.Active=not ae af.AutoButtonColor=not ae af.
TextTransparency=if ae then 0.5 else 0 end return ac end function X.
AddFooterButton(ac,ad,ae)ae=ae or{}local af=U(tostring(ad),tostring(ae.Text or
ad),0.52,ae.Color or Color3.fromRGB(31,33,37))af.Size=UDim2.fromOffset(ae.Width
or 100,34)local ag=0 for _ in pairs(ac.FooterButtons)do ag+=1 end af.LayoutOrder
=ae.Order or(ag+1)ac.FooterButtons[ad]=af ab()Z(af.Activated,function()aa(ae.
Func or ae.Callback,ad)if ae.Dismiss~=false then ac:Dismiss(ad)end end)return af
end function X.RemoveFooterButton(ac,ad)local ae=ac.FooterButtons[ad]if ae then
ac.FooterButtons[ad]=nil Y:DestroySubtree(ae)ab()end return ac end function X.
SetButtonOrder(ac,ad,ae)local af=ac.FooterButtons[ad]if af then af.LayoutOrder=
ae ab()end return ac end function X.Destroy(ac)for ad,ae in ac.Connections do if
ae.Connected then Y:Disconnect(ae)end end table.clear(ac.Connections)Y:
DestroySubtree(P)if Y._apolloDialogs[I]==ac then Y._apolloDialogs[I]=nil end end
Z(Q.Activated,function()if H.OutsideClickDismiss~=false then X:Dismiss'Outside'
end end)Z(V.Activated,function()aa(H.OnCancel,'Cancel')if H.AutoDismiss~=false
then X:Dismiss'Cancel'end end)Z(W.Activated,function()aa(H.OnConfirm,'Confirm')
if H.AutoDismiss~=false then X:Dismiss'Confirm'end end)local ac=game:GetService
'UserInputService'Z(ac.InputBegan,function(ad,ae)if P.Visible and not ae and ad.
KeyCode==Enum.KeyCode.Escape and H.EscapeDismiss~=false then X:Dismiss'Escape'
end end)for ad,ae in ipairs(H.FooterButtons or{})do local af=ae.Id or ae.Name or
ae.Text or'Action'X:AddFooterButton(af,ae)end F._apolloDialogs[I]=X return X end
D.CreateDialog=D.AddDialog D.AddDialogue=D.AddDialog function D.SetChatResponder
(aa,ab)assert(ab==nil or type(ab)=='function',
'SetChatResponder expects a function')aa._apolloChatResponder=ab return aa end
function D.SetChatConfigProvider(aa,ab)assert(ab==nil or type(ab)=='table',
'SetChatConfigProvider expects a provider table')aa._apolloChatConfigProvider=ab
return aa end local aa=y.ChatResponder or y.chatResponder if aa~=nil then D:
SetChatResponder(aa)end local ab=y.ChatConfigProvider or y.chatConfigProvider if
ab~=nil then D:SetChatConfigProvider(ab)end D.Destroy=D.Unload D.SetTheme=D.
ChangeTheme D._apolloV2=true local ac=v(D)if not D._apolloFilterTabNames then D.
_apolloFilterTabNames=function(ad)h.filterTabs(D,ad)end end if ac then local ad=
D._applyRailWidth if type(ad)=='function'then function D._applyRailWidth(ae,...)
local af=ad(ae,...)if ae._apolloReflowTabSearch then ae._apolloReflowTabSearch()
end return af end end end local ad=D.Show function D.Show(ae,...)local af=ad(ae,
...)task.delay(0.25,function()if not ae.unloaded and ae._apolloFilterTabNames
and ae.tabSearchInput then ae._apolloFilterTabNames(ae.tabSearchInput.Text)end
end)return af end function D.SetWidth(ae,af)af=tonumber(af)assert(af,
'SetWidth expects a number')local ag=ae._preferredSize and ae._preferredSize.Y
or ae.size.Y.Offset if type(ae.SetSize)=='function'then ae:SetSize(af,ag)else ae
.size=UDim2.fromOffset(af,ag)ae.main.Size=ae.size if type(ae._applyRailWidth)==
'function'then ae:_applyRailWidth()end end return ae end table.insert(x.Windows,
D)return D end return f end)()end,[4]=function()local aa,ab,ac=a(4)local ad
return(function(...)local ae={}ae.__index=ae ae.__type='Action'local af=ab.
Parent.Parent.utility local ag,b,c=ac(af.variables),ac(af.log),ac(af.
HapticEngine)function ae.new(d,e)e=if typeof(e)=='table'then e else{}local f=
setmetatable({window=assert(d,'Missing argument #1 (Window expected)'),name=e.
name or e.Name or'Action',icon=assert(e.icon or e.Icon,
'Missing argument (Icon expected)'),callback=assert(e.callback or e.Callback,
'Missing argument (Function expected)'),linkedTab=e.linkedTab or e.LinkedTab},ae
)f.action=f.window:Create('Frame',{Name=f.name,BorderSizePixel=0,LayoutOrder=-(e
.order or 0),Size=UDim2.fromOffset(24,24),BackgroundTransparency=1,Parent=f.
window.actionContainer})f.iconLabel=f.window:Create('ImageLabel',{Image=f.icon,
Size=UDim2.fromOffset(20,20),BorderSizePixel=0,AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),BackgroundTransparency=1,ImageTransparency=1,
Parent=f.action},{ImageColor3='ActionColor'})f.interact=f.window:Create(
'TextButton',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),BorderSizePixel
=0,Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),
TextTransparency=1,Parent=f.action})local function g()if not f.window:_settled()
then return end if f.linkedTab and f.window.selectedTab==f.linkedTab then return
end if f.isLit and f:isLit()then return end ag.tweenService:Create(f.iconLabel,
TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{
ImageTransparency=0.6}):Play()end f.window:Connect(f.interact.MouseButton1Click,
function()c.click()task.spawn(function()local h,i=pcall(f.callback)if not h then
b.warn(`Rayfield encountered an error, with the callback for a {f.__type} component named '{
f.name}':`)b.print(i)end g()end)end)f.window:Connect(f.interact.MouseEnter,
function()if not f.window:_interactive()then return end ag.tweenService:Create(f
.iconLabel,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{
ImageTransparency=0.2}):Play()end)f.window:Connect(f.interact.MouseLeave,g)
return f end return ae end)()end,[5]=function()local aa,ab,ac=a(5)local ad
return(function(...)local ae={}ae.__index=ae ae.__type='Button'local af=ab.
Parent.Parent.utility local ag,b,c,d,e,f=ac(af.variables),ac(af.functions),ac(af
.moveable),ac(af.lockable),ac(af.locale),ac(af.HapticEngine)function ae.new(g,h)
h=if typeof(h)=='table'then h else{}local i=setmetatable({tab=assert(g,
'Missing argument #1 (Tab expected)'),window=g.window,name=h.name or h.Name or
'Button',icon=h.icon or h.Icon,description=h.description or h.Description,
compact=g.compact or false,callback=h.callback or h.Callback or function()end},
ae)if i.compact then i:_buildCompact()else i:_buildFull()end if i.description
and not i.compact then i.descriptor=ac(ab.Parent.descriptor).new(i.tab,{
description=i.description})end return i end function ae._runCallback(g)g.window:
_siaUsed(g,'press')g.window:_runGuarded(g,g.callback)end function ae._buildFull(
g)g.main=g.window:Create('Frame',{Size=UDim2.new(1,-20,0,43),BorderSizePixel=0,
Name=g.name,BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=
1,Parent=g.tab.tabPage},{BackgroundTransparency='ElementTransparency'})g.stroke=
g.window:StyleElementBody(g.main)g.hoverOverlay=g.window:CreateHoverOverlay(g.
main)g.container=g.window:Create('Frame',{BorderSizePixel=0,Parent=g.main,Size=
UDim2.new(0,170,0,16),Position=UDim2.new(0,20,0.5,0),AnchorPoint=Vector2.new(0,
0.5),BackgroundTransparency=1})g.containerLayout=g.window:Create('UIListLayout',
{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Left,Parent=g.container})if g.icon then g.iconLabel=g.window
:Create('ImageLabel',{Image=g.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=
0,BackgroundTransparency=1,ImageTransparency=1,Parent=g.container},{ImageColor3=
'ContentColor'})end g.title=g.window:Create('TextLabel',{Text=e.t(g.name),Size=
UDim2.fromOffset(250,16),BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,
AutomaticSize=Enum.AutomaticSize.X,TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,LayoutOrder=1,TextTransparency=1,Parent=g.container},{
TextColor3='ContentColor',FontFace='Font'})g.interact=g.window:Create(
'TextButton',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),BorderSizePixel
=0,Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),
TextTransparency=1,Parent=g.main})g.window:_wireElementHover(g)g.window:
ConnectFor(g,g.interact.MouseButton1Click,function()f.click()ag.tweenService:
Create(g.stroke,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.
Out),{Transparency=1}):Play()ag.tweenService:Create(g.main,TweenInfo.new(0.6,
Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=UDim2.new(1,-26,0,
43)}):Play()g:_runCallback()task.wait(0.11)ag.tweenService:Create(g.main,
TweenInfo.new(0.25,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=
UDim2.new(1,-20,0,43)}):Play()ag.tweenService:Create(g.stroke,TweenInfo.new(0.25
,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=g.window.theme.
ElementStrokeTransparency}):Play()end)end function ae._buildCompact(g)local h=g.
window g.main,g.stroke,g.interact=h:_buildCompactRow(g.tab,g.name)g.hoverOverlay
=g.interact h:Create('UIPadding',{PaddingLeft=UDim.new(0,16),PaddingRight=UDim.
new(0,16),Parent=g.interact})h:Create('UIListLayout',{FillDirection=Enum.
FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Center,Padding=UDim.new(0,6),Parent
=g.interact})if g.icon then g.iconLabel=h:Create('ImageLabel',{Image=g.icon,Size
=UDim2.fromOffset(16,16),BorderSizePixel=0,BackgroundTransparency=1,LayoutOrder=
0,ImageTransparency=1,Parent=g.interact},{ImageColor3='ContentColor'})end g.
title=h:Create('TextLabel',{Text=e.t(g.name),Size=UDim2.fromOffset(0,16),
AutomaticSize=Enum.AutomaticSize.X,BorderSizePixel=0,BackgroundTransparency=1,
TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.
TextTruncate.AtEnd,LayoutOrder=1,TextTransparency=1,Parent=g.interact},{
TextColor3='ContentColor',FontFace='Font'})h:Create('UIFlexItem',{FlexMode=Enum.
UIFlexMode.Shrink,Parent=g.title})g.window:_wireElementHover(g)g.window:
ConnectFor(g,g.interact.MouseButton1Click,function()f.click()ag.tweenService:
Create(g.stroke,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.
Out),{Transparency=1}):Play()g:_runCallback()task.wait(0.11)ag.tweenService:
Create(g.stroke,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.
Out),{Transparency=g.window.theme.ElementStrokeTransparency}):Play()end)end
function ae._setShown(g,h,i)if h then g.window:_revealCommon(g,i)else g.window:
_hideCommon(g,i)end end function ae._minWidth(g)local h=32 if g.icon then h+=22
end h+=b.textWidth(g.window.theme.Font,16,e.resolve(g.name))return h end c(ae)d(
ae)return ae end)()end,[6]=function()local aa,ab,ac=a(6)local ad return(function
(...)local ae=ab.Parent.Parent.utility local af,ag,b,c,d,e,f=ac(ae.variables),
ac(ae.filesystem),ac(ae.constants),ac(ae.locale),ac(ae.HapticEngine),{},5
function e.buildCollapsedFace(g)local h=g.showIconOnly g.collapsedIcon=g:Create(
'ImageLabel',{Name='CollapsedIcon',AnchorPoint=if h then Vector2.new(0.5,0.5)
else Vector2.new(0,0.5),Position=if h then UDim2.fromScale(0.5,0.5)else UDim2.
new(0,16,0.5,0),Size=UDim2.fromOffset(24,24),BackgroundTransparency=1,Image=g.
showIcon,ZIndex=b.zIndex.restoreContent,ImageTransparency=1,Parent=g.main},{
ImageColor3='TitlingColor'})g:Create('UICorner',{Parent=g.collapsedIcon},{
CornerRadius='PillCornerRadius'})local i=g:Create('Frame',{Name='CollapsedText',
Visible=not h,AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,50,0.5,0),Size
=UDim2.new(1,-60,0,32),BackgroundTransparency=1,ZIndex=b.zIndex.restoreContent,
Parent=g.main})g:Create('UIListLayout',{Padding=UDim.new(0,1),VerticalAlignment=
Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=i})g.
collapsedTitle=g:Create('TextLabel',{Name='Title',Text=g.showName,Size=UDim2.
new(1,0,0,16),BackgroundTransparency=1,FontFace=af.brandFont(Enum.FontWeight.
Medium),RichText=true,TextSize=16,TextWrapped=true,TextXAlignment=Enum.
TextXAlignment.Left,LayoutOrder=1,ZIndex=b.zIndex.restoreContent,
TextTransparency=1,Parent=i},{TextColor3='TitlingColor'})g.collapsedSubtitle=g:
Create('TextLabel',{Name='Subtitle',Text=c.t'Tap to show',Size=UDim2.new(1,0,0,
14),BackgroundTransparency=1,FontFace=af.brandFont(Enum.FontWeight.Medium),
TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=2,ZIndex=b.
zIndex.restoreContent,TextTransparency=1,Parent=i},{TextColor3='TitlingColor'})g
.collapsedInteract=g:Create('TextButton',{Name='CollapsedInteract',
BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Text='',TextTransparency=1,
Visible=false,ZIndex=b.zIndex.restoreInteract,Parent=g.main})e.
bindCollapsedDrag(g)end function e.bindCollapsedDrag(g)local h,i,j,k,l=af.
userInputService,false,false,Vector2.zero,Vector2.zero local function m()if g.
screenGui and g.screenGui.IgnoreGuiInset then return af.guiService:GetGuiInset()
end return Vector2.zero end g:Connect(g.collapsedInteract.InputBegan,function(n,
o)if o or not g.hidden or g.animating then return end local p=n.UserInputType.
Name if p~='MouseButton1'and p~='Touch'then return end i,j=true,false l=h:
GetMouseLocation()k=g.main.AbsolutePosition+g.main.AbsoluteSize*g.main.
AnchorPoint-l end)g:Connect(h.InputEnded,function(n)local o=n.UserInputType.Name
if o~='MouseButton1'and o~='Touch'then return end if not i then return end i=
false if j then g._collapsedPosition=g.main.Position return end d.click()g:
ToggleHide()end)g:Connect(h.WindowFocusReleased,function()i=false end)g:Connect(
af.runService.RenderStepped,function()if not i then return end if not g.hidden
or g.animating then i=false return end local n=h:GetMouseLocation()if not j and(
n-l).Magnitude<f then return end j=true local o=n+k+m()g.main.Position=UDim2.
fromOffset(o.X,o.Y)end)end function e.isNewUser()local g=af.localPlayer if not g
then return false end if typeof(ag.isfile)~='function'or typeof(ag.writefile)~=
'function'then return true end local h,i,j=af.fileSystemManager:getPath
'lastuser.txt',tostring(g.UserId),true pcall(function()if ag.isfile(h)then j=ag.
readfile(h)~=i end end)pcall(function()ag.writefile(h,i)end)return j end
function e.setCollapsedShown(g,h,i)local j={[g.collapsedIcon]={ImageTransparency
=if h then 0 else 1}}if not g.showIconOnly then j[g.collapsedTitle]={
TextTransparency=if h then 0 else 1}j[g.collapsedSubtitle]={TextTransparency=if
h then 0.5 else 1}end for k,l in j do if i then af.tweenService:Create(k,i,l):
Play()else for m,n in l do k[m]=n end end end end return e end)()end,[7]=
function()local aa,ab,ac=a(7)local ad return(function(...)local ae={}ae.__index=
ae ae.__type='ColorPicker'local af=ab.Parent.Parent.utility local ag,b,c,d,e,f,g
,h,i,j,k,l,m,n,o,p,q,r,s=ac(af.variables),ac(af.functions),ac(af.moveable),ac(af
.lockable),ac(af.constants),ac(af.locale),ac(af.HapticEngine),ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.fromRGB(255,0,0)),ColorSequenceKeypoint.new(
0.17,Color3.fromRGB(255,255,0)),ColorSequenceKeypoint.new(0.33,Color3.fromRGB(0,
255,0)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(0,255,255)),
ColorSequenceKeypoint.new(0.67,Color3.fromRGB(0,0,255)),ColorSequenceKeypoint.
new(0.83,Color3.fromRGB(255,0,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(
255,0,0))},41,52,Vector2.new(150,120),184,10,214,10,240,62,8,400 local t,u,v,w,x
,y,z,A={wide={height=190,previewPos=UDim2.new(1,-20,0,j+39),previewSize=UDim2.
new(1,-(p+20),0,78),hexPos=UDim2.new(0,p,0,j+90),hexSize=UDim2.new(1,-(p+20+q+r)
,0,30),alphaFieldPos=UDim2.new(1,-(20+q),0,j+90),alphaFieldSize=UDim2.new(0,q,0,
30)},narrow={height=296,previewPos=UDim2.new(1,-20,0,j+k.Y+40),previewSize=UDim2
.new(1,-40,0,56),hexPos=UDim2.new(0,20,0,j+k.Y+78),hexSize=UDim2.new(1,-(40+q+r)
,0,30),alphaFieldPos=UDim2.new(1,-(20+q),0,j+k.Y+78),alphaFieldSize=UDim2.new(0,
q,0,30)}},UDim2.new(1,-16,0,i/2),UDim2.fromOffset(40,22),TweenInfo.new(0.5,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.4,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out),TweenInfo.new(0.3,Enum.EasingStyle.
Quint,Enum.EasingDirection.Out),TweenInfo.new(0.12,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out)local function B(C)return math.clamp(C,0,1)end
local function C(D)return math.clamp(math.round(D),0,255)end local D={black=
Color3.fromRGB(0,0,0),white=Color3.fromRGB(255,255,255),red=Color3.fromRGB(255,0
,0),green=Color3.fromRGB(0,255,0),blue=Color3.fromRGB(0,0,255),yellow=Color3.
fromRGB(255,255,0),cyan=Color3.fromRGB(0,255,255),magenta=Color3.fromRGB(255,0,
255),orange=Color3.fromRGB(255,165,0),purple=Color3.fromRGB(128,0,128),pink=
Color3.fromRGB(255,105,180),brown=Color3.fromRGB(139,69,19),gray=Color3.fromRGB(
128,128,128),grey=Color3.fromRGB(128,128,128)}local function E(F,G,H)if G<=0
then return Color3.new(H,H,H)end local function I(J,K,L)L=L%1 if L<
0.16666666666666666 then return J+(K-J)*6*L elseif L<0.5 then return K elseif L<
0.6666666666666666 then return J+(K-J)*(0.6666666666666666-L)*6 end return J end
local J=if H<0.5 then H*(1+G)else H+G-H*G local K=2*H-J return Color3.new(I(K,J,
F+0.3333333333333333),I(K,J,F),I(K,J,F-0.3333333333333333))end local function F(
G)local H={}for I in G:gmatch'[%d%.]+'do table.insert(H,tonumber(I))end return H
end local function G(H)if typeof(H)~='string'then return nil end local I=(H:
lower():match'^%s*(.-)%s*$')or''if I==''then return nil end if D[I]then return D
[I]end local J,K=I:match'^(%a+)',F(I)if(J=='hsv'or J=='hsb')and#K>=3 then local
L,M,N=(K[1]%360)/360,if K[2]>1 then K[2]/100 else K[2],if K[3]>1 then K[3]/100
else K[3]return Color3.fromHSV(L,B(M),B(N))end if J=='hsl'and#K>=3 then local L,
M,N=(K[1]%360)/360,if K[2]>1 then K[2]/100 else K[2],if K[3]>1 then K[3]/100
else K[3]return E(L,B(M),B(N))end if(J=='rgb'or J=='rgba')and#K>=3 then return
Color3.fromRGB(C(K[1]),C(K[2]),C(K[3]))end local L=I:match'^#?(%x%x%x%x%x%x)$'or
I:match'^#?(%x%x%x)$'or I:match'^0x(%x%x%x%x%x%x)$'if L then local M,N=pcall(
Color3.fromHex,L)if M then return N end end if#K>=3 and not J then if K[1]<=1
and K[2]<=1 and K[3]<=1 then return Color3.new(B(K[1]),B(K[2]),B(K[3]))end
return Color3.fromRGB(C(K[1]),C(K[2]),C(K[3]))end return nil end local function
H(I,J)if typeof(I)=='Color3'then return I end if typeof(I)=='string'then return
G(I)or J end return J end function ae.new(I,J)J=if typeof(J)=='table'then J else
{}local K=setmetatable({tab=assert(I,'Missing argument #1 (Tab expected)'),
window=I.window,name=J.name or J.Name or'Color Picker',icon=J.icon or J.Icon,
description=J.description or J.Description,forgetState=J.forgetState or J.
ForgetState or I.forgetState,callback=J.callback or J.Callback or function()end,
_isOpen=false},ae)K.value=H(J.color or J.Color or J.value or J.Value or J.
default,Color3.fromRGB(255,255,255))K.hue,K.sat,K.val=K.value:ToHSV()local L=J.
alpha or J.Alpha K.alpha=if type(L)=='number'then B(L)else 1 K.flag=J.flag or J.
Flag or(not K.forgetState and b.deriveFlagFromName(K.name)or nil)K.window:
_registerControl(K)K.main=K.window:Create('Frame',{Size=UDim2.new(1,-20,0,i),
BorderSizePixel=0,Name=K.name,BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,Parent=K.tab.tabPage},{BackgroundTransparency=
'ElementTransparency'})K.stroke=K.window:StyleElementBody(K.main)K.hoverOverlay=
K.window:CreateHoverOverlay(K.main)K:_buildHeader()K:_buildPicker()K.window:
ConnectFor(K,K.interact.MouseButton1Click,function()g.click()if K._isOpen then K
:_close()else K:_open()end end)K.window:ConnectFor(K,K.main.MouseEnter,function(
)if K._isOpen or not K.window:_interactive()then return end local M=K.window.
theme ag.tweenService:Create(K.stroke,x,{Transparency=M.
ElementStrokeHoverTransparency,Color=M.ElementStrokeHover}):Play()ag.
tweenService:Create(K.title,x,{TextColor3=M.ElementTextHoverColor}):Play()ag.
tweenService:Create(K.hoverOverlay,x,{BackgroundTransparency=0.97}):Play()end)K.
window:ConnectFor(K,K.main.MouseLeave,function()local M=K.window.theme ag.
tweenService:Create(K.stroke,x,{Transparency=M.ElementStrokeTransparency,Color=M
.ElementStroke}):Play()ag.tweenService:Create(K.title,x,{TextColor3=M.
ContentColor}):Play()ag.tweenService:Create(K.hoverOverlay,x,{
BackgroundTransparency=1}):Play()end)if K.description then K.descriptor=ac(ab.
Parent.descriptor).new(K.tab,{description=K.description})end K:
_applyPickerVisibility(false,false)K:_setControlsVisible(false)K.window:
ConnectFor(K,K.main:GetPropertyChangedSignal'AbsoluteSize',function()if K.window
.animating or(K.window.hidden and K.window.hasShownOnce)then return end K:
_applyLayout()end)K:_applyLayout()K:_render'instant'return K end function ae.
_buildHeader(I)I.container=I.window:Create('Frame',{Size=UDim2.new(0,170,0,16),
Position=UDim2.new(0,20,0,i/2),AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,Parent=I.main})I.window:
Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.
Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.
SortOrder.LayoutOrder,Parent=I.container})if I.icon then I.iconLabel=I.window:
Create('ImageLabel',{Image=I.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=0
,BackgroundTransparency=1,ZIndex=5,ImageTransparency=1,Parent=I.container},{
ImageColor3='ContentColor'})end I.title=I.window:Create('TextLabel',{Text=f.t(I.
name),Size=UDim2.fromOffset(150,16),AutomaticSize=Enum.AutomaticSize.X,
BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.
TextXAlignment.Left,LayoutOrder=1,ZIndex=5,TextTransparency=1,Parent=I.container
},{TextColor3='ContentColor',FontFace='Font'})I.preview=I.window:Create('Frame',
{AnchorPoint=Vector2.new(1,0.5),Position=u,Size=v,BackgroundColor3=I.value,
BorderSizePixel=0,ZIndex=3,BackgroundTransparency=1,Parent=I.main})I.window:
Create('UICorner',{CornerRadius=UDim.new(0,8),Parent=I.preview})I.previewShadow=
I.window:CreateGlow(I.preview,I.value,20,1)I.invisibleGroup=I.window:Create(
'Frame',{Size=UDim2.fromScale(1,1),Position=UDim2.fromScale(0.5,0.5),AnchorPoint
=Vector2.new(0.5,0.5),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,Parent
=I.preview})I.window:Create('UIListLayout',{FillDirection=Enum.FillDirection.
Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=
Enum.HorizontalAlignment.Center,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.
LayoutOrder,Parent=I.invisibleGroup})I.invisibleIcon=I.window:Create(
'ImageLabel',{Image=e.icons.colorpicker,Size=UDim2.fromOffset(16,16),
BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,ImageTransparency=1,Parent=I
.invisibleGroup},{ImageColor3='ContentColor'})I.invisibleText=I.window:Create(
'TextLabel',{Text=f.t'Invisible',Size=UDim2.fromOffset(0,16),AutomaticSize=Enum.
AutomaticSize.X,BackgroundTransparency=1,BorderSizePixel=0,TextSize=15,
LayoutOrder=1,ZIndex=5,TextTransparency=1,Parent=I.invisibleGroup},{TextColor3=
'ContentColor',FontFace='Font'})I.interact=I.window:Create('TextButton',{
BackgroundTransparency=1,Size=UDim2.new(1,0,0,i),Position=UDim2.fromScale(0,0),
BorderSizePixel=0,Text='',TextTransparency=1,AutoButtonColor=false,ZIndex=10,
Parent=I.main})end function ae._buildMap(I)I.map=I.window:Create('Frame',{
Position=UDim2.fromOffset(20,j),Size=UDim2.fromOffset(k.X,k.Y),BackgroundColor3=
Color3.fromHSV(I.hue,1,1),BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,
Parent=I.main})I.window:Create('UICorner',{CornerRadius=UDim.new(0,8),Parent=I.
map})I.mapStroke=I.window:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),
Transparency=1,Parent=I.map})I.satOverlay=I.window:Create('Frame',{Size=UDim2.
fromScale(1,1),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,
ZIndex=3,BackgroundTransparency=1,Parent=I.map})I.window:Create('UICorner',{
CornerRadius=UDim.new(0,8),Parent=I.satOverlay})I.window:Create('UIGradient',{
Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1)},Parent=I.satOverlay})I.valOverlay=I.window:
Create('Frame',{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(0,0,0)
,BorderSizePixel=0,ZIndex=4,BackgroundTransparency=1,Parent=I.map})I.window:
Create('UICorner',{CornerRadius=UDim.new(0,8),Parent=I.valOverlay})I.window:
Create('UIGradient',{Rotation=90,Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0)},Parent=I.
valOverlay})end function ae._buildPicker(I)I:_buildMap()I.satCursor=I.window:
Create('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(12,12),
BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=6,
BackgroundTransparency=1,Parent=I.map})I.window:Create('UICorner',{CornerRadius=
UDim.new(1,0),Parent=I.satCursor})I.satCursorStroke=I.window:Create('UIStroke',{
Color=Color3.fromRGB(255,255,255),Thickness=2,Transparency=1,Parent=I.satCursor}
)I.mapInteract=I.window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2
.fromScale(1,1),Text='',TextTransparency=1,AutoButtonColor=false,ZIndex=7,Parent
=I.map})I.hueBar=I.window:Create('Frame',{Position=UDim2.fromOffset(l,j),Size=
UDim2.fromOffset(m,k.Y),BackgroundColor3=Color3.fromRGB(255,255,255),
BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,Parent=I.main})I.window:
Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=I.hueBar})I.window:Create(
'UIGradient',{Color=h,Rotation=90,Parent=I.hueBar})I.hueHandle=I.window:Create(
'Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0,0),Size=
UDim2.fromOffset(m+8,8),BackgroundColor3=Color3.fromRGB(255,255,255),
BorderSizePixel=0,ZIndex=4,BackgroundTransparency=1,Parent=I.hueBar})I.window:
Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=I.hueHandle})I.
hueHandleStroke=I.window:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),
Thickness=2,Transparency=1,Parent=I.hueHandle})I.hueInteract=I.window:Create(
'TextButton',{BackgroundTransparency=1,Size=UDim2.new(1,16,1,8),Position=UDim2.
fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),Text='',TextTransparency=1,
AutoButtonColor=false,ZIndex=6,Parent=I.hueBar})I.alphaBar=I.window:Create(
'Frame',{Position=UDim2.fromOffset(n,j),Size=UDim2.fromOffset(o,k.Y),
BackgroundColor3=I.value,BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,
Parent=I.main})I.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=I.
alphaBar})I.alphaGradient=I.window:Create('UIGradient',{Rotation=90,Transparency
=NumberSequence.new{NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1
,1)},Parent=I.alphaBar})I.alphaHandle=I.window:Create('Frame',{AnchorPoint=
Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0,0),Size=UDim2.fromOffset(o+8,8),
BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=4,
BackgroundTransparency=1,Parent=I.alphaBar})I.window:Create('UICorner',{
CornerRadius=UDim.new(1,0),Parent=I.alphaHandle})I.alphaHandleStroke=I.window:
Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Thickness=2,Transparency=1,
Parent=I.alphaHandle})I.alphaInteract=I.window:Create('TextButton',{
BackgroundTransparency=1,Size=UDim2.new(1,16,1,8),Position=UDim2.fromScale(0.5,
0.5),AnchorPoint=Vector2.new(0.5,0.5),Text='',TextTransparency=1,AutoButtonColor
=false,ZIndex=6,Parent=I.alphaBar})I.hexBox=I.window:Create('Frame',{Position=
UDim2.new(0,p,0,j+90),Size=UDim2.new(1,-(p+20),0,30),BackgroundColor3=Color3.
fromRGB(255,255,255),BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,Parent=
I.main})I.window:Create('UICorner',{CornerRadius=UDim.new(0,8),Parent=I.hexBox})
I.hexBoxStroke=I.window:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),
Transparency=1,Parent=I.hexBox})I.hexInput=I.window:Create('TextBox',{Text='#'..
I.value:ToHex():upper(),PlaceholderText=f.t'Smart Input',Size=UDim2.new(1,-14,1,
0),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,BorderSizePixel=0,TextSize=15,TextXAlignment=Enum.
TextXAlignment.Center,ClearTextOnFocus=false,ZIndex=3,TextTransparency=1,Parent=
I.hexBox},{TextColor3='ContentColor',FontFace='Font',PlaceholderColor3=
'PlaceholderColor'})I.alphaBox=I.window:Create('Frame',{Position=UDim2.new(0,p,0
,j+90),Size=UDim2.fromOffset(q,30),BackgroundColor3=Color3.fromRGB(255,255,255),
BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,Parent=I.main})I.window:
Create('UICorner',{CornerRadius=UDim.new(0,8),Parent=I.alphaBox})I.
alphaBoxStroke=I.window:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),
Transparency=1,Parent=I.alphaBox})I.alphaInput=I.window:Create('TextBox',{Text=
tostring(math.round(I.alpha*100))..'%',PlaceholderText='100%',Size=UDim2.new(1,-
10,1,0),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,BorderSizePixel=0,TextSize=15,TextXAlignment=Enum.
TextXAlignment.Center,ClearTextOnFocus=false,ZIndex=3,TextTransparency=1,Parent=
I.alphaBox},{TextColor3='ContentColor',FontFace='Font',PlaceholderColor3=
'PlaceholderColor'})I.window:ConnectFor(I,I.mapInteract.InputBegan,function(J)if
J.UserInputType==Enum.UserInputType.MouseButton1 or J.UserInputType==Enum.
UserInputType.Touch then I:_beginDrag('sat',J.UserInputType==Enum.UserInputType.
MouseButton1)end end)I.window:ConnectFor(I,I.hueInteract.InputBegan,function(J)
if J.UserInputType==Enum.UserInputType.MouseButton1 or J.UserInputType==Enum.
UserInputType.Touch then I:_beginDrag('hue',J.UserInputType==Enum.UserInputType.
MouseButton1)end end)I.window:ConnectFor(I,I.alphaInteract.InputBegan,function(J
)if J.UserInputType==Enum.UserInputType.MouseButton1 or J.UserInputType==Enum.
UserInputType.Touch then I:_beginDrag('alpha',J.UserInputType==Enum.
UserInputType.MouseButton1)end end)I.window:ConnectFor(I,ag.userInputService.
InputEnded,function(J)if(J.UserInputType==Enum.UserInputType.MouseButton1 or J.
UserInputType==Enum.UserInputType.Touch)and I._drag then I:_endDrag()end end)I.
window:ConnectFor(I,I.hexInput.FocusLost,function()local J=G(I.hexInput.Text)if
J then I:Set(J)else I.hexInput.Text='#'..I.value:ToHex():upper()end end)I.window
:ConnectFor(I,I.alphaInput.FocusLost,function()local J=tonumber((I.alphaInput.
Text:gsub('[^%d%.]','')))if J then I:SetAlpha(B(J/100))else I.alphaInput.Text=
tostring(math.round(I.alpha*100))..'%'end end)end function ae._beginDrag(I,J,K)
if not I._isOpen then return end I._drag=J I._dragIsMouse=K I:_setHeld(J)I:
_pump()if I._dragConnection then I._dragConnection:Disconnect()I._dragConnection
=nil end I._dragConnection=ag.runService.RenderStepped:Connect(function()local L
=I._dragIsMouse and not ag.userInputService:IsMouseButtonPressed(Enum.
UserInputType.MouseButton1)if I.window.unloaded or not I._drag or L then if L
then I:_endDrag()return end if I._dragConnection then I._dragConnection:
Disconnect()I._dragConnection=nil end return end I:_pump()end)end function ae.
_endDrag(I)I._drag=nil I:_setHeld(nil)if I._dragConnection then I.
_dragConnection:Disconnect()I._dragConnection=nil end I.window:_siaUsed(I,'set')
I.window:_persist(I)end function ae._setHeld(I,J)local K,L,M=if J=='sat'then
UDim2.fromOffset(16,16)else UDim2.fromOffset(12,12),if J=='hue'then UDim2.
fromOffset(m+12,10)else UDim2.fromOffset(m+8,8),if J=='alpha'then UDim2.
fromOffset(o+12,10)else UDim2.fromOffset(o+8,8)ag.tweenService:Create(I.
satCursor,A,{Size=K}):Play()ag.tweenService:Create(I.hueHandle,A,{Size=L}):Play(
)ag.tweenService:Create(I.alphaHandle,A,{Size=M}):Play()end function ae.
_mouseLocation(I)local J,K=ag.userInputService:GetMouseLocation(),I.window.
screenGui if K and K.IgnoreGuiInset then return J-ag.guiService:GetGuiInset()end
return J end function ae._pump(I)local J,K,L,M=I.hue,I.sat,I.val,I.alpha if I.
_drag=='sat'then local N=I.map.AbsoluteSize if N.X<=0 or N.Y<=0 then return end
local O=I:_mouseLocation()I.sat=B((O.X-I.map.AbsolutePosition.X)/N.X)I.val=1-B((
O.Y-I.map.AbsolutePosition.Y)/N.Y)elseif I._drag=='hue'then local N=I.hueBar.
AbsoluteSize.Y if N<=0 then return end local O=I:_mouseLocation()I.hue=B((O.Y-I.
hueBar.AbsolutePosition.Y)/N)elseif I._drag=='alpha'then local N=I.alphaBar.
AbsoluteSize.Y if N<=0 then return end local O=I:_mouseLocation()I.alpha=1-B((O.
Y-I.alphaBar.AbsolutePosition.Y)/N)else return end if I.hue==J and I.sat==K and
I.val==L and I.alpha==M then return end I.value=Color3.fromHSV(I.hue,I.sat,I.val
)I:_render'drag'I:_fireCallback()end function ae._render(I,J)local K,L,M,N,O,P=
Color3.fromHSV(I.hue,1,1),UDim2.new(I.sat,0,1-I.val,0),UDim2.new(0.5,0,I.hue,0),
UDim2.new(0.5,0,1-I.alpha,0),1-I.alpha,1-0.4*I.alpha if J=='instant'then I.map.
BackgroundColor3=K I.satCursor.Position,I.satCursor.BackgroundColor3=L,I.value I
.hueHandle.Position,I.hueHandle.BackgroundColor3=M,K I.alphaBar.BackgroundColor3
=I.value I.alphaHandle.Position,I.alphaHandle.BackgroundColor3=N,I.value I.
preview.BackgroundColor3=I.value I.previewShadow.Color=I.value if not I.window.
hidden then I.preview.BackgroundTransparency=O I.previewShadow.Transparency=P
end else local Q=if J=='drag'then z else y ag.tweenService:Create(I.map,Q,{
BackgroundColor3=K}):Play()ag.tweenService:Create(I.satCursor,Q,{Position=L,
BackgroundColor3=I.value}):Play()ag.tweenService:Create(I.hueHandle,Q,{Position=
M,BackgroundColor3=K}):Play()ag.tweenService:Create(I.alphaHandle,Q,{Position=N,
BackgroundColor3=I.value}):Play()ag.tweenService:Create(I.alphaBar,y,{
BackgroundColor3=I.value}):Play()local R,S={BackgroundColor3=I.value},{Color=I.
value}if not I.window.hidden then R.BackgroundTransparency=O S.Transparency=P
end ag.tweenService:Create(I.preview,y,R):Play()ag.tweenService:Create(I.
previewShadow,y,S):Play()end if not I.hexInput:IsFocused()then I.hexInput.Text=
'#'..I.value:ToHex():upper()end if not I.alphaInput:IsFocused()then I.alphaInput
.Text=tostring(math.round(I.alpha*100))..'%'end I:_renderInvisible(J~='instant')
end function ae._renderInvisible(I,J)local K=0 if I._isOpen and not I.window.
hidden then K=B((0.12-I.alpha)/0.12)end local L=1-K if J then ag.tweenService:
Create(I.invisibleIcon,x,{ImageTransparency=L}):Play()ag.tweenService:Create(I.
invisibleText,x,{TextTransparency=L}):Play()else I.invisibleIcon.
ImageTransparency=L I.invisibleText.TextTransparency=L end end function ae.
_fireCallback(I)I.window:_runGuarded(I,I.callback,I.value,I.alpha)end function
ae._open(I)if I._isOpen then return end I._isOpen=true I:_setControlsVisible(
true)if I._outsideClickConn then I.window:Disconnect(I._outsideClickConn)end I.
_outsideClickConn=I.window:Connect(ag.userInputService.InputBegan,function(J)if
J.UserInputType~=Enum.UserInputType.MouseButton1 and J.UserInputType~=Enum.
UserInputType.Touch then return end local K,L,M=J.Position,I.main.
AbsolutePosition,I.main.AbsoluteSize if K.X<L.X or K.X>L.X+M.X or K.Y<L.Y or K.Y
>L.Y+M.Y then I:_close()end end)ag.tweenService:Create(I.main,w,{Size=UDim2.new(
1,-20,0,I._openHeight)}):Play()ag.tweenService:Create(I.preview,w,{Position=I.
_previewOpenPos,Size=I._previewOpenSize}):Play()I:_applyPickerVisibility(true,
true)I:_renderInvisible(true)end function ae._close(I)if not I._isOpen then
return end I._isOpen=false if I._outsideClickConn then I.window:Disconnect(I.
_outsideClickConn)I._outsideClickConn=nil end if I._drag then I:_endDrag()end if
I.hexInput:IsFocused()then I.hexInput:ReleaseFocus()end if I.alphaInput:
IsFocused()then I.alphaInput:ReleaseFocus()end I:_applyPickerVisibility(false,
true)I:_renderInvisible(true)ag.tweenService:Create(I.preview,w,{Position=u,Size
=v}):Play()ag.tweenService:Create(I.main,w,{Size=UDim2.new(1,-20,0,i)}):Play()
task.delay(x.Time,function()if not I._isOpen then I:_setControlsVisible(false)
end end)end function ae._applyPickerVisibility(I,J,K)local L={[I.map]={
BackgroundTransparency=if J then 0 else 1},[I.satOverlay]={
BackgroundTransparency=if J then 0 else 1},[I.valOverlay]={
BackgroundTransparency=if J then 0 else 1},[I.mapStroke]={Transparency=if J then
0.9 else 1},[I.satCursor]={BackgroundTransparency=if J then 0 else 1},[I.
satCursorStroke]={Transparency=if J then 0 else 1},[I.hueBar]={
BackgroundTransparency=if J then 0 else 1},[I.hueHandle]={BackgroundTransparency
=if J then 0 else 1},[I.hueHandleStroke]={Transparency=if J then 0 else 1},[I.
alphaBar]={BackgroundTransparency=if J then 0 else 1},[I.alphaHandle]={
BackgroundTransparency=if J then 0 else 1},[I.alphaHandleStroke]={Transparency=
if J then 0 else 1},[I.hexBox]={BackgroundTransparency=if J then 0.9 else 1},[I.
hexBoxStroke]={Transparency=if J then 0.85 else 1},[I.hexInput]={
TextTransparency=if J then 0.4 else 1},[I.alphaBox]={BackgroundTransparency=if J
then 0.9 else 1},[I.alphaBoxStroke]={Transparency=if J then 0.85 else 1},[I.
alphaInput]={TextTransparency=if J then 0.4 else 1}}for M,N in L do if K then ag
.tweenService:Create(M,x,N):Play()else for O,P in N do M[O]=P end end end end
function ae._setControlsVisible(I,J)for K,L in{I.map,I.hueBar,I.alphaBar,I.
hexBox,I.alphaBox}do L.Visible=J end end function ae._applyLayout(I)local J=I.
main.AbsoluteSize.X local K=if J>0 and J<s then'narrow'else'wide'if K==I.
_layoutMode then return end I._layoutMode=K local L=t[K]I._openHeight=L.height I
._previewOpenPos=L.previewPos I._previewOpenSize=L.previewSize I.hexBox.Position
=L.hexPos I.hexBox.Size=L.hexSize I.alphaBox.Position=L.alphaFieldPos I.alphaBox
.Size=L.alphaFieldSize if I._isOpen then ag.tweenService:Create(I.main,w,{Size=
UDim2.new(1,-20,0,I._openHeight)}):Play()ag.tweenService:Create(I.preview,w,{
Position=I._previewOpenPos,Size=I._previewOpenSize}):Play()end end function ae.
Set(I,J,K)I.value=H(J,I.value)I.hue,I.sat,I.val=I.value:ToHSV()I:_render(if I.
_isOpen then'animate'else'instant')if not K then I:_fireCallback()I.window:
_persist(I)end end function ae.SetAlpha(I,J,K)I.alpha=B(if type(J)=='number'then
J else I.alpha)I:_render(if I._isOpen then'animate'else'instant')if not K then I
:_fireCallback()I.window:_persist(I)end end function ae._serialize(I)return I.
value:ToHex()..string.format('%02x',math.clamp(math.round((I.alpha or 1)*255),0,
255))end function ae._deserialize(I,J)local K,L=(tostring(J))if#K>=8 then L=(
tonumber(K:sub(7,8),16)or 255)/255 K=K:sub(1,6)end local M,N=pcall(Color3.
fromHex,K)if not M then return end if L then I:SetAlpha(L,true)end I:Set(N)end
function ae._setShown(I,J,K)local L=I.window if J then L:_revealCommon(I,K)L:
_reveal(I.preview,{BackgroundTransparency=1-I.alpha},K)L:_reveal(I.previewShadow
,{Transparency=1-0.4*I.alpha},K)else L:_hideCommon(I,K)L:_reveal(I.preview,{
BackgroundTransparency=1},K)L:_reveal(I.previewShadow,{Transparency=1},K)if I.
_isOpen then I:_close()end end end c(ae)d(ae)return ae end)()end,[8]=function()
local aa,ab,ac=a(8)local ad return(function(...)local ae={}ae.__index=ae ae.
__type='Console'local af=ab.Parent.Parent.utility local ag,b,c,d,e,f,g,h,i,j,k=
ac(af.moveable),ac(af.locale),120,48,24,17,12,12,1.25,200,Font.fromEnum(Enum.
Font.Code)function ae.new(l,m)m=if typeof(m)=='table'then m else{}local n=
setmetatable({tab=assert(l,'Missing argument #1 (Tab expected)'),window=l.window
,name=m.name or m.Name,description=m.description or m.Description,height=math.
max(tonumber(m.height or m.Height)or c,d),follow=m.follow or m.Follow or false,
maxLines=math.max(tonumber(m.maxLines or m.MaxLines)or j,1),lines={},lineLabels=
{},head=1,nextOrder=1,textDirty=true},ae)n:_build()n:_setLines(m.text or m.Text
or'')if n.description then n.descriptor=ac(ab.Parent.descriptor).new(n.tab,{
description=n.description})end return n end function ae.Get(l)if l.textDirty
then l.text=table.concat(l.lines,'\n')l.textDirty=false end return l.text end
function ae._setLines(l,m)m=if type(m)=='string'then m else tostring(m)table.
clear(l.lines)if m~=''then for n in string.gmatch(m..'\n','([^\n]*)\n')do table.
insert(l.lines,n)end end l:_trim()l:_flush()end function ae._trim(l)local m=#l.
lines-l.maxLines if m<=0 then return end table.move(l.lines,m+1,#l.lines,1)for n
=#l.lines,#l.lines-m+1,-1 do l.lines[n]=nil end end function ae._makeLabel(l)
return l.window:Create('TextLabel',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,FontFace=k,TextSize=h
,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,
TextWrapped=true,LineHeight=i,RichText=false,TextTransparency=l.
_textTransparency or 1,Parent=l.scroll},{TextColor3='ContentColor'})end
local function l(m)return if m==''then' 'else m end function ae._flush(m)m.
textDirty=true for n,o in m.lines do local p=m.lineLabels[n]if not p then p=m:
_makeLabel()m.lineLabels[n]=p end p.LayoutOrder=n p.Text=l(o)p.Visible=true end
for n=#m.lines+1,#m.lineLabels do m.lineLabels[n].Visible=false end m.head=1 m.
nextOrder=#m.lines+1 m:_follow()end function ae._pushLine(m,n)m.textDirty=true
if#m.lines<m.maxLines then table.insert(m.lines,n)local o=#m.lines local p=m.
lineLabels[o]if not p then p=m:_makeLabel()m.lineLabels[o]=p end p.LayoutOrder=m
.nextOrder p.Text=l(n)p.Visible=true m.nextOrder+=1 return end table.move(m.
lines,2,#m.lines,1)m.lines[#m.lines]=n local o=m.lineLabels[m.head]o.LayoutOrder
=m.nextOrder o.Text=l(n)o.Visible=true m.nextOrder+=1 m.head=(m.head%#m.
lineLabels)+1 end function ae._build(m)local n=if m.name then e else 0 m.main=m.
window:Create('Frame',{Size=UDim2.new(1,-20,0,m.height+n+f*2),BorderSizePixel=0,
Name=m.name or'Console',BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,Parent=m.tab.tabPage},{BackgroundTransparency=
'ElementTransparency'})m.stroke=m.window:StyleElementBody(m.main)if m.name then
m.container=m.window:Create('Frame',{Size=UDim2.new(1,-f*2,0,16),Position=UDim2.
new(0,f,0,f),BackgroundTransparency=1,BorderSizePixel=0,Parent=m.main})m.title=m
.window:Create('TextLabel',{Text=b.t(m.name),Size=UDim2.fromScale(1,1),
BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.
TextXAlignment.Left,TextTransparency=1,Parent=m.container},{TextColor3=
'ContentColor',FontFace='Font'})end m.panel=m.window:Create('Frame',{AnchorPoint
=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-f),Size=UDim2.new(1,-f*2,0,m.
height),BorderSizePixel=0,ClipsDescendants=true,BackgroundTransparency=1,Parent=
m.main},{BackgroundColor3='StatBackground'})m.window:Create('UICorner',{Parent=m
.panel},{CornerRadius='ElementCornerRadius'})m.panelStroke=m.window:Create(
'UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=1,Parent=m.
panel},{Color='SurfaceStroke'})m.scroll=m.window:Create('ScrollingFrame',{Size=
UDim2.new(1,-g*2,1,-g*2),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.
new(0.5,0.5),BackgroundTransparency=1,BorderSizePixel=0,AutomaticCanvasSize=Enum
.AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0),ScrollBarThickness=0,
ScrollingDirection=Enum.ScrollingDirection.Y,Parent=m.panel})m.scrollLayout=m.
window:Create('UIListLayout',{FillDirection=Enum.FillDirection.Vertical,
HorizontalAlignment=Enum.HorizontalAlignment.Left,VerticalAlignment=Enum.
VerticalAlignment.Top,SortOrder=Enum.SortOrder.LayoutOrder,Parent=m.scroll})m:
_watchCanvas()end function ae._pin(m)local n=m.scroll if not n or not n.Parent
then return end n.CanvasPosition=Vector2.new(0,n.AbsoluteCanvasSize.Y)end
function ae._follow(m)if not m.follow then return end m:_pin()task.defer(
function()m:_pin()end)end function ae._watchCanvas(m)m.window:ConnectFor(m,m.
scrollLayout:GetPropertyChangedSignal'AbsoluteContentSize',function()if m.follow
then m:_pin()end end)end function ae.Set(m,n)m:_setLines(n)end function ae.
Append(m,n)n=if type(n)=='string'then n else tostring(n)for o in string.gmatch(n
..'\n','([^\n]*)\n')do m:_pushLine(o)end m:_follow()end function ae.Clear(m)
table.clear(m.lines)m:_flush()end function ae.Copy(m)local n=(getgenv and
getgenv().setclipboard)or setclipboard if typeof(n)~='function'then return false
end return(pcall(n,m:Get()))end function ae.SetHeight(m,n)m.height=math.max(
tonumber(n)or c,d)local o=if m.name then e else 0 m.panel.Size=UDim2.new(1,-f*2,
0,m.height)m.main.Size=UDim2.new(1,-20,0,m.height+o+f*2)end function ae.
_setShown(m,n,o)local p=m.window p:_reveal(m.main,{BackgroundTransparency=if n
then p.theme.ElementTransparency or 0 else 1},o)p:_reveal(m.stroke,{Transparency
=if n then p.theme.ElementStrokeTransparency else 1},o)p:_reveal(m.panel,{
BackgroundTransparency=if n then 0 else 1},o)p:_reveal(m.panelStroke,{
Transparency=if n then 0.9 else 1},o)m._textTransparency=if n then 0.15 else 1
for q,r in m.lineLabels do p:_reveal(r,{TextTransparency=m._textTransparency},o)
end if m.title then p:_reveal(m.title,{TextTransparency=if n then 0 else 1},o)
end if m.descriptor then p:_reveal(m.descriptor.titleLabel,{TextTransparency=if
n then 0.7 else 1},o)end end function ae.Remove(m)if m.descriptor then m.
descriptor:Remove()end m.main:Destroy()end ag(ae)return ae end)()end,[9]=
function()local aa,ab,ac=a(9)local ad return(function(...)local ae={}ae.__index=
ae ae.__type='Descriptor'local af=ac(ab.Parent.Parent.utility.locale)function ae
.new(ag,b)b=if typeof(b)=='table'then b else{}local c=setmetatable({tab=assert(
ag,'Missing argument #1 (Tab expected)'),window=ag.window,description=b.
description or b.Description or''},ae)c.main=c.window:Create('Frame',{
AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Size=UDim2.new(1,-30
,0,0),Parent=c.tab.tabPage})c.window:Create('UIListLayout',{SortOrder=Enum.
SortOrder.LayoutOrder,Parent=c.main})c.titleLabel=c.window:Create('TextLabel',{
AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,RichText=true,Size=
UDim2.new(1,-90,0,0),Text=af.t(c.description),TextSize=12,TextWrapped=true,
TextXAlignment=Enum.TextXAlignment.Left,TextTransparency=1,Parent=c.main},{
TextColor3='ContentColor',FontFace='Font'})c.window:Create('Frame',{
BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=1,Size=UDim2.fromOffset(0
,15),Parent=c.main})return c end return ae end)()end,[10]=function()local aa,ab,
ac=a(10)local ad return(function(...)local ae={}ae.__index=ae ae.__type=
'Divider'local af,ag,b,c,d,e,f,g,h=ac(ab.Parent.Parent.utility.moveable),ac(ab.
Parent.Parent.utility.locale),1,12,10,14,12,0.88,0.55 function ae.new(i,j)j=if
typeof(j)=='table'then j else{}local k,l,m=j.spacing or j.Spacing,j.text or j.
Text,i.window.layout.elementSectionInset or 40 local n=setmetatable({tab=assert(
i,'Missing argument #1 (Tab expected)'),window=i.window,text=if l~=nil then
tostring(l)else'',spacing=if type(k)=='number'then math.max(k,0)else c,line=j.
line~=false and j.Line~=false},ae)n.main=n.window:Create('Frame',{Size=UDim2.
new(1,-m,0,0),BorderSizePixel=0,Name='Divider',BackgroundTransparency=1,Parent=n
.tab.tabPage})n.window:Create('UIListLayout',{FillDirection=Enum.FillDirection.
Horizontal,Padding=UDim.new(0,d),SortOrder=Enum.SortOrder.LayoutOrder,
VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Center,Parent=n.main})if n.line then n.left=n:_buildHalf(1)
end if n.text~=''then n:_buildLabel()end n:_applyHeight()return n end function
ae._buildHalf(i,j)local k=i.window:Create('Frame',{Size=UDim2.new(0,0,0,b),
BorderSizePixel=0,LayoutOrder=j,BackgroundTransparency=1,Parent=i.main},{
BackgroundColor3='ContentColor'})i.window:Create('UIFlexItem',{FlexMode=Enum.
UIFlexMode.Fill,Parent=k})return k end function ae._buildLabel(i)i.title=i.
window:Create('TextLabel',{Text=ag.t(i.text),Size=UDim2.fromOffset(0,e),
AutomaticSize=Enum.AutomaticSize.X,BorderSizePixel=0,BackgroundTransparency=1,
TextSize=f,TextXAlignment=Enum.TextXAlignment.Center,LayoutOrder=2,
TextTransparency=1,Parent=i.main},{TextColor3='ContentColor',FontFace='Font'})if
i.line then i.right=i:_buildHalf(3)end end function ae._applyHeight(i)local j,k=
if i.text~=''then e elseif i.line then b else 0,i.window.layout.
elementSectionInset or 40 i.main.Size=UDim2.new(1,-k,0,i.spacing*2+j)end
function ae.Set(i,j)i.text=if j~=nil then tostring(j)else''if i.text~=''and not
i.title then i:_buildLabel()if not i.window.hidden then i:_setShown(true,true)
end end if i.title then i.window:_bindLocale(i.title,'Text',i.text)local k=i.
text~=''i.title.Visible=k if i.right then i.right.Visible=k end end i:
_applyHeight()end function ae._setShown(i,j,k)local l,m=i.window,if j then g
else 1 l:_reveal(i.left,{BackgroundTransparency=m},k)l:_reveal(i.right,{
BackgroundTransparency=m},k)l:_reveal(i.title,{TextTransparency=if j then h else
1},k)end af(ae)return ae end)()end,[11]=function()local aa,ab,ac=a(11)local ad
return(function(...)local ae={}ae.__index=ae ae.__type='Drag'local af=ab.Parent.
Parent.utility local ag,b=ac(af.variables),ac(af.constants)function ae.new(c,d)d
=if typeof(d)=='table'then d else{}local e=setmetatable({window=assert(c,
'Missing argument #1 (Window expected)')},ae)e.drag=e.window:Create('Frame',{
BackgroundTransparency=1,Size=UDim2.fromOffset(150,20),AnchorPoint=Vector2.new(
0.5,0.5),Position=UDim2.new(0.5,0,0.5,e.window.size.Y.Offset/2+15),ZIndex=b.
zIndex.drag,Visible=false,Parent=e.window.screenGui})e.dragCosmetic=e.window:
Create('Frame',{BackgroundColor3=Color3.fromRGB(255,255,255),AnchorPoint=Vector2
.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.3),ZIndex=b.zIndex.drag,
BackgroundTransparency=1,Size=UDim2.fromOffset(0,4),Parent=e.drag})e.window:
Create('UICorner',{CornerRadius=UDim.new(0,20),Parent=e.dragCosmetic})e.window:
CreateGlow(e.dragCosmetic,Color3.fromRGB(255,255,255),10,0.5)e.dragInteract=e.
window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),
TextTransparency=1,ZIndex=b.zIndex.drag,Parent=e.drag})local f,g,h,i=false,
Vector2.zero,(e.window.screenGui)if h and h.IgnoreGuiInset then g=ag.guiService:
GetGuiInset()end local function j()local k,l,m=ag.userInputService and ag.
userInputService:GetMouseLocation()or Vector2.new(0,0),i or Vector2.new(0,0),g
or Vector2.new(0,0)return k+l+m end local function k()local l=j()local m,n=l.X,l
.Y if e.window.settings and e.window.settings.keepOnScreen then local o,p,q=e.
window.main.AbsoluteSize,e.window.screenGui.AbsoluteSize,8 local r,s=o.X/2,o.Y/2
m=math.clamp(m,r+q,math.max(r+q,p.X-r-q))n=math.clamp(n,s+q,math.max(s+q,p.Y-s-q
))end local o,p=UDim2.fromOffset(m,n),UDim2.fromOffset(m,n+(e.window.main.Size.Y
.Offset/2+15))return o,p end e.window:Connect(e.drag.MouseEnter,function()if not
f and not e.window.hidden then ag.tweenService:Create(e.dragCosmetic,TweenInfo.
new(0.25,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{BackgroundTransparency
=0.5,Size=UDim2.new(0,120,0,4)}):Play()end end)e.window:Connect(e.drag.
MouseLeave,function()if not f and not e.window.hidden then ag.tweenService:
Create(e.dragCosmetic,TweenInfo.new(0.25,Enum.EasingStyle.Back,Enum.
EasingDirection.Out),{BackgroundTransparency=0.7,Size=UDim2.new(0,100,0,4)}):
Play()end end)local function l()if not f then return end f=false if not e.window
:_interactive()then return end ag.tweenService:Create(e.dragCosmetic,TweenInfo.
new(0.35,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.new(0,100,0
,4),BackgroundTransparency=0.7}):Play()local m,n,o=TweenInfo.new(0.3,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out),k()ag.tweenService:Create(e.window.
main,m,{Position=n}):Play()ag.tweenService:Create(e.drag,m,{Position=o}):Play()
end e.window:Connect(e.dragInteract.InputBegan,function(m,n)if n then return end
local o=m.UserInputType.Name if o=='MouseButton1'or o=='Touch'then if not e.
window:_interactive()then return end f=true if h and h.IgnoreGuiInset then g=ag.
guiService:GetGuiInset()end i=e.window.main.AbsolutePosition+e.window.main.
AbsoluteSize*e.window.main.AnchorPoint-ag.userInputService:GetMouseLocation()if
not e.window.hidden then ag.tweenService:Create(e.dragCosmetic,TweenInfo.new(
0.35,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.new(0,110,0,4),
BackgroundTransparency=0}):Play()end end end)e.window:Connect(ag.
userInputService.InputEnded,function(m)local n=m.UserInputType.Name if n==
'MouseButton1'or n=='Touch'then l()end end)e.window:Connect(ag.userInputService.
WindowFocusReleased,l)local m,n=1e-7,1e-60 e.window:Connect(ag.runService.
RenderStepped,function(o)if not f then return end if not e.window:_interactive()
then l()return end local p,q=k()e.window.main.Position=e.window.main.Position:
Lerp(p,1-m^o)e.drag.Position=e.drag.Position:Lerp(q,1-n^o)end)return e end
return ae end)()end,[12]=function()local aa,ab,ac=a(12)local ad return(function(
...)local ae={}ae.__index=ae ae.__type='Dropdown'local af=ab.Parent.Parent.
utility local ag,b,c,d,e,f,g,h=ac(af.variables),ac(af.functions),ac(af.image),
ac(af.constants),ac(af.locale),ac(af.HapticEngine),ac(af.windowSizing),ac(af.
lockable)local i,j,k,l,m,n,o,p,q,r,s,t,u,v,w=d.icons.chevron,d.icons.check,d.
icons.dot,d.icons.search,UDim.new(0,12),UDim.new(0,7),30,38,38,5,2,41,6,7,6
local x,y,z,A,B,C,D=v+w,4,22,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),0.4,TweenInfo.new(0.35,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out)local function E(F)local G,H={},{}for I,J in F do if typeof(
J)=='string'and not G[J]then G[J]=true table.insert(H,J)end end return H end
local function F(G,H)if G==nil then return{}end if typeof(G)=='string'then
return{G}end if typeof(G)=='table'then local I=E(G)if not H and#I>1 then return{
I[1]}end return I end return{}end local function G(H,I)local J={}for K,L in H do
if table.find(I,L)then table.insert(J,L)end end return J end local function H(I,
J)if#I~=#J then return false end for K,L in I do if not table.find(J,L)then
return false end end return true end function ae.new(I,J)J=if typeof(J)=='table'
then J else{}local K,L=J.options or J.Options or{},J.multiSelect or J.
MultiSelect or J.MultipleOptions or false local M=setmetatable({tab=assert(I,
'Missing argument #1 (Tab expected)'),window=I.window,name=J.name or J.Name or
'Dropdown',icon=J.icon or J.Icon,description=J.description or J.Description,
forgetState=J.forgetState or J.ForgetState or I.forgetState,flag=J.flag or J.
Flag or(not(J.forgetState or J.ForgetState or I.forgetState)and b.
deriveFlagFromName(J.name or J.Name or'Dropdown')or nil),callback=J.callback or
J.Callback or function()end,options=E(K),multiSelect=L,placeholderText=e.
resolve(J.placeholder or J.Placeholder or'None'),value=F(J.value or J.Value or J
.currentOption or J.CurrentOption,L),_isOpen=false,_optionFrames={}},ae)M.
_desiredValue=M.value M.value=G(M.value,M.options)M.window:_registerControl(M)M.
main=M.window:Create('Frame',{Size=UDim2.new(1,-20,0,41),BorderSizePixel=0,Name=
M.name,BackgroundTransparency=1,Parent=M.tab.tabPage})M.top=M.window:Create(
'Frame',{Size=UDim2.new(1,0,0,41),Position=UDim2.fromScale(0,0),BorderSizePixel=
0,BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,ZIndex=1
,Parent=M.main},{BackgroundTransparency='ElementTransparency'})M.stroke=M.window
:StyleElementBody(M.top)M.hoverOverlay=M.window:CreateHoverOverlay(M.top)M.
flashTarget=M.top M.container=M.window:Create('Frame',{BorderSizePixel=0,Parent=
M.top,Size=UDim2.new(0,170,0,16),Position=UDim2.new(0,20,0.5,0),AnchorPoint=
Vector2.new(0,0.5),BackgroundTransparency=1,ZIndex=5})M.containerLayout=M.window
:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.
Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=
Enum.HorizontalAlignment.Left,Parent=M.container})if M.icon then M.iconLabel=M.
window:Create('ImageLabel',{Image=M.icon,Size=UDim2.fromOffset(16,16),
BorderSizePixel=0,BackgroundTransparency=1,ImageTransparency=1,ZIndex=5,Parent=M
.container},{ImageColor3='ContentColor'})end M.title=M.window:Create('TextLabel'
,{Text=e.t(M.name),Size=UDim2.fromOffset(150,16),BorderSizePixel=0,
BackgroundTransparency=1,TextSize=16,AutomaticSize=Enum.AutomaticSize.X,
TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,LayoutOrder=1,
TextTransparency=1,ZIndex=5,Parent=M.container},{TextColor3='ContentColor',
FontFace='Font'})M.selectedLabel=M.window:Create('TextLabel',{AnchorPoint=
Vector2.new(1,0.5),Position=UDim2.new(1,-41,0.5,0),Size=UDim2.fromOffset(168,15)
,BorderSizePixel=0,BackgroundTransparency=1,TextSize=15,TextXAlignment=Enum.
TextXAlignment.Right,TextWrapped=true,TextTransparency=1,ZIndex=5,Parent=M.top},
{TextColor3='ContentColor',FontFace='Font'})M.chevron=M.window:Create(
'ImageLabel',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-18,0.5,0),
Size=UDim2.fromOffset(16,16),BorderSizePixel=0,BackgroundTransparency=1,Image=
'rbxassetid://'..tostring(i),Rotation=180,ImageTransparency=1,ZIndex=5,Parent=M.
top},{ImageColor3='ContentColor'})M.interact=M.window:Create('TextButton',{
BackgroundTransparency=1,Size=UDim2.new(1,0,0,41),Position=UDim2.fromScale(0,0),
BorderSizePixel=0,Text='',TextTransparency=1,ZIndex=10,AutoButtonColor=false,
Parent=M.main})M.panel=M.window:Create('Frame',{AnchorPoint=Vector2.new(1,1),
Position=UDim2.new(1,0,1,0),Size=UDim2.new(1,0,1,-(t+u)),BorderSizePixel=0,
ClipsDescendants=true,BackgroundColor3=Color3.fromRGB(255,255,255),ZIndex=1,
BackgroundTransparency=1,Parent=M.main})M.panelStroke=M.window:
StyleElementPanel(M.panel)M.window:Create('UIListLayout',{Padding=UDim.new(0,5),
FillDirection=Enum.FillDirection.Vertical,VerticalAlignment=Enum.
VerticalAlignment.Top,HorizontalAlignment=Enum.HorizontalAlignment.Center,
SortOrder=Enum.SortOrder.LayoutOrder,Parent=M.panel})M.window:Create('UIPadding'
,{PaddingTop=UDim.new(0,v),PaddingBottom=UDim.new(0,w),Parent=M.panel})M:
_buildSearch()M:_buildActions()M.list=M.window:Create('ScrollingFrame',{Active=
true,Size=UDim2.new(1,0,0,0),BorderSizePixel=0,BackgroundTransparency=1,
ClipsDescendants=true,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.
new(),ScrollBarImageColor3=Color3.fromRGB(240,240,240),ScrollBarThickness=3,
ScrollBarImageTransparency=1,ScrollingDirection=Enum.ScrollingDirection.Y,
LayoutOrder=3,ZIndex=1,Parent=M.panel})M.window:Create('UIFlexItem',{FlexMode=
Enum.UIFlexMode.Fill,Parent=M.list})M.window:ConnectFor(M,M.list:
GetPropertyChangedSignal'CanvasPosition',function()M:_syncScrollHint()end)M.
window:ConnectFor(M,M.list:GetPropertyChangedSignal'AbsoluteCanvasSize',function
()M:_syncScrollHint()end)M.window:ConnectFor(M,M.list:GetPropertyChangedSignal
'AbsoluteWindowSize',function()M:_syncScrollHint()end)M.listLayout=M.window:
Create('UIListLayout',{Padding=UDim.new(0,5),SortOrder=Enum.SortOrder.
LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center,Parent=M.list})M
.window:Create('UIPadding',{PaddingTop=UDim.new(0,s),PaddingBottom=UDim.new(0,s)
,Parent=M.list})M.emptyLabel=M.window:Create('TextLabel',{Name='Empty',Size=
UDim2.new(1,-12,0,q),BackgroundTransparency=1,Text=e.t'No matches',TextSize=14,
TextTransparency=0.55,Visible=false,LayoutOrder=1,Parent=M.list},{TextColor3=
'ContentColor',FontFace='Font'})local function N(O)return table.find(M.value,O)
~=nil end local function O(P,Q)local R=N(P.name)local S,T,U,V=if M._isOpen then(
R and 0.9 or 0.95)else 1,if M._isOpen then(R and 0 or 0.3)else 1,if M._isOpen
then(R and 0 or 0.7)else 1,if M._isOpen then(R and 0.85 or 0.93)else 1 c.assign(
P.checkIcon,'Image',if R then j else k)if Q then local W=TweenInfo.new(0.3,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out)ag.tweenService:Create(P.frame,
W,{BackgroundTransparency=S}):Play()ag.tweenService:Create(P.title,W,{
TextTransparency=T}):Play()ag.tweenService:Create(P.checkIcon,W,{
ImageTransparency=U}):Play()ag.tweenService:Create(P.stroke,W,{Transparency=V}):
Play()else P.frame.BackgroundTransparency=S P.title.TextTransparency=T P.
checkIcon.ImageTransparency=U P.stroke.Transparency=V end end local function P()
if M.multiSelect then local Q=#M.value if Q==0 then M.selectedLabel.Text=M.
placeholderText elseif Q==1 then M.selectedLabel.Text=M.value[1]else M.
selectedLabel.Text=e.resolve'Various'end else M.selectedLabel.Text=M.value[1]or
M.placeholderText end end M._renderOptionState=O M._updateSelectedLabel=P
local function Q(R)local S=M.window:Create('Frame',{Size=UDim2.new(1,-12,0,q),
BorderSizePixel=0,LayoutOrder=#M._optionFrames+1,BackgroundTransparency=1,Parent
=M.list},{BackgroundColor3='DropdownHighlight'})local T,U,V,W=M.window:Create(
'UICorner',{CornerRadius=n,Parent=S}),M.window:Create('UIStroke',{Color=Color3.
fromRGB(255,255,255),Transparency=1,Parent=S}),M.window:Create('TextButton',{
BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Text='',TextTransparency=1,
ZIndex=50,Parent=S}),M.window:Create('Frame',{AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,14,0.5,0),Size=UDim2.fromOffset(170,16),BorderSizePixel=0,
BackgroundTransparency=1,ZIndex=5,Parent=S})M.window:Create('UIListLayout',{
Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.
LayoutOrder,Parent=W})local X,Y=M.window:Create('ImageLabel',{Image=
'rbxassetid://'..tostring(j),Size=UDim2.fromOffset(16,16),BorderSizePixel=0,
BackgroundTransparency=1,ImageTransparency=1,ZIndex=5,Parent=W},{ImageColor3=
'ContentColor'}),M.window:Create('TextLabel',{Text=R,Size=UDim2.fromOffset(170,
16),BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.
TextXAlignment.Left,TextWrapped=true,LayoutOrder=1,TextTransparency=1,ZIndex=5,
Parent=W},{TextColor3='ContentColor',FontFace='Font'})local Z={name=R,frame=S,
interact=V,title=Y,checkIcon=X,container=W,stroke=U,corner=T,connections={}}
table.insert(Z.connections,M.window:ConnectFor(M,S.MouseEnter,function()if not M
._isOpen or not M.window:_interactive()then return end if N(Z.name)then return
end ag.tweenService:Create(S,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{BackgroundTransparency=0.9}):Play()ag.tweenService:Create(
Y,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{
TextTransparency=0.15}):Play()end))table.insert(Z.connections,M.window:
ConnectFor(M,S.MouseLeave,function()if not M._isOpen then return end if N(Z.name
)then return end ag.tweenService:Create(S,TweenInfo.new(0.2,Enum.EasingStyle.
Quint,Enum.EasingDirection.Out),{BackgroundTransparency=0.95}):Play()ag.
tweenService:Create(Y,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{TextTransparency=0.3}):Play()end))table.insert(Z.
connections,M.window:ConnectFor(M,V.MouseButton1Click,function()if not M._isOpen
then return end f.click()local _=N(Z.name)if not M.multiSelect then if _ then M:
_close()return end table.clear(M.value)table.insert(M.value,Z.name)else if _
then local ah=table.find(M.value,Z.name)if ah then table.remove(M.value,ah)end
else table.insert(M.value,Z.name)end end M._desiredValue=table.clone(M.value)for
ah,ai in M._optionFrames do O(ai,true)end P()local ah=table.find(M.options,R)M.
window:_siaUsed(M,'pick',if ah and#M.options>1 then(ah-1)/(#M.options-1)else 0)M
.window:_runGuarded(M,M.callback,M:_callbackValue())M.window:_persist(M)if not M
.multiSelect then task.wait(0.1)M:_close()end end))return Z end M._buildOption=Q
for ah,ai in M.options do local R=Q(ai)table.insert(M._optionFrames,R)end P()M:
_updateCorners()M.window:ConnectFor(M,M.interact.MouseButton1Click,function()f.
click()if M._isOpen then M:_close()else M:_open()end end)M.window:ConnectFor(M,M
.main.MouseEnter,function()if M._isOpen or not M.window:_interactive()then
return end ag.tweenService:Create(M.title,B,{TextColor3=M.window.theme.
ElementTextHoverColor}):Play()ag.tweenService:Create(M.hoverOverlay,B,{
BackgroundTransparency=0.97}):Play()ag.tweenService:Create(M.stroke,B,{
Transparency=M.window.theme.ElementStrokeHoverTransparency,Color=M.window.theme.
ElementStrokeHover}):Play()end)M.window:ConnectFor(M,M.main.MouseLeave,function(
)ag.tweenService:Create(M.title,B,{TextColor3=M.window.theme.ContentColor}):
Play()ag.tweenService:Create(M.hoverOverlay,B,{BackgroundTransparency=1}):Play()
ag.tweenService:Create(M.stroke,B,{Transparency=M.window.theme.
ElementStrokeTransparency,Color=M.window.theme.ElementStroke}):Play()end)if M.
description then M.descriptor=ac(ab.Parent.descriptor).new(M.tab,{description=M.
description})end return M end function ae._callbackValue(ah)if ah.multiSelect
then return table.clone(ah.value)end return ah.value[1]end function ae.
_buildSearch(ah)ah._searchOpen=false ah.searchbar=ah.window:Create('Frame',{Name
='Search',Size=UDim2.new(1,-12,0,o),BorderSizePixel=0,BackgroundColor3=Color3.
fromRGB(255,255,255),BackgroundTransparency=1,LayoutOrder=1,ClipsDescendants=
false,ZIndex=1,Parent=ah.panel})ah.window:Create('UICorner',{CornerRadius=UDim.
new(0,12),Parent=ah.searchbar})ah.searchStroke=ah.window:Create('UIStroke',{
Color=Color3.fromRGB(255,255,255),Transparency=1,Parent=ah.searchbar})ah.
searchShadow=ah.window:CreateGlow(ah.searchbar,Color3.fromRGB(255,255,255),20,1)
ah.searchToggle=ah.window:Create('TextButton',{BackgroundTransparency=1,Size=
UDim2.fromScale(1,1),Text='',TextTransparency=1,ZIndex=51,Parent=ah.searchbar})
ah.searchInput=ah.window:Create('TextBox',{Text='',PlaceholderText=e.t
'Search...',Size=UDim2.new(1,-58,0,16),Position=UDim2.new(0,44,0.5,0),
AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,TextSize=16,
TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,TextEditable=
false,Interactable=false,ZIndex=52,TextTransparency=1,Parent=ah.searchbar},{
TextColor3='ContentColor',FontFace='Font',PlaceholderColor3='PlaceholderColor'})
ah.searchIcon=ah.window:Create('ImageButton',{Image='rbxassetid://'..tostring(l)
,Size=UDim2.fromOffset(20,20),Position=UDim2.new(0,24,0.5,0),AnchorPoint=Vector2
.new(0.5,0.5),BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit,
AutoButtonColor=false,ZIndex=53,ImageTransparency=1,Parent=ah.searchbar},{
ImageColor3='ContentColor'})ah.window:ConnectFor(ah,ah.searchToggle.
MouseButton1Click,function()if not ah._searchOpen then ah:_expandSearch()end end
)ah.window:ConnectFor(ah,ah.searchIcon.MouseButton1Click,function()if ah.
_searchOpen then ah:_collapseSearch()else ah:_expandSearch()end end)ah.window:
ConnectFor(ah,ah.searchInput:GetPropertyChangedSignal'Text',function()ah:
_applyFilter(ah.searchInput.Text)end)ah.window:ConnectFor(ah,ah.searchInput.
FocusLost,function()if ah.searchInput.Text==''then ah:_collapseSearch()end end)
end function ae._expandSearch(ah)if ah._searchOpen then return end ah.
_searchOpen=true ah.searchInput.TextEditable=true ah.searchInput.Interactable=
true ag.tweenService:Create(ah.searchbar,D,{Size=UDim2.new(1,-12,0,p),
BackgroundTransparency=0.92}):Play()ag.tweenService:Create(ah.searchStroke,D,{
Transparency=0.86}):Play()ag.tweenService:Create(ah.searchShadow,D,{Transparency
=0.92}):Play()ag.tweenService:Create(ah.searchInput,D,{TextTransparency=0.3}):
Play()ah:_resizeToOptions()ah.searchInput:CaptureFocus()end function ae.
_collapseSearch(ah)if not ah._searchOpen then return end ah._searchOpen=false ah
.searchInput.TextEditable=false ah.searchInput.Interactable=false ah.searchInput
:ReleaseFocus()ah.searchInput.Text=''ag.tweenService:Create(ah.searchbar,D,{Size
=UDim2.new(1,-12,0,o),BackgroundTransparency=1}):Play()ag.tweenService:Create(ah
.searchStroke,D,{Transparency=1}):Play()ag.tweenService:Create(ah.searchShadow,D
,{Transparency=1}):Play()ag.tweenService:Create(ah.searchInput,D,{
TextTransparency=1}):Play()ah:_resizeToOptions()end function ae._applyFilter(ah,
ai)ai=string.lower(ai or'')local I=0 for J,K in ah._optionFrames do local L=ai==
''or string.find(string.lower(K.name),ai,1,true)~=nil K.frame.Visible=L if L
then I+=1 end end ah.emptyLabel.Visible=I==0 and ai~=''ah:_updateCorners()ah:
_resizeToOptions()ah:_syncScrollHint()end function ae._syncScrollHint(ah)local
ai,I,J=ah.list.AbsoluteCanvasSize,ah.list.AbsoluteWindowSize,ah.list.
CanvasPosition if not ai or not I or not J then return end local K=ah._isOpen
and I.Y>0 and ai.Y-(J.Y+I.Y)>1 ag.tweenService:Create(ah.list,A,{
ScrollBarImageTransparency=if K then C else 1}):Play()end function ae.
_visibleOptions(ah)local ai={}for I,J in ah._optionFrames do if J.frame.Visible
then table.insert(ai,J.name)end end return ai end function ae._buildActions(ah)
if not ah.multiSelect then return end ah.actions=ah.window:Create('Frame',{Name=
'Actions',Size=UDim2.new(1,-12,0,z),BackgroundTransparency=1,LayoutOrder=2,
Parent=ah.panel})ah.window:Create('UIListLayout',{Padding=UDim.new(0,12),
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=ah.actions}
)local function ai(I,J,K)local L=ah.window:Create('TextButton',{AutomaticSize=
Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,z),BackgroundTransparency=1,Text=e.
t(I),TextSize=13,TextTransparency=0.45,LayoutOrder=J,Parent=ah.actions},{
TextColor3='ContentColor',FontFace='Font'})ah.window:ConnectFor(ah,L.MouseEnter,
function()ag.tweenService:Create(L,A,{TextTransparency=0.15}):Play()end)ah.
window:ConnectFor(ah,L.MouseLeave,function()ag.tweenService:Create(L,A,{
TextTransparency=0.45}):Play()end)ah.window:ConnectFor(ah,L.MouseButton1Click,
function()K()ah:_afterBulkChange()end)return L end ai('Select all',1,function()
local I=ah:_visibleOptions()for J,K in I do if not table.find(ah.value,K)then
table.insert(ah.value,K)end end end)ai('Clear',2,function()local I=ah:
_visibleOptions()for J=#ah.value,1,-1 do if table.find(I,ah.value[J])then table.
remove(ah.value,J)end end end)end function ae._afterBulkChange(ah)ah.
_desiredValue=table.clone(ah.value)for ai,I in ah._optionFrames do ah.
_renderOptionState(I,true)end ah:_updateSelectedLabel()ah:_updateCorners()ah.
window:_runGuarded(ah,ah.callback,ah:_callbackValue())ah.window:_persist(ah)f.
click()end function ae._resizeToOptions(ah)if not ah._isOpen then return end ag.
tweenService:Create(ah.main,D,{Size=UDim2.new(1,-20,0,ah:_openHeight())}):Play()
end function ae._updateCorners(ah)local ai={}for I,J in ah._optionFrames do if J
.frame.Visible then table.insert(ai,J)end end for I,J in ai do local K,L=if I==1
then m else n,if I==#ai then m else n J.corner.TopLeftRadius=K J.corner.
TopRightRadius=K J.corner.BottomLeftRadius=L J.corner.BottomRightRadius=L end
end local function ah(ai)return ai*q+math.max(0,ai-1)*r+s*2 end local function
ai(I)return math.max(math.floor((I-s*2+r)/(q+r)),1)end function ae._pageHeight(I
)local J=I.window.size return g.pageHeight(J and J.Y.Offset,I.window.layout.mode
)end function ae._openHeight(I)local J=0 for K,L in I._optionFrames do if L.
frame.Visible then J+=1 end end local K=if I._searchOpen then p else o local L,M
=t+u+x+K+r+(if I.actions then z+r else 0),I:_pageHeight()local N=math.min(math.
max(J,1),y,ai(M-L))return math.min(L+ah(N),M)end function ae._open(I)if I.
_isOpen then return end I._isOpen=true if I._outsideClickConn then I.window:
Disconnect(I._outsideClickConn)end I._outsideClickConn=I.window:Connect(ag.
userInputService.InputBegan,function(J)if J.UserInputType~=Enum.UserInputType.
MouseButton1 and J.UserInputType~=Enum.UserInputType.Touch then return end local
K,L,M=J.Position,I.main.AbsolutePosition,I.main.AbsoluteSize if K.X<L.X or K.X>L
.X+M.X or K.Y<L.Y or K.Y>L.Y+M.Y then I:_close()end end)ag.tweenService:Create(I
.main,TweenInfo.new(0.5,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{
Size=UDim2.new(1,-20,0,I:_openHeight())}):Play()ag.tweenService:Create(I.chevron
,TweenInfo.new(0.7,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{
Rotation=0}):Play()ag.tweenService:Create(I.panel,TweenInfo.new(0.4,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out),{BackgroundTransparency=I.window.
theme.ElementTransparency or 0}):Play()ag.tweenService:Create(I.panelStroke,
TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency
=I.window.theme.ElementStrokeTransparency}):Play()ag.tweenService:Create(I.
searchIcon,TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{
ImageTransparency=0.5}):Play()for J,K in I._optionFrames do I.
_renderOptionState(K,true)end I:_syncScrollHint()I:_bringIntoView()end function
ae._bringIntoView(I)local J=I.tab and I.tab.tabPage if not J then return end
local K,L,M,N=J.AbsoluteWindowSize,J.CanvasPosition,J.AbsolutePosition,I.main.
AbsolutePosition if not K or not L or not M or not N or K.Y<=0 then return end
local O=N.Y-M.Y+L.Y local P=O+I:_openHeight()local Q=P-(L.Y+K.Y)if Q<=0 then
return end local R=math.min(L.Y+Q+8,O)ag.tweenService:Create(J,TweenInfo.new(0.4
,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{CanvasPosition=Vector2.new(L.
X,R)}):Play()end function ae._close(I)if not I._isOpen then return end I._isOpen
=false if I._outsideClickConn then I.window:Disconnect(I._outsideClickConn)I.
_outsideClickConn=nil end I:_collapseSearch()I:_syncScrollHint()ag.tweenService:
Create(I.chevron,TweenInfo.new(0.7,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out),{Rotation=180}):Play()ag.tweenService:Create(I.panel,
TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{
BackgroundTransparency=1}):Play()ag.tweenService:Create(I.panelStroke,TweenInfo.
new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=1}):Play(
)ag.tweenService:Create(I.searchIcon,TweenInfo.new(0.4,Enum.EasingStyle.Quint,
Enum.EasingDirection.Out),{ImageTransparency=1}):Play()for J,K in I.
_optionFrames do I._renderOptionState(K,true)end ag.tweenService:Create(I.main,
TweenInfo.new(0.5,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=
UDim2.new(1,-20,0,41)}):Play()end function ae._destroyOption(I,J)if J.
connections then for K,L in J.connections do local M=table.find(I.connections,L)
if M then table.remove(I.connections,M)end I.window:Disconnect(L)end J.
connections=nil end I.window:DestroySubtree(J.frame)end function ae.
_deriveSelection(I)local J=I.value I.value=G(I._desiredValue or I.value,I.
options)return not H(I.value,J)end function ae._reindexOptions(I)for J,K in I.
_optionFrames do K.frame.LayoutOrder=J end end function ae._rebindOption(I,J,K,L
)J.name=K J.title.Text=K J.frame.LayoutOrder=L end function ae.
_destroyOptionsFrom(I,J)local K,L={},{}for M=#I._optionFrames,J,-1 do local N=I.
_optionFrames[M]table.insert(K,N.frame)if N.connections then table.move(N.
connections,1,#N.connections,#L+1,L)N.connections=nil end I._optionFrames[M]=nil
end I.window:DisconnectMany(I,L)I.window:DestroySubtrees(K)end function ae.
Refresh(I,J)I.options=E(J or{})local K,L,M=I:_deriveSelection(),#I._optionFrames
,#I.options for N=1,math.min(L,M)do I:_rebindOption(I._optionFrames[N],I.options
[N],N)end for N=L+1,M do local O=I._buildOption(I.options[N])O.frame.LayoutOrder
=N table.insert(I._optionFrames,O)end if M<L then I:_destroyOptionsFrom(M+1)end
for N,O in I._optionFrames do I._renderOptionState(O,false)end I.
_updateSelectedLabel()I:_applyFilter(if I._searchOpen then I.searchInput.Text
else'')if K then I.window:_runGuarded(I,I.callback,I:_callbackValue())I.window:
_persist(I)end end function ae.Add(I,J)if typeof(J)~='string'or J==''then return
end if table.find(I.options,J)then return end table.insert(I.options,J)local K=I
._buildOption(J)table.insert(I._optionFrames,K)local L=I:_deriveSelection()if I.
_isOpen then I._renderOptionState(K,true)end I:_applyFilter(if I._searchOpen
then I.searchInput.Text else'')if L then I._updateSelectedLabel()I.window:
_runGuarded(I,I.callback,I:_callbackValue())I.window:_persist(I)end end function
ae.Remove(I,J)local K=table.find(I.options,J)if not K then return end table.
remove(I.options,K)for L,M in I._optionFrames do if M.name==J then I:
_destroyOption(M)table.remove(I._optionFrames,L)I:_reindexOptions()break end end
if I._desiredValue then local L=table.find(I._desiredValue,J)if L then table.
remove(I._desiredValue,L)end end local L=table.find(I.value,J)if L then table.
remove(I.value,L)I._updateSelectedLabel()I.window:_runGuarded(I,I.callback,I:
_callbackValue())I.window:_persist(I)end I:_applyFilter(if I._searchOpen then I.
searchInput.Text else'')end function ae.Set(I,J,K)local L=F(J,I.multiSelect)I.
_desiredValue=L I.value=G(L,I.options)for M,N in I._optionFrames do I.
_renderOptionState(N,true)end I._updateSelectedLabel()if not K then I.window:
_runGuarded(I,I.callback,I:_callbackValue())I.window:_persist(I)end end function
ae._setShown(I,J,K)local L=I.window L:_reveal(I.stroke,{Transparency=if J then L
.theme.ElementStrokeTransparency else 1},K)L:_reveal(I.title,{TextTransparency=
if J then 0 else 1},K)L:_reveal(I.top,{BackgroundTransparency=if J then(L.theme.
ElementTransparency or 0)else 1},K)if I.iconLabel then L:_reveal(I.iconLabel,{
ImageTransparency=if J then 0 else 1},K)end if I.descriptor then L:_reveal(I.
descriptor.titleLabel,{TextTransparency=if J then 0.7 else 1},K)end L:_reveal(I.
selectedLabel,{TextTransparency=if J then 0.5 else 1},K)L:_reveal(I.chevron,{
ImageTransparency=if J then 0.5 else 1},K)if not J and I._isOpen then I:_close()
end end function ae.MoveTo(I,J)I.tab:_moveElement(I,J)end function ae.MoveToTop(
I)I.tab:_moveElement(I,1)end function ae.MoveToBottom(I)I.tab:_moveElement(I,#I.
tab.elements)end function ae.MoveUp(I)local J=table.find(I.tab.elements,I)if J
then I.tab:_moveElement(I,J-1)end end function ae.MoveDown(I)local J=table.find(
I.tab.elements,I)if J then I.tab:_moveElement(I,J+1)end end h(ae)return ae end)(
)end,[13]=function()local aa,ab,ac=a(13)local ad return(function(...)local ae={}
ae.__index=ae ae.__type='Group'local af,ag,ah,ai,b,c=ac(ab.Parent.Parent.utility
.moveable),ac(ab.Parent.Parent.utility.log),ac(ab.Parent.Parent.utility.ordering
),ac(ab.Parent.Parent.utility.pageHeading),8,{button=true,toggle=true,stat=true,
slider=true}function ae.new(d,e)e=if typeof(e)=='table'then e else{}local f=
string.lower(e.direction or e.Direction or'row')local g=f=='column'or f==
'vertical'local h=not g local i=if h then Enum.FillDirection.Horizontal else
Enum.FillDirection.Vertical local j,k=setmetatable({tab=assert(d,
'Missing argument #1 (Tab expected)'),window=d.window,direction=i,compact=h,
forgetState=d.forgetState,elements={}},ae),d.direction==Enum.FillDirection.
Horizontal j.main=j.window:Create('Frame',{Name='Group',BackgroundTransparency=1
,BorderSizePixel=0,AutomaticSize=Enum.AutomaticSize.Y,Size=if h then UDim2.new(1
,-20,0,0)else UDim2.new(1,0,0,0),Parent=j.tab.tabPage})if k then j.main.Size=
UDim2.new(0,0,0,0)j.window:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Fill,
Parent=j.main})end j.tabPage=j.main j.layout=j.window:Create('UIListLayout',{
FillDirection=i,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,b),
VerticalAlignment=if h then Enum.VerticalAlignment.Center else Enum.
VerticalAlignment.Top,HorizontalAlignment=if h then Enum.HorizontalAlignment.
Left else Enum.HorizontalAlignment.Center,Parent=j.main})return j end function
ae._add(d,e,f)if d.compact and not c[e]then ag.warn(`Rayfield: a row only holds compact elements (button/toggle/stat/slider), ignoring '{
e}'. Use a column for it.`)return nil end local g=ac(ab.Parent[e]).new(d,f)if d.
_apolloPanelRows and g.stroke and g.stroke.Parent then local h=g.stroke.Parent
local i=h:FindFirstChildOfClass'UIGradient'if i then i.Transparency=
NumberSequence.new(1)end g.stroke.Enabled=false end ai.collapse(d,g)table.
insert(d.elements,g)if d.window._sia then d.window:_siaElement(g,e)end ah(g,#d.
elements*10)d.window:_restoreLate(g)if d.compact then d:_wrapChild(g)end d:
_reflowRow()if not d.window.hidden then g:_setShown(true,true)end return g end
function ae._reflowRow(d)if d.direction~=Enum.FillDirection.Horizontal then
return end local e=#d.elements>0 for f,g in d.elements do if g.__type~='Group'
then e=false break end end d.layout.Padding=if e then UDim.new(0,-10)else UDim.
new(0,b)end function ae._wrapChild(d,e)d.layout.Wraps=true d.layout.
HorizontalFlex=Enum.UIFlexAlignment.Fill e._widthManaged=true local f=if e.
_minWidth then e:_minWidth()else 0 if f>0 then e.main.AutomaticSize=Enum.
AutomaticSize.None e.main.Size=UDim2.new(0,f,e.main.Size.Y.Scale,e.main.Size.Y.
Offset)end end function ae.CreateButton(d,e)return d:_add('button',e)end
function ae.CreateToggle(d,e)return d:_add('toggle',e)end function ae.
CreateSwitch(d,e)return d:_add('toggle',e)end function ae.CreateStat(d,e)return
d:_add('stat',e)end function ae.CreateSlider(d,e)return d:_add('slider',e)end
function ae.CreateDropdown(d,e)return d:_add('dropdown',e)end function ae.
CreateInput(d,e)return d:_add('input',e)end function ae.CreateKeybind(d,e)return
d:_add('keybind',e)end function ae.CreateColorPicker(d,e)return d:_add(
'colorpicker',e)end function ae.CreateProgress(d,e)return d:_add('progress',e)
end function ae.CreateConsole(d,e)return d:_add('console',e)end function ae.
CreateSection(d,e)return d:_add('section',e)end function ae.CreateText(d,e)
return d:_add('text',e)end function ae.CreateDivider(d,e)return d:_add('divider'
,e)end function ae._addGroup(d,e)e=if typeof(e)=='table'then table.clone(e)else{
}if d.direction==Enum.FillDirection.Horizontal then d.layout.VerticalAlignment=
Enum.VerticalAlignment.Top if d.tab.direction~=Enum.FillDirection.Horizontal
then d.main.Size=UDim2.new(1,0,0,0)end end local f=ae.new(d,e)table.insert(d.
elements,f)f.main.LayoutOrder=#d.elements*10 d:_reflowRow()return f end function
ae.CreateGroup(d,e)return d:_addGroup(e)end function ae._moveElement(d,e,f)local
g=table.find(d.elements,e)if not g then return end table.remove(d.elements,g)f=
math.clamp(f,1,#d.elements+1)table.insert(d.elements,f,e)for h,i in d.elements
do ah(i,h*10)end end function ae._setShown(d,e,f)for g,h in d.elements do h:
_setShown(e,f)end end function ae._refreshTheme(d)for e,f in d.elements do if f.
_refreshTheme then f:_refreshTheme()end end end af(ae)return ae end)()end,[14]=
function()local aa,ab,ac=a(14)local ad return(function(...)local ae={}ae.__index
=ae ae.__type='Input'local af=ab.Parent.Parent.utility local ag,ah,ai,b,c,d,e=
ac(af.variables),ac(af.functions),ac(af.moveable),ac(af.lockable),ac(af.locale),
ac(af.constants),ac(af.HapticEngine)local f,g=d.pillResizeInfo,TweenInfo.new(
0.15,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)local function h(i)local j,
k=i:match'^([%d%.%-]+)%^([%d%.%-]+)$'if j and k then local l,m=tonumber(j),
tonumber(k)if l and m then return l^m end end return tonumber(i)end function ae.
new(i,j)j=if typeof(j)=='table'then j else{}local k=setmetatable({tab=assert(i,
'Missing argument #1 (Tab expected)'),window=i.window,name=j.name or j.Name or
'Input',icon=j.icon or j.Icon,description=j.description or j.Description,
forgetState=j.forgetState or j.ForgetState or i.forgetState,placeholder=j.
placeholder or j.Placeholder or'',numeric=j.numeric or j.Numeric or false,
clearOnFocus=j.clearOnFocus or j.ClearOnFocus or false,callback=j.callback or j.
Callback or function()end},ae)k.value=tostring(j.value or j.Value or j.
currentValue or j.CurrentValue or'')k.flag=j.flag or j.Flag or(not k.forgetState
and ah.deriveFlagFromName(k.name)or nil)k.window:_registerControl(k)k.main=k.
window:Create('Frame',{Size=UDim2.new(1,-20,0,41),BorderSizePixel=0,Name=k.name,
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=k.
tab.tabPage},{BackgroundTransparency='ElementTransparency'})k.stroke=k.window:
StyleElementBody(k.main)k.hoverOverlay=k.window:CreateHoverOverlay(k.main)k.
container=k.window:Create('Frame',{Size=UDim2.new(0,170,0,16),Position=UDim2.
new(0,20,0.5,0),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,
BorderSizePixel=0,ZIndex=5,Parent=k.main})k.window:Create('UIListLayout',{
Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,Parent=k.container})if k.icon
then k.iconLabel=k.window:Create('ImageLabel',{Image=k.icon,Size=UDim2.
fromOffset(16,16),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=5,
ImageTransparency=1,Parent=k.container},{ImageColor3='ContentColor'})end k.title
=k.window:Create('TextLabel',{Text=c.t(k.name),Size=UDim2.fromOffset(150,16),
AutomaticSize=Enum.AutomaticSize.X,BorderSizePixel=0,BackgroundTransparency=1,
TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=1,ZIndex=5,
TextTransparency=1,Parent=k.container},{TextColor3='ContentColor',FontFace=
'Font'})k.box=k.window:Create('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=
UDim2.new(1,-7,0,20),Size=UDim2.fromOffset(85,30),BorderSizePixel=0,
BackgroundTransparency=1,Parent=k.main},{BackgroundColor3='FieldBackground'})k.
window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=k.box})k.boxStroke=k
.window:Create('UIStroke',{Transparency=1,Parent=k.box},{Color='SurfaceStroke'})
k.glow=k.window:CreateGlow(k.box,'FieldGlow',20,1)k._glowIdle=1 k.input=k.window
:Create('TextBox',{Text=k.value,PlaceholderText=c.t(k.placeholder),Size=UDim2.
new(1,-15,0,15),Position=UDim2.new(0.5,0,0.5,0),AnchorPoint=Vector2.new(0.5,0.5)
,BackgroundTransparency=1,BorderSizePixel=0,TextSize=15,TextXAlignment=Enum.
TextXAlignment.Center,TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=k.
clearOnFocus,TextTransparency=1,Parent=k.box},{TextColor3='ContentColor',
FontFace='Font',PlaceholderColor3='PlaceholderColor'})k.window:ConnectFor(k,k.
input:GetPropertyChangedSignal'Text',function()if k.numeric then local l=(k.
input.Text:gsub('[^%d%.%-eE%^]',''))if l~=k.input.Text then k.input.Text=l
return end end k:_sizeBox(true)end)k.window:ConnectFor(k,k.input.Focused,
function()ag.tweenService:Create(k.input,g,{TextTransparency=0}):Play()end)k.
window:ConnectFor(k,k.input.FocusLost,function()ag.tweenService:Create(k.input,g
,{TextTransparency=0.6}):Play()if k.clearOnFocus and k.input.Text==''and k.value
~=''then k.input.Text=k.value return end if k.input.Text==k.value then return
end k.window:_siaUsed(k,'submit')k:_commit(k.input.Text)end)k.window:
_wireElementHover(k)if k.description then k.descriptor=ac(ab.Parent.descriptor).
new(k.tab,{description=k.description})end k:_sizeBox(false)return k end function
ae._sizeBox(i,j)local k=i.input.Text~=''and i.input.Text or i.placeholder local
l=math.clamp(ah.textWidth(i.window.theme.Font,15,k)+30,70,220)if j then ag.
tweenService:Create(i.box,f,{Size=UDim2.fromOffset(l,30)}):Play()else i.box.Size
=UDim2.fromOffset(l,30)end end function ae._commit(i,j,k)j=tostring(j)if i.
numeric then local l=h(j)if not l or l~=l or l==math.huge or l==-math.huge then
if i.input.Text~=i.value then i.input.Text=i.value end return end j=tostring(l)
end local l=j~=i.value i.value=j if i.input.Text~=j then i.input.Text=j end if
not k then i.window:_runGuarded(i,i.callback,j)i.window:_persist(i)if l and not
i.window._loading then e.click()i.window:_flashResult(i,true)end end end
function ae.Set(i,j,k)i:_commit(j,k)end function ae._setShown(i,j,k)local l=i.
window if j then l:_revealCommon(i,k)l:_reveal(i.box,{BackgroundTransparency=l.
theme.FieldTransparency},k)l:_reveal(i.boxStroke,{Transparency=0.85},k)l:
_reveal(i.input,{TextTransparency=0.6},k)else l:_hideCommon(i,k)l:_reveal(i.box,
{BackgroundTransparency=1},k)l:_reveal(i.boxStroke,{Transparency=1},k)l:_reveal(
i.input,{TextTransparency=1},k)end end function ae._refreshTheme(i)ag.
tweenService:Create(i.box,TweenInfo.new(0.5,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{BackgroundTransparency=i.window.theme.FieldTransparency}):
Play()end ai(ae)b(ae)return ae end)()end,[15]=function()local aa,ab,ac=a(15)
local ad return(function(...)local ae={}ae.__index=ae ae.__type='Keybind'local
af=ab.Parent.Parent.utility local ag,ah,ai,b,c,d,e,f,g=ac(af.variables),ac(af.
functions),ac(af.moveable),ac(af.lockable),ac(af.locale),ac(af.constants),ac(af.
HapticEngine),ac(af.enums),ac(af.log)local h,i,j=d.pillResizeInfo,TweenInfo.new(
0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{[Enum.UserInputType.
MouseButton1]='MB1',[Enum.UserInputType.MouseButton2]='MB2',[Enum.UserInputType.
MouseButton3]='MB3'}local function k(l)if typeof(l)~='EnumItem'or l==Enum.
KeyCode.Unknown then return'None'end return j[l]or l.Name end local function l(m
)if typeof(m)=='EnumItem'then return m end if type(m)=='string'then local n,o=
pcall(function()return Enum.KeyCode[m]end)if n and o then return o end local p,q
=pcall(function()return Enum.UserInputType[m]end)if p and q and j[q]then return
q end end return Enum.KeyCode.Unknown end function ae.new(m,n)n=if typeof(n)==
'table'then n else{}local o=setmetatable({tab=assert(m,
'Missing argument #1 (Tab expected)'),window=m.window,name=n.name or n.Name or
'Keybind',icon=n.icon or n.Icon,description=n.description or n.Description,
forgetState=n.forgetState or n.ForgetState or m.forgetState,isMenuToggle=n.
isMenuToggle or n.IsMenuToggle or false,callback=n.callback or n.Callback or
function()end,onChanged=n.onChanged or n.OnChanged or function()end,hold=n.hold
or n.Hold or false,holdThreshold=n.holdThreshold or n.HoldThreshold or 0.2,
recording=false},ae)o.value=l(n.value or n.Value or n.default or n.Default)o.
flag=n.flag or n.Flag or(not o.forgetState and ah.deriveFlagFromName(o.name)or
nil)o.window:_registerControl(o)o.main=o.window:Create('Frame',{Size=UDim2.new(1
,-20,0,41),BorderSizePixel=0,Name=o.name,BackgroundColor3=Color3.fromRGB(255,255
,255),BackgroundTransparency=1,Parent=o.tab.tabPage},{BackgroundTransparency=
'ElementTransparency'})o.stroke=o.window:StyleElementBody(o.main)o.hoverOverlay=
o.window:CreateHoverOverlay(o.main)o.container=o.window:Create('Frame',{Size=
UDim2.new(0,170,0,16),Position=UDim2.new(0,20,0.5,0),AnchorPoint=Vector2.new(0,
0.5),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,Parent=o.main})o.window
:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.
Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,Parent=o.container})
if o.icon then o.iconLabel=o.window:Create('ImageLabel',{Image=o.icon,Size=UDim2
.fromOffset(16,16),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=5,
ImageTransparency=1,Parent=o.container},{ImageColor3='ContentColor'})end o.title
=o.window:Create('TextLabel',{Text=c.t(o.name),Size=UDim2.fromOffset(150,16),
AutomaticSize=Enum.AutomaticSize.X,BorderSizePixel=0,BackgroundTransparency=1,
TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=1,ZIndex=5,
TextTransparency=1,Parent=o.container},{TextColor3='ContentColor',FontFace=
'Font'})o.box=o.window:Create('TextButton',{AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-7,0,20),Size=UDim2.fromOffset(40,30),AutoButtonColor=false
,Text='',BorderSizePixel=0,BackgroundTransparency=1,Parent=o.main},{
BackgroundColor3='FieldBackground'})o.window:Create('UICorner',{CornerRadius=
UDim.new(1,0),Parent=o.box})o.boxStroke=o.window:Create('UIStroke',{Transparency
=1,Parent=o.box},{Color='SurfaceStroke'})o.glow=o.window:CreateGlow(o.box,
'FieldGlow',20,1)o._glowIdle=0.9 o.keyLabel=o.window:Create('TextLabel',{Text=k(
o.value),Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,
TextSize=15,TextXAlignment=Enum.TextXAlignment.Center,ZIndex=2,TextTransparency=
1,Parent=o.box},{TextColor3='ContentColor',FontFace='Font'})o.window:ConnectFor(
o,o.box.MouseButton1Click,function()e.click()if o.recording then o:
_stopRecording()else o:_startRecording()end end)o.window:ConnectFor(o,ag.
userInputService.InputBegan,function(p,q)if q then return end if o.recording
then o:_capture(p)return end if o.window._recordingKeybind then return end if o:
_matches(p)then if o.hold then o.window:_siaUsed(o,'press')o:_beginHold(p)else o
.window:_runGuarded(o,o.callback,o.value)end end end)o.window:_wireElementHover(
o)if o.description then o.descriptor=ac(ab.Parent.descriptor).new(o.tab,{
description=o.description})end o:_sizeBox(false)return o end function ae.
_sizeBox(m,n)local o=math.clamp(ah.textWidth(m.window.theme.Font,15,m.keyLabel.
Text)+28,40,200)if n then ag.tweenService:Create(m.box,h,{Size=UDim2.fromOffset(
o,30)}):Play()else m.box.Size=UDim2.fromOffset(o,30)end end function ae.
_startRecording(m)local n=m.window._recordingKeybind if n and n~=m then n:
_stopRecording()end m.recording=true m.window._recordingKeybind=m m.keyLabel.
Text=c.resolve'Recording'm:_sizeBox(true)ag.tweenService:Create(m.glow,i,{
Transparency=0.7}):Play()ag.tweenService:Create(m.keyLabel,i,{TextTransparency=0
}):Play()end function ae._stopRecording(m)m.recording=false if m.window.
_recordingKeybind==m then local n=m.window task.defer(function()if n.
_recordingKeybind==m then n._recordingKeybind=nil end end)end m.keyLabel.Text=k(
m.value)m:_sizeBox(true)ag.tweenService:Create(m.glow,i,{Transparency=0.9}):
Play()ag.tweenService:Create(m.keyLabel,i,{TextTransparency=0.6}):Play()end
function ae._capture(m,n)local o if n.UserInputType==Enum.UserInputType.Keyboard
then if n.KeyCode==Enum.KeyCode.Escape then m:_stopRecording()return end if n.
KeyCode==Enum.KeyCode.Backspace then m:_bind(Enum.KeyCode.Unknown)return end o=n
.KeyCode elseif n.UserInputType==Enum.UserInputType.MouseButton2 or n.
UserInputType==Enum.UserInputType.MouseButton3 then o=n.UserInputType end if not
o then return end if m.isMenuToggle then local p=m.window:_keybindUsing(o,m)if p
then m.window:Notify{title=c.resolve'Keybind unavailable',content=string.format(
c.resolve'%s is bound to %s. Kept %s.',k(o),p.name,k(m.value))}m:_stopRecording(
)m.window:_flashResult(m,false)return end elseif o==m.window.settings.
toggleKeybind then m.window:Notify{title=c.resolve'Keybind unavailable',content=
string.format(c.resolve'%s is the menu toggle key. Kept %s.',k(o),k(m.value))}m:
_stopRecording()m.window:_flashResult(m,false)return end m:_bind(o)end function
ae._bind(m,n)m.window:_siaUsed(m,'bind')m.value=n m:_stopRecording()m.window:
_runGuarded(m,m.onChanged,n)m.window:_persist(m)m.window:_flashResult(m,true)end
function ae._matches(m,n)local o=m.value if typeof(o)~='EnumItem'or o==Enum.
KeyCode.Unknown then return false end if o.EnumType==Enum.KeyCode then return n.
KeyCode==o elseif o.EnumType==Enum.UserInputType then return n.UserInputType==o
end return false end function ae._beginHold(m,n)if m._holding or m._holdPress
then return end local o={}m._holdPress=o local p,q=n.KeyCode,n.UserInputType
task.delay(m.holdThreshold,function()if m._holdPress~=o then return end m.
_holding=true m.window:_runGuarded(m,m.callback,true)end)local r r=m.window:
ConnectFor(m,ag.userInputService.InputEnded,function(s)local t=if p~=Enum.
KeyCode.Unknown then s.KeyCode==p else s.UserInputType==q if not t then return
end if m.connections then local u=table.find(m.connections,r)if u then table.
remove(m.connections,u)end end m.window:Disconnect(r)if m._holdPress==o then m.
_holdPress=nil end if m._holding then m._holding=false m.window:_runGuarded(m,m.
callback,false)end end)end function ae.Set(m,n,o)local p=l(n)if p~=Enum.KeyCode.
Unknown then if m.isMenuToggle then local q=m.window:_keybindUsing(p,m)if q then
g.warn('Rayfield: '..k(p).." is bound to '"..tostring(q.name).."'; kept "..k(m.
value))return end elseif p==m.window.settings.toggleKeybind then g.warn(
'Rayfield: '..k(p)..' is the menu toggle key; kept '..k(m.value))return end end
m.value=p if m.recording then m:_stopRecording()else m.keyLabel.Text=k(m.value)m
:_sizeBox(true)end if not o then m.window:_runGuarded(m,m.onChanged,m.value)m.
window:_persist(m)end end function ae._serialize(m)return{tostring(m.value.
EnumType),m.value.Value}end function ae._deserialize(m,n)local o=tostring(n[1]):
gsub('^Enum%.','')local p,q=pcall(function()return Enum[o]end)if not p or not q
then return end local r=f.itemFromValue(q,n[2])if r then m:Set(r)end end
function ae._setShown(m,n,o)local p=m.window if n then p:_revealCommon(m,o)p:
_reveal(m.box,{BackgroundTransparency=p.theme.FieldTransparency},o)p:_reveal(m.
boxStroke,{Transparency=0.85},o)p:_reveal(m.keyLabel,{TextTransparency=0.6},o)p:
_reveal(m.glow,{Transparency=0.9},o)else p:_hideCommon(m,o)p:_reveal(m.box,{
BackgroundTransparency=1},o)p:_reveal(m.boxStroke,{Transparency=1},o)p:_reveal(m
.keyLabel,{TextTransparency=1},o)p:_reveal(m.glow,{Transparency=1},o)end end
function ae._refreshTheme(m)ag.tweenService:Create(m.box,TweenInfo.new(0.5,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out),{BackgroundTransparency=m.window.
theme.FieldTransparency}):Play()end ai(ae)b(ae)return ae end)()end,[16]=function
()local aa,ab,ac=a(16)local ad return(function(...)local ae={}ae.__index=ae ae.
__type='Notification'local af=ab.Parent.Parent.utility local ag,ah,ai,b,c,d,e,f,
g,h,i,j,k=ac(af.variables),ac(af.functions),ac(af.constants),ac(af.HapticEngine)
,TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),
TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),
TweenInfo.new(0.3,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),
TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),
TweenInfo.new(0.9,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),UDim2.
new(0.5,360,0.5,0),UDim2.new(0.5,0,0.5,0),6,8 local function l(m)return math.
clamp(#m*0.06+3,3,9)end function ae.new(m,n)n=if typeof(n)=='table'then n else{}
local o=setmetatable({window=assert(m,'Missing argument #1 (Window expected)'),
title=n.title or n.Title or'Notification',content=n.content or n.Content or'',
icon=n.icon or n.Icon,_hovered=false,_dismissed=false},ae)o.duration=n.duration
or n.Duration or l(o.content)local p=o.icon~=nil and o.icon~=0 and o.icon~=''o.
main=o.window:Create('Frame',{Name='Notification',BackgroundTransparency=1,Size=
UDim2.new(1,0,0,0),BorderSizePixel=0,ZIndex=ai.zIndex.notification,Parent=o.
window.notifications})o.window:Create('UIPadding',{PaddingTop=UDim.new(0,k),
Parent=o.main})o.body=o.window:Create('Frame',{BackgroundColor3=Color3.fromRGB(
255,255,255),Size=UDim2.new(1,0,1,0),Position=h,AnchorPoint=Vector2.new(0.5,0.5)
,Active=true,BorderSizePixel=0,ZIndex=ai.zIndex.notification,
BackgroundTransparency=1,Parent=o.main})o.window:Create('UIGradient',{Rotation=
270,Offset=Vector2.new(0,-0.1),Parent=o.body},{Color={'WindowColor',ah.
toColorSequence}})o.window:Create('UICorner',{Parent=o.body},{CornerRadius=
'CornerRoundness'})o.stroke=o.window:Create('UIStroke',{Transparency=1,Parent=o.
body},{Color='SurfaceStroke'})o.shadow=o.window:CreateGlow(o.body,'ShadowColor',
20,1)o.window:Create('UIPadding',{PaddingLeft=UDim.new(0,20),PaddingRight=UDim.
new(0,20),Parent=o.body})o.window:Create('UIListLayout',{FillDirection=Enum.
FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,14),Parent=o.body})if p then o.iconLabel=o.window
:Create('ImageLabel',{Image=o.icon,Size=UDim2.fromOffset(24,24),
BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=1,ZIndex=ai.zIndex.
notification,ImageTransparency=1,Parent=o.body},{ImageColor3='ContentColor'})end
o.container=o.window:Create('Frame',{Size=UDim2.fromOffset(p and 222 or 260,0),
AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=2,ZIndex=ai.zIndex.notification,Parent=o.body})o.window:Create(
'UIListLayout',{FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,4),Parent=o.container})o.titleLabel=o.
window:Create('TextLabel',{Text=o.title,Size=UDim2.new(1,0,0,0),AutomaticSize=
Enum.AutomaticSize.Y,BackgroundTransparency=1,TextSize=16,TextWrapped=true,
TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=1,ZIndex=ai.zIndex.
notification,TextTransparency=1,Parent=o.container},{TextColor3='ContentColor',
FontFace='TitleFont'})if o.content~=''then o.descriptionLabel=o.window:Create(
'TextLabel',{Text=o.content,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y,BackgroundTransparency=1,TextSize=15,TextWrapped=true,
TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,
LayoutOrder=2,ZIndex=ai.zIndex.notification,TextTransparency=1,Parent=o.
container},{TextColor3='ContentColor',FontFace='Font'})end o.window.
_notificationCount=(o.window._notificationCount or 0)+1 o.main.LayoutOrder=o.
window._notificationCount local q=o.window._liveNotifications if not q then q={}
o.window._liveNotifications=q end table.insert(q,o)while#q>j do local r=table.
remove(q,1)if r and r~=o then task.spawn(r._dismiss,r)end end o._connections={o.
window:Connect(o.body.MouseEnter,function()o._hovered=true end),o.window:
Connect(o.body.MouseLeave,function()o._hovered=false end),o.window:Connect(o.
body.InputBegan,function(r)if r.UserInputType==Enum.UserInputType.MouseButton1
or r.UserInputType==Enum.UserInputType.Touch then o:_dismiss()end end)}task.
spawn(function()o:_show()end)return o end function ae._measure(m)local n=m.
iconLabel and 222 or 260 local o=ah.textHeight(m.window.theme.TitleFont,16,m.
title,n)if m.descriptionLabel then o=o+4+ah.textHeight(m.window.theme.Font,15,m.
content,n)end return math.max(o,m.iconLabel and 24 or 0)+28 end function ae.
_show(m)local n=m:_measure()+k if m._dismissed or not m.main.Parent then return
end b.notify()ag.tweenService:Create(m.main,c,{Size=UDim2.new(1,0,0,n)}):Play()
ag.tweenService:Create(m.body,f,{Position=i}):Play()ag.tweenService:Create(m.
body,d,{BackgroundTransparency=0}):Play()ag.tweenService:Create(m.titleLabel,e,{
TextTransparency=0}):Play()ag.tweenService:Create(m.stroke,d,{Transparency=0.95}
):Play()ag.tweenService:Create(m.shadow,e,{Transparency=0.6}):Play()task.wait(
0.05)if m._dismissed or not m.main.Parent then return end if m.iconLabel then ag
.tweenService:Create(m.iconLabel,e,{ImageTransparency=0}):Play()end task.wait(
0.05)if m._dismissed or not m.main.Parent then return end if m.descriptionLabel
then ag.tweenService:Create(m.descriptionLabel,e,{TextTransparency=0.35}):Play()
end local o=0 while o<m.duration and not m._dismissed and m.main.Parent do local
p=task.wait()if not m._hovered then o+=p end end m:_dismiss()end function ae.
_dismiss(m)if m._dismissed then return end m._dismissed=true local n=m.window.
_liveNotifications local o=n and table.find(n,m)if n and o then table.remove(n,o
)end if not m.main.Parent then return end ag.tweenService:Create(m.body,d,{
BackgroundTransparency=1}):Play()ag.tweenService:Create(m.stroke,d,{Transparency
=1}):Play()ag.tweenService:Create(m.shadow,e,{Transparency=1}):Play()ag.
tweenService:Create(m.titleLabel,e,{TextTransparency=1}):Play()if m.
descriptionLabel then ag.tweenService:Create(m.descriptionLabel,e,{
TextTransparency=1}):Play()end if m.iconLabel then ag.tweenService:Create(m.
iconLabel,e,{ImageTransparency=1}):Play()end ag.tweenService:Create(m.body,g,{
Size=UDim2.new(1,-90,1,0)}):Play()local p=ag.tweenService:Create(m.main,g,{Size=
UDim2.new(1,0,0,0)})p:Play()p.Completed:Wait()if not m.main.Parent then return
end for q,r in m._connections do m.window:Disconnect(r)end m.window:
DestroySubtree(m.main)end return ae end)()end,[17]=function()local aa,ab,ac=a(17
)local ad return(function(...)local ae={}ae.__index=ae ae.__type='Popup'local af
=ab.Parent.Parent.utility local ag,ah,ai,b,c,d,e,f,g,h,i,j,k,l,m=ac(af.variables
),ac(af.functions),ac(af.constants),ac(af.locale),ac(af.log),ac(af.HapticEngine)
,TweenInfo.new(0.5,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),
TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),
TweenInfo.new(0.3,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),
TweenInfo.new(0.35,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),400,22
,24,22,16 local n,o,p,q,r,s,t,u=i-j*2,18,14,15,16,12,300,4 local v,w,x,y,z,A,B,C
,D,E,F,G,H,I,J,K=n,16,13,20,10,15,14,8,10,40,8,UDim.new(1,0),16,0.5,{}
local function L()for M=#J,1,-1 do local N=J[M]if N._closed or not N.screenGui.
Parent then table.remove(J,M)end end end local function M(N)L()return J[#J]==N
end function ae.new(N,O)O=if typeof(O)=='table'then O else{}local P=
setmetatable({window=assert(N,'Missing argument #1 (Window expected)'),title=O.
title or O.Title or'Popup',subtitle=O.subtitle or O.Subtitle,content=O.content
or O.Content,icon=O.icon or O.Icon,boxes=O.boxes or O.Boxes,options=O.options or
O.Options,dismissable=if O.dismissable~=nil then O.dismissable elseif O.
Dismissable~=nil then O.Dismissable else true,_reveal={},_connections={},_closed
=false},ae)if not P.options or#P.options==0 then P.options={{text='Okay'}}end P:
_build()L()table.insert(J,P)task.spawn(function()P:_show()end)return P end
function ae._fade(N,O,P,Q)table.insert(N._reveal,{instance=O,prop=P,to=Q})return
O end function ae._build(N)local O,P=N.window,N.icon~=nil and N.icon~=0 and N.
icon~=''N.screenGui=O:Create('ScreenGui',{Name=ag.httpService:GenerateGUID(false
),IgnoreGuiInset=true,ResetOnSpawn=false,Enabled=true,DisplayOrder=ai.
displayOrder.popup,ZIndexBehavior=Enum.ZIndexBehavior.Global,Parent=ag.
guiContainer})N.backdrop=O:Create('Frame',{Name='Backdrop',BackgroundColor3=
Color3.fromRGB(0,0,0),BorderSizePixel=0,Size=UDim2.fromScale(1,1),Active=true,
BackgroundTransparency=1,Parent=N.screenGui})N:_fade(N.backdrop,
'BackgroundTransparency',I)N.card=O:Create('Frame',{Name='Card',BackgroundColor3
=Color3.fromRGB(255,255,255),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.
new(0.5,0,0.5,14),Size=UDim2.fromOffset(i,0),AutomaticSize=Enum.AutomaticSize.Y,
Active=true,BorderSizePixel=0,BackgroundTransparency=1,Parent=N.screenGui})N:
_fade(N.card,'BackgroundTransparency',0)O:Create('UIGradient',{Rotation=270,
Offset=Vector2.new(0,-0.1),Parent=N.card},{Color={'WindowColor',ah.
toColorSequence}})O:Create('UICorner',{Parent=N.card},{CornerRadius=
'CornerRoundness'})N.cardStroke=O:Create('UIStroke',{Transparency=1,Parent=N.
card},{Color='SurfaceStroke'})N:_fade(N.cardStroke,'Transparency',0.95)N.
cardShadow=O:CreateGlow(N.card,'ShadowColor',26,1)N:_fade(N.cardShadow,
'Transparency',0.55)O:Create('UIPadding',{PaddingLeft=UDim.new(0,j),PaddingRight
=UDim.new(0,j),PaddingTop=UDim.new(0,k),PaddingBottom=UDim.new(0,l),Parent=N.
card})O:Create('UIListLayout',{FillDirection=Enum.FillDirection.Vertical,
HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,m),Parent=N.card})local Q=N:_measureHeader(P)N:
_buildHeader(P,Q)local R=N:_buildContent()N:_buildFooter()local S=2+(R>0 and 1
or 0)local T=k+Q+R+E+l+m*(S-1)N.card.Size=UDim2.fromOffset(i,T)N.card.
AutomaticSize=Enum.AutomaticSize.None if N.dismissable then table.insert(N.
_connections,O:Connect(N.backdrop.InputBegan,function(U)if U.UserInputType==Enum
.UserInputType.MouseButton1 or U.UserInputType==Enum.UserInputType.Touch then N:
Close()end end))table.insert(N._connections,O:Connect(ag.userInputService.
InputBegan,function(U,V)if not V and U.KeyCode==Enum.KeyCode.Escape and M(N)then
if U==K then return end K=U N:Close()end end))end end function ae._buildHeader(N
,O,P)local Q=N.window local R=Q:Create('Frame',{Name='Header',
BackgroundTransparency=1,Size=UDim2.new(1,0,0,P),LayoutOrder=1,Parent=N.card})Q:
Create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0
,s),Parent=R})if O then N:_fade(Q:Create('ImageLabel',{Image=N.icon,Size=UDim2.
fromOffset(r,r),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=1,
ImageTransparency=1,Parent=R},{ImageColor3='TitlingColor'}),'ImageTransparency',
0)end local S=Q:Create('Frame',{Name='Text',BackgroundTransparency=1,Size=UDim2.
new(1,O and-(r+s)or 0,0,N._columnH),LayoutOrder=2,Parent=R})Q:Create(
'UIListLayout',{FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,3),Parent=S})N:_fade(Q:Create(
'TextLabel',{Text=b.t(N.title),Size=UDim2.new(1,0,0,N._titleH),
BackgroundTransparency=1,TextSize=o,TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,LayoutOrder=1,TextTransparency=1,Parent=S},{TextColor3=
'TitlingColor',FontFace='Font'}),'TextTransparency',0)if N.subtitle and N.
subtitle~=''then N:_fade(Q:Create('TextLabel',{Text=b.t(N.subtitle),Size=UDim2.
new(1,0,0,N._subH),BackgroundTransparency=1,TextSize=p,TextXAlignment=Enum.
TextXAlignment.Left,TextWrapped=true,LayoutOrder=2,TextTransparency=1,Parent=S},
{TextColor3='TitlingColor',FontFace='Font'}),'TextTransparency',0.55)end end
function ae._buildContent(N)if(not N.content or N.content=='')and(not N.boxes or
#N.boxes==0)then return 0 end local O,P=N.window,N.boxes and#N.boxes>0 local Q=
if P then N:_measureBoxes()else N:_measureText()if not P and Q<=t then N:
_buildParagraph(N.card,UDim2.new(1,0,0,Q)).LayoutOrder=2 return Q end local R=
math.min(Q,t)+u*2 local S=O:Create('ScrollingFrame',{Name='Content',
BackgroundTransparency=1,BorderSizePixel=0,Size=UDim2.new(1,u*2,0,R),CanvasSize=
UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=4
,ScrollBarImageColor3=Color3.fromRGB(255,255,255),ScrollingDirection=Enum.
ScrollingDirection.Y,LayoutOrder=2,ScrollBarImageTransparency=1,Parent=N.card})N
:_fade(S,'ScrollBarImageTransparency',0.8)O:Create('UIPadding',{PaddingLeft=UDim
.new(0,u),PaddingRight=UDim.new(0,u),PaddingTop=UDim.new(0,u),PaddingBottom=UDim
.new(0,u),Parent=S})if P then O:Create('UIListLayout',{FillDirection=Enum.
FillDirection.Vertical,HorizontalAlignment=Enum.HorizontalAlignment.Center,
SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,C),Parent=S})for T,U in
N.boxes do N:_buildBox(S,U,T)end else N:_buildParagraph(S,UDim2.fromOffset(v,Q))
end return R end function ae._buildParagraph(N,O,P)return N:_fade(N.window:
Create('TextLabel',{Text=b.t(N.content),Size=P,BackgroundTransparency=1,TextSize
=q,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.
Top,TextWrapped=true,TextTransparency=1,Parent=O},{TextColor3='ContentColor',
FontFace='Font'}),'TextTransparency',0.5)end function ae._buildBox(N,O,P,Q)local
R=N.window P=if typeof(P)=='table'then P else{title=tostring(P)}local S,T,U,V,W=
P.icon~=nil and P.icon~=0 and P.icon~='',N:_measureBox(P)local X=R:Create(
'Frame',{Name='Box',BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel
=0,Size=UDim2.new(1,-D,0,T),LayoutOrder=Q,BackgroundTransparency=1,Parent=O})N:
_fade(X,'BackgroundTransparency',0)local Y=R:StyleElementPanel(X)N:_fade(Y,
'Transparency',R.theme.ElementStrokeTransparency)R:Create('UIPadding',{
PaddingLeft=UDim.new(0,w),PaddingRight=UDim.new(0,w),PaddingTop=UDim.new(0,x),
PaddingBottom=UDim.new(0,x),Parent=X})R:Create('UIListLayout',{FillDirection=
Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,z),Parent=X})if S then N:_fade(R:Create(
'ImageLabel',{Image=P.icon,Size=UDim2.fromOffset(y,y),BackgroundTransparency=1,
BorderSizePixel=0,LayoutOrder=1,ImageTransparency=1,Parent=X},{ImageColor3=
'ContentColor'}),'ImageTransparency',0)end local Z=R:Create('Frame',{
BackgroundTransparency=1,Size=UDim2.new(1,S and-(y+z)or 0,0,W),LayoutOrder=2,
Parent=X})R:Create('UIListLayout',{FillDirection=Enum.FillDirection.Vertical,
SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,3),Parent=Z})N:_fade(R:
Create('TextLabel',{Text=b.t(P.title or P.Title or''),Size=UDim2.new(1,0,0,U),
BackgroundTransparency=1,TextSize=A,TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,LayoutOrder=1,TextTransparency=1,Parent=Z},{TextColor3=
'ContentColor',FontFace='TitleFont'}),'TextTransparency',0)local _=P.description
or P.Description if _ and _~=''then N:_fade(R:Create('TextLabel',{Text=b.t(_),
Size=UDim2.new(1,0,0,V),BackgroundTransparency=1,TextSize=B,TextXAlignment=Enum.
TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,
LayoutOrder=2,TextTransparency=1,Parent=Z},{TextColor3='ContentColor',FontFace=
'Font'}),'TextTransparency',0.65)end end function ae._buildFooter(N)local O=N.
window local P=O:Create('Frame',{Name='Footer',BackgroundTransparency=1,Size=
UDim2.new(1,0,0,E),LayoutOrder=3,Parent=N.card})O:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Center,
HorizontalFlex=Enum.UIFlexAlignment.Fill,SortOrder=Enum.SortOrder.LayoutOrder,
Padding=UDim.new(0,F),Parent=P})for Q,R in N.options do N:_buildButton(P,R,Q)end
end function ae._buildButton(N,O,P,Q)local R=N.window P=if typeof(P)=='table'
then P else{text=tostring(P)}local S,T,U,V,W,X,Y=P.style or P.Style or'neutral',
P.text or P.Text or P.name or P.Name or'Okay',P.callback or P.Callback if S==
'primary'then V,W,X,Y=R.theme.AccentColor,R.theme.AccentStroke,R.theme.
AccentStroke,0.1 elseif S=='danger'then V,W,X,Y=R.theme.ErrorColor,R.theme.
ErrorStrokeColor,R.theme.ErrorStrokeColor,0 else V,W,X,Y=R.theme.NeutralButton,R
.theme.NeutralButtonHover,R.theme.NeutralButtonStroke,0.85 end local Z=R:Create(
'Frame',{Name='Button',BackgroundColor3=V,BorderSizePixel=0,Size=UDim2.new(0,0,0
,E),LayoutOrder=Q,BackgroundTransparency=1,Parent=O})N:_fade(Z,
'BackgroundTransparency',0)R:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Fill,
Parent=Z})R:Create('UICorner',{CornerRadius=G,Parent=Z})local _=R:Create(
'UIStroke',{Color=X,Transparency=1,Parent=Z})N:_fade(_,'Transparency',Y)N:_fade(
R:Create('TextLabel',{Text=b.t(T),Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,TextSize=H,TextXAlignment=Enum.TextXAlignment.Center,
TextTruncate=Enum.TextTruncate.AtEnd,TextColor3=ah.contrastText(V),
TextTransparency=1,Parent=Z},{FontFace='Font'}),'TextTransparency',0)local aj,ak
=R:Create('TextButton',{Text='',BackgroundTransparency=1,Size=UDim2.fromScale(1,
1),BorderSizePixel=0,ZIndex=2,Parent=Z}),TweenInfo.new(0.25,Enum.EasingStyle.
Quint,Enum.EasingDirection.Out)table.insert(N._connections,R:Connect(aj.
MouseEnter,function()if N._closed then return end ag.tweenService:Create(Z,ak,{
BackgroundColor3=W}):Play()end))table.insert(N._connections,R:Connect(aj.
MouseLeave,function()ag.tweenService:Create(Z,ak,{BackgroundColor3=V}):Play()end
))table.insert(N._connections,R:Connect(aj.MouseButton1Click,function()if N.
_closed then return end d.click()ag.tweenService:Create(_,ak,{Transparency=1}):
Play()if U then task.spawn(function()local al,am=pcall(U)if not al then c.warn(
"Rayfield: popup button '"..T.."' callback errored:")c.print(am)end end)end N:
Close()end))end function ae._measureHeader(aj,ak)local al=n-(if ak then r+s else
0)aj._titleH=ah.textHeight(aj.window.theme.Font,o,b.resolve(aj.title),al)aj.
_subH=if aj.subtitle and aj.subtitle~=''then ah.textHeight(aj.window.theme.Font,
p,b.resolve(aj.subtitle),al)else 0 aj._columnH=aj._titleH+(if aj._subH>0 then 3+
aj._subH else 0)return math.max(aj._columnH,if ak then r else 0)end function ae.
_measureText(aj)return ah.textHeight(aj.window.theme.Font,q,b.resolve(aj.content
),v)end function ae._measureBox(aj,ak)ak=if typeof(ak)=='table'then ak else{
title=tostring(ak)}local al=ak.icon~=nil and ak.icon~=0 and ak.icon~=''local am=
v-D-w*2-(if al then y+z else 0)local N,O,P=ah.textHeight(aj.window.theme.
TitleFont,A,b.resolve(ak.title or ak.Title or''),am),0,ak.description or ak.
Description if P and P~=''then O=ah.textHeight(aj.window.theme.Font,B,b.resolve(
P),am)end local Q=N+(if O>0 then 3+O else 0)local R=math.max(Q,if al then y else
0)+x*2 return R,N,O,Q end function ae._measureBoxes(aj)local ak=0 for al,am in
aj.boxes do ak+=(aj:_measureBox(am))if al<#aj.boxes then ak+=C end end return ak
end function ae._show(aj)if not aj.screenGui.Parent then return end d.notify()ag
.tweenService:Create(aj.card,e,{Position=UDim2.new(0.5,0,0.5,0)}):Play()for ak,
al in aj._reveal do local am=if al.instance==aj.backdrop then h else f ag.
tweenService:Create(al.instance,am,{[al.prop]=al.to}):Play()end end function ae.
Close(aj)if aj._closed then return end aj._closed=true local ak=table.find(J,aj)
if ak then table.remove(J,ak)end for al,am in aj._connections do aj.window:
Disconnect(am)end aj._connections={}if not aj.screenGui.Parent then return end
ag.tweenService:Create(aj.card,g,{Position=UDim2.new(0.5,0,0.5,10)}):Play()for
al,am in aj._reveal do ag.tweenService:Create(am.instance,g,{[am.prop]=1}):Play(
)end task.delay(g.Time,function()aj.window:DestroySubtree(aj.screenGui)end)end
return ae end)()end,[18]=function()local aa,ab,ac=a(18)local ad return(function(
...)local ae={}ae.__index=ae ae.__type='Progress'local af=ab.Parent.Parent.
utility local ag,ah,ai,aj,ak,al,am,b,c,d,e,f,g,h,i=ac(af.variables),ac(af.
functions),ac(af.moveable),ac(af.locale),60,8,20,6,6,16,14,0.4,TweenInfo.new(
0.45,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),NumberSequence.new{
NumberSequenceKeypoint.new(0,0.85),NumberSequenceKeypoint.new(1,0)},0.9 local j=
TweenInfo.new(i,Enum.EasingStyle.Quint,Enum.EasingDirection.InOut,-1,true)
local function k(l)local m=tonumber(l)if m==nil or m~=m or math.abs(m)==math.
huge then return nil end return m end function ae.new(l,m)m=if typeof(m)==
'table'then m else{}local n=k(m.steps or m.Steps)n=if n and n>=2 then math.
floor(n)else nil local o=m.range or m.Range local p,q=k(o and o[1])or 0,k(o and
o[2])or n or 1 if p>q then p,q=q,p end local r=setmetatable({tab=assert(l,
'Missing argument #1 (Tab expected)'),window=l.window,name=m.name or m.Name or
'Progress',icon=m.icon or m.Icon,description=m.description or m.Description,min=
p,max=q,steps=n,value=0,text=m.text or m.Text,format=m.format or m.Format,
showValue=if m.showValue==nil then true else m.showValue==true,indeterminate=m.
indeterminate or m.Indeterminate or false},ae)r.value=r:_clamp(k(m.value or m.
Value)or p)r:_build()if r.description then r.descriptor=ac(ab.Parent.descriptor)
.new(r.tab,{description=r.description})end return r end function ae._clamp(l,m)
return math.clamp(k(m)or l.min,l.min,l.max)end function ae._ratio(l)local m=l.
max-l.min if m<=0 then return 1 end return(l.value-l.min)/m end function ae.
_filledSteps(l)local m=(l.steps)return math.clamp(math.round(l:_ratio()*m),0,m)
end function ae._readout(l)if l.text then return aj.resolve(l.text)end if l.
format then local m,n=pcall(l.format,l.value,l.min,l.max)if m and type(n)==
'string'then return n end end if l.steps then return string.format('%d/%d',l:
_filledSteps(),l.steps)end return string.format('%d%%',math.round(l:_ratio()*100
))end function ae._build(l)l.main=l.window:Create('Frame',{Size=UDim2.new(1,-20,
0,ak),BorderSizePixel=0,Name=l.name,BackgroundColor3=Color3.fromRGB(255,255,255)
,BackgroundTransparency=1,Parent=l.tab.tabPage},{BackgroundTransparency=
'ElementTransparency'})l.stroke=l.window:StyleElementBody(l.main)l.container=l.
window:Create('Frame',{Size=UDim2.new(0,170,0,d),Position=UDim2.new(0,am,0,20),
AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,BorderSizePixel=0,Parent
=l.main})l.window:Create('UIListLayout',{Padding=UDim.new(0,6),FillDirection=
Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.
LayoutOrder,Parent=l.container})if l.icon then l.iconLabel=l.window:Create(
'ImageLabel',{Image=l.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=0,
BackgroundTransparency=1,ImageTransparency=1,Parent=l.container},{ImageColor3=
'ContentColor'})end l.title=l.window:Create('TextLabel',{Text=aj.t(l.name),Size=
UDim2.fromOffset(250,d),BorderSizePixel=0,BackgroundTransparency=1,TextSize=d,
AutomaticSize=Enum.AutomaticSize.X,TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,LayoutOrder=1,TextTransparency=1,Parent=l.container},{
TextColor3='ContentColor',FontFace='Font'})l.readout=l.window:Create('TextLabel'
,{Text=l:_readout(),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-am,0,20
),Size=UDim2.fromOffset(50,e),AutomaticSize=Enum.AutomaticSize.X,BorderSizePixel
=0,BackgroundTransparency=1,TextSize=e,TextXAlignment=Enum.TextXAlignment.Right,
Visible=l.showValue,TextTransparency=1,Parent=l.main},{TextColor3='ContentColor'
,FontFace='Font'})if l.steps then l:_buildSteps()return end l.track=l.window:
Create('Frame',{AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-16),
Size=UDim2.new(1,-am*2,0,al),BorderSizePixel=0,BackgroundTransparency=1,Parent=l
.main},{BackgroundColor3='SliderBackground'})l.window:Create('UICorner',{
CornerRadius=UDim.new(1,0),Parent=l.track})l.fill=l.window:Create('Frame',{
AnchorPoint=Vector2.new(0,0.5),Position=UDim2.fromScale(0,0.5),Size=UDim2.
fromScale(if l.indeterminate then 0 else l:_ratio(),1),BackgroundColor3=Color3.
fromRGB(255,255,255),BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,Parent=
l.track})l.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=l.fill})l
.window:Create('UIGradient',{Offset=Vector2.new(0,0.5),Rotation=2,Transparency=h
,Parent=l.fill},{Color={'SliderProgress',ah.toColorSequence}})l.fillGlow=l.
window:CreateGlow(l.fill,'AccentColor',20,1)if l.indeterminate then l:
_startSweep()end end function ae._buildSteps(l)local m=(l.steps)l.track=l.window
:Create('Frame',{AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-17),
Size=UDim2.new(1,-am*2,0,b),BackgroundTransparency=1,BorderSizePixel=0,Parent=l.
main})l.window:Create('UIListLayout',{Padding=UDim.new(0,c),FillDirection=Enum.
FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.
LayoutOrder,Parent=l.track})l.stepFrames={}for n=1,m do local o=l.window:Create(
'Frame',{Size=UDim2.new(1/m,-(c*(m-1))/m,1,0),BorderSizePixel=0,LayoutOrder=n,
BackgroundTransparency=1,Parent=l.track},{BackgroundColor3='SliderBackground'})l
.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=o})local p=l.window
:Create('Frame',{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(255,
255,255),BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,Parent=o})l.window:
Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=p})l.window:Create(
'UIGradient',{Rotation=90,Parent=p},{Color={'SliderProgress',ah.toColorSequence}
})table.insert(l.stepFrames,{segment=o,fill=p})end end function ae._startSweep(l
)if l._sweep or l.steps then return end l.fill.AnchorPoint=Vector2.new(0,0.5)l.
fill.Position=UDim2.fromScale(0,0.5)l.fill.Size=UDim2.fromScale(0,1)l._sweep=ag.
tweenService:Create(l.fill,j,{Size=UDim2.fromScale(1,1)})l._sweep:Play()end
function ae._stopSweep(l)if not l._sweep then return end l._sweep:Cancel()l.
_sweep=nil l.fill.AnchorPoint=Vector2.new(0,0.5)l.fill.Position=UDim2.fromScale(
0,0.5)end function ae._render(l,m)l.readout.Text=l:_readout()if l.steps then if
not l._shown then return end local n=l:_filledSteps()for o,p in l.stepFrames do
local q=if o<=n then 0 else 1 if m==false then p.fill.BackgroundTransparency=q
else ag.tweenService:Create(p.fill,g,{BackgroundTransparency=q}):Play()end end
return end local n=UDim2.fromScale(l:_ratio(),1)if m==false then l.fill.Size=n
else ag.tweenService:Create(l.fill,g,{Size=n}):Play()end end function ae.Set(l,m
)l.value=l:_clamp(m)if l.indeterminate then l.indeterminate=false l:_stopSweep()
end l:_render()end function ae.Get(l)return l.value end function ae.
GetPercentage(l)return l:_ratio()end function ae.SetRange(l,m,n)m=k(m)or l.min n
=k(n)or l.max if m>n then m,n=n,m end l.min,l.max=m,n l.value=l:_clamp(l.value)l
:_render()end function ae.SetText(l,m)l.text=m l.readout.Text=l:_readout()end
function ae.SetIndeterminate(l,m)m=m==true if m==l.indeterminate then return end
l.indeterminate=m if m then l:_startSweep()else l:_stopSweep()l:_render(false)
end end function ae._setShown(l,m,n)local o=l.window l._shown=m o:_reveal(l.
readout,{TextTransparency=if m then f else 1},n)if m then o:_revealCommon(l,n)
else o:_hideCommon(l,n)end if l.steps then local p=l:_filledSteps()for q,r in l.
stepFrames do o:_reveal(r.segment,{BackgroundTransparency=if m then 0 else 1},n)
o:_reveal(r.fill,{BackgroundTransparency=if m and q<=p then 0 else 1},n)end
return end o:_reveal(l.track,{BackgroundTransparency=if m then 0 else 1},n)o:
_reveal(l.fill,{BackgroundTransparency=if m then 0 else 1},n)o:_reveal(l.
fillGlow,{Transparency=if m then o.theme.AccentGlow else 1},n)end function ae.
Remove(l)l:_stopSweep()if l.descriptor then l.descriptor:Remove()end l.main:
Destroy()end ai(ae)return ae end)()end,[19]=function()local aa,ab,ac=a(19)local
ad return(function(...)local ae=ab.Parent.Parent.utility local af,ag,ah,ai,aj,ak
,al,am=ac(ae.variables),ac(ae.constants),ac(ae.locale),ac(ab.Parent.action),{},
TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),0.6,0.2
local function b(c)if c.__type=='Group'then local d={}local function e(f)for g,h
in f.elements do if h.__type=='Group'then e(h)elseif h.name and not h.
_isTabHeading then table.insert(d,h.name)end end end e(c)return table.concat(d,
'\n')end return c.name or''end local function c(d)local e={}for f,g in d.tabs do
if g.neglectSelector then continue end for h,i in g.elements do if i.__type~=
'Section'and not i._isTabHeading then table.insert(e,i)end end end return e end
local function d(e,f,g)af.tweenService:Create(e.searchPill,g,{
BackgroundTransparency=if f then 0.9 else 1}):Play()af.tweenService:Create(e.
searchStroke,g,{Transparency=if f then 0.85 else 1}):Play()af.tweenService:
Create(e.searchShadow,g,{Transparency=if f then 0.92 else 1}):Play()af.
tweenService:Create(e.searchIcon,g,{ImageTransparency=if f then 0.65 else 1}):
Play()af.tweenService:Create(e.searchInput,g,{TextTransparency=if f then 0.2
else 1}):Play()end local function e(f,g,h)if f.layout.mode=='sidebar'then return
end for i,j in f.tabs do if not j.neglectSelector and j.topbarItem then j:
_applyVisual(if g then(if f.selectedTab==j then'selected'else'unselected')else
'hidden',h)end end end local function f(g,h)h=string.lower(h or'')local i=false
for j,k in g._searchUnits do local l=h==''or string.find(k.text,h,1,true)~=nil k
.unit.main.Visible=l if k.unit.descriptor then k.unit.descriptor.main.Visible=l
end i=i or l end g.searchEmpty.Visible=not i and h~=''end local function g(h)h.
_searchUnits={}local i=0 for j,k in c(h)do i+=1 local l=k.main table.insert(h.
_searchUnits,{unit=k,text=string.lower(b(k)),homeParent=l.Parent,homeOrder=l.
LayoutOrder,descOrder=k.descriptor and k.descriptor.main.LayoutOrder})l.
LayoutOrder=i*10 l.Parent=h.searchPage l.Visible=true if k.descriptor then k.
descriptor.main.LayoutOrder=i*10+1 k.descriptor.main.Parent=h.searchPage k.
descriptor.main.Visible=true end end end local function h(i)for j,k in i.
_searchUnits do local l=k.unit if l.main and l.main.Parent then l.main.
LayoutOrder=k.homeOrder l.main.Parent=k.homeParent l.main.Visible=true end if l.
descriptor and l.descriptor.main and l.descriptor.main.Parent then l.descriptor.
main.LayoutOrder=k.descOrder l.descriptor.main.Parent=k.homeParent l.descriptor.
main.Visible=true end end i._searchUnits={}end function aj.open(i)if i.
_searching or i.minimised or not i:_interactive()then return end i._searching=
true g(i)f(i,'')i:_jumpTo(i.searchPage)e(i,false,ak)task.delay(ak.Time,function(
)if i._searching and i.layout.mode~='sidebar'then i.tabList.Visible=false end
end)i.searchPill.Visible=true d(i,true,ak)i.searchInput:CaptureFocus()af.
tweenService:Create(i.searchAction.iconLabel,ak,{ImageTransparency=am}):Play()
end function aj.close(i,j)if not i._searching then return end j=j or{}i.
_searching=false i.searchInput.Text=''i.searchInput:ReleaseFocus()i.searchEmpty.
Visible=false h(i)local k=if j.jumpTo==nil then i.selectedTab and i.selectedTab.
tabPage else j.jumpTo if k then i:_jumpTo(k)end d(i,false,ak)task.delay(ak.Time,
function()if not i._searching then i.searchPill.Visible=false end end)if j.
showTabs then i.tabList.Visible=true e(i,true,ak)end af.tweenService:Create(i.
searchAction.iconLabel,ak,{ImageTransparency=al}):Play()end function aj.toggle(i
)if i._searching then aj.close(i,{showTabs=true})else aj.open(i)end end function
aj.railWidth(i,j)if i.searchPill then i.searchPill.Size=UDim2.new(1,-(j+30),0,35
)end end function aj.build(i)i._searching=false i.searchPage=i:Create(
'ScrollingFrame',{Name='Search',Size=UDim2.new(1,-20,1,0),Position=UDim2.new(0.5
,0,0,68),AnchorPoint=Vector2.new(0.5,0.5),BorderSizePixel=0,
BackgroundTransparency=1,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=
UDim2.new(0,0,0,0),ScrollBarThickness=0,ScrollingDirection=Enum.
ScrollingDirection.Y,LayoutOrder=2000,Parent=i.elements})i:Create('UIListLayout'
,{Padding=UDim.new(0,7),FillDirection=Enum.FillDirection.Vertical,
VerticalAlignment=Enum.VerticalAlignment.Top,HorizontalAlignment=Enum.
HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=i.
searchPage})i:Create('UIPadding',{PaddingTop=UDim.new(0,if i.layout.mode==
'sidebar'then 53 else 10),PaddingBottom=UDim.new(0,33),Parent=i.searchPage})i.
searchEmpty=i:Create('TextLabel',{Name='NoResults',Text=ah.t'No results',
FontFace=af.brandFont(Enum.FontWeight.Medium),TextSize=15,TextTransparency=0.6,
BackgroundTransparency=1,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5
,0,0.55,0),Size=UDim2.fromOffset(200,20),Visible=false,ZIndex=3,Parent=i.main},{
TextColor3='ContentColor',FontFace='Font'})local j=i.layout.mode=='sidebar'local
k=if j then i.layout.chromeHeight+8 else i.layout.tabStripTop+1 i.searchPill=i:
Create('Frame',{Name='SearchBar',AnchorPoint=Vector2.new(if j then 1 else 0.5,0)
,Position=UDim2.new(if j then 1 else 0.5,if j then-15 else 0,0,k),Size=UDim2.
new(1,if j then-(i.layout.railWidth+30)else-35,0,35),BackgroundColor3=Color3.
fromRGB(255,255,255),BorderSizePixel=0,ZIndex=10,BackgroundTransparency=1,
Visible=false,Parent=i.main})i:Create('UICorner',{CornerRadius=UDim.new(1,0),
Parent=i.searchPill})i.searchStroke=i:Create('UIStroke',{Color=Color3.fromRGB(
255,255,255),Thickness=1,Transparency=1,Parent=i.searchPill})i.searchShadow=i:
Create('UIShadow',{BlurRadius=UDim.new(0,20),Color=Color3.fromRGB(255,255,255),
ZIndex=-1,Transparency=1,Parent=i.searchPill})i.searchIcon=i:Create('ImageLabel'
,{Image='rbxassetid://'..tostring(ag.icons.search),AnchorPoint=Vector2.new(0,0.5
),Position=UDim2.new(0,15,0.5,1),Size=UDim2.fromOffset(16,16),
BackgroundTransparency=1,ZIndex=10,ImageTransparency=1,Parent=i.searchPill},{
ImageColor3='ContentColor'})i.searchInput=i:Create('TextBox',{Text='',
PlaceholderText=ah.t'Search all pages',AnchorPoint=Vector2.new(0,0.5),Position=
UDim2.new(0,40,0.5,0),Size=UDim2.new(1,-110,0,18),BackgroundTransparency=1,
TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,
ClipsDescendants=true,ZIndex=10,TextTransparency=1,Parent=i.searchPill},{
TextColor3='ContentColor',FontFace='Font',PlaceholderColor3='PlaceholderColor'})
i:Connect(i.searchInput:GetPropertyChangedSignal'Text',function()if i._searching
then f(i,i.searchInput.Text)end end)i.searchAction=ai.new(i,{name='Search',icon=
ag.icons.search,order=4,callback=function()aj.toggle(i)end})i.searchAction.isLit
=function()return i._searching end end return aj end)()end,[20]=function()local
aa,ab,ac=a(20)local ad return(function(...)local ae={}ae.__index=ae ae.__type=
'Section'local af,ag,ah=ac(ab.Parent.Parent.utility.moveable),ac(ab.Parent.
Parent.utility.locale),ac(ab.Parent.Parent.utility.pageHeading)function ae.new(
ai,aj)aj=if typeof(aj)=='table'then aj else{}local ak=setmetatable({tab=assert(
ai,'Missing argument #1 (Tab expected)'),window=ai.window,name=aj.name or aj.
Name or'Section',icon=aj.icon or aj.Icon},ae)local al,am,b=if#ak.tab.elements==0
then 0 else 13,ak.window.layout.elementSectionInset or 40,ah.matches(ai,{__type=
'Section',name=ak.name})if b then ak.main=ak.window:Create('Frame',{Size=UDim2.
new(1,-am,0,0),BorderSizePixel=0,Name=ak.name,BackgroundTransparency=1,Visible=
false,Parent=ak.tab.tabPage})return ak end ak.main=ak.window:Create('Frame',{
Size=UDim2.new(1,-am,0,20+al),BorderSizePixel=0,Name=ak.name,
BackgroundTransparency=1,Parent=ak.tab.tabPage})if al>0 then ak.window:Create(
'UIPadding',{PaddingTop=UDim.new(0,al),Parent=ak.main})end ak.window:Create(
'UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,6
),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.
Top,Parent=ak.main})if ak.icon then ak.iconLabel=ak.window:Create('ImageLabel',{
Image=ak.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=0,
BackgroundTransparency=1,ImageTransparency=1,Parent=ak.main},{ImageColor3=
'ContentColor'})end ak.title=ak.window:Create('TextLabel',{Text=ag.t(ak.name),
Size=UDim2.fromOffset(0,16),BorderSizePixel=0,BackgroundTransparency=1,TextSize=
15,AutomaticSize=Enum.AutomaticSize.X,TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,LayoutOrder=1,TextTransparency=1,Parent=ak.main},{TextColor3=
'ContentColor',FontFace='Font'})return ak end function ae._setShown(ai,aj,ak)
local al=ai.window al:_reveal(ai.title,{TextTransparency=if aj then 0.6 else 1},
ak)if ai.iconLabel then al:_reveal(ai.iconLabel,{ImageTransparency=if aj then
0.65 else 1},ak)end end af(ae)return ae end)()end,[21]=function()local aa,ab,ac=
a(21)local ad return(function(...)local ae={}local function af(ag)if type(ag)~=
'string'then return nil end local ah=ag:gsub('^#','')if not ah:match
'^%x%x%x%x%x%x$'then return nil end return Color3.fromRGB(tonumber(ah:sub(1,2),
16),tonumber(ah:sub(3,4),16),tonumber(ah:sub(5,6),16))end local function ag(ah)
return string.format('#%02X%02X%02X',math.round(ah.R*255),math.round(ah.G*255),
math.round(ah.B*255))end function ae.build(ah,ai)local aj,ak=type(ah.settings.
appearance)=='table'and ah.settings.appearance or{},ah._preferredSize or Vector2
.new(ah.size.X.Offset,ah.size.Y.Offset)local function al(am,b,c,d)local e=
tonumber(am)return if e and e==e then math.clamp(e,c,d)else b end local am={
width=al(aj.width,ak.X,300,1600),height=al(aj.height,ak.Y,285,1200),corners=al(
aj.corners,ah.theme.CornerRoundness.Offset,0,48),groupCorners=al(aj.groupCorners
,(ah.theme.GroupboxCornerRadius or UDim.new(0,8)).Offset,0,48),blur=al(aj.blur,0
,0,56),theme=type(aj.theme)=='string'and aj.theme or nil,customThemes=type(aj.
customThemes)=='table'and aj.customThemes or{}}ah.settings.appearance=am
local function b()ah._appearanceSaveVersion=(ah._appearanceSaveVersion or 0)+1
local c=ah._appearanceSaveVersion task.delay(0.35,function()if not ah.unloaded
and ah._appearanceSaveVersion==c then ah:SaveSettings()end end)end local c={
Default='Default',Ember='Ember',Amethyst='Amethyst',Frost='Frost',Cobalt=
'Cobalt',Rose='Rose'}for d,e in pairs(ah._settingsThemes or{})do c[d]=e end
local d={'Default','Ember','Amethyst','Frost','Cobalt','Rose'}if c.Crimson then
table.insert(d,'Crimson')end local function e(f)local g=am.customThemes[f]if g
and type(g)=='table'then local h,i=af(g.accent),af(g.glow)if not h or not i then
return false end ah:ChangeTheme'Default'ah:ChangeTheme{AccentColor=h,
AccentStroke=h,WindowGradientColor=ColorSequence.new(i),DropdownHighlight=h}else
local h=c[f]if not h then return false end if type(h)=='table'then ah:
ChangeTheme'Default'end ah:ChangeTheme(h)end am.theme=f ah:_setSettingsRadius(
'CornerRoundness',am.corners)ah:_setSettingsRadius('GroupboxCornerRadius',am.
groupCorners)return true end if am.theme then e(am.theme)end if aj.width or aj.
height then ah:SetSize(am.width,am.height)end ah:_setSettingsRadius(
'CornerRoundness',am.corners)ah:_setSettingsRadius('GroupboxCornerRadius',am.
groupCorners)ah:_syncSettingsBlur()local f=ai(ah.rfSettings)local g,h,i,j=f:
AddSubTab('Interface','sliders-horizontal'),f:AddSubTab('Custom themes',
'palette'),f:AddSubTab('Configuration','folder-cog'),f:AddSubTab('General',
'settings-2')local k=g:AddLeftTabbox()local l,m=k:AddTab'Size',k:AddTab
'Rounding'l:AddSlider('Width',{Min=300,Max=1600,Default=am.width,Suffix='px',
Callback=function(n)am.width=n ah:SetSize(n,am.height)b()end})l:AddSlider(
'Height',{Min=285,Max=1200,Default=am.height,Suffix='px',Callback=function(n)am.
height=n ah:SetSize(am.width,n)b()end})m:AddSlider('Window rounding',{Min=0,Max=
48,Default=am.corners,Suffix='px',Callback=function(n)am.corners=n ah:
_setSettingsRadius('CornerRoundness',n)b()end})m:AddSlider('Groupbox rounding',{
Min=0,Max=48,Default=am.groupCorners,Suffix='px',Callback=function(n)am.
groupCorners=n ah:_setSettingsRadius('GroupboxCornerRadius',n)b()end})local n=g:
AddRightGroupbox'Background effects'n:AddSlider('Scene blur',{Min=0,Max=56,
Default=am.blur,Callback=function(o)am.blur=o ah:_syncSettingsBlur()b()end})n:
AddLabel[[0 disables blur. Applies to the 3D scene while the window is open.]]
local o=g:AddRightGroupbox'Appearance'local function p()local q=table.clone(d)
for r,s in pairs(am.customThemes)do if type(r)=='string'and type(s)=='table'and
not c[r]then table.insert(q,r)end end return q end local q=am.theme or ah.
_settingsInitialTheme if type(q)~='string'or not(c[q]or am.customThemes[q])then
q='Default'end local r,s=(o:AddDropdown('Theme',{Options=p(),Default=q,Callback=
function(r)if e(r)then b()end end}))local function t()local u={}for v in pairs(
am.customThemes)do if type(v)=='string'then table.insert(u,v)end end table.sort(
u)return u end local u=h:AddLeftGroupbox'Theme colors'local v,w,x=u:AddInput(
'Theme name',{Default='My theme'}),u:AddInput('Accent hex',{Default=ag(ah.theme.
AccentColor)}),u:AddInput('Window glow hex',{Default=ag(ah.theme.
WindowGradientColor and(typeof(ah.theme.WindowGradientColor)=='ColorSequence'and
ah.theme.WindowGradientColor.Keypoints[1].Value or ah.theme.WindowGradientColor)
or ah.theme.AccentColor)})u:AddButton('Save and apply',{Callback=function()local
y=tostring(v.value or''):match'^%s*(.-)%s*$'if y==''or c[y]or not af(w.value)or
not af(x.value)then ah:Toast{title=
'Enter a unique name and two six digit hex colors'}return end am.customThemes[y]
={accent=w.value,glow=x.value}e(y)r:Refresh(p())r:Set(y,true)if s then s:
Refresh(t())s:Set(y,true)end b()end})local y,z=(h:AddRightGroupbox
'Manage themes')s=y:AddDropdown('Saved themes',{Options=t(),Callback=function(A)
z=A end})y:AddButton('Apply selected',{Callback=function()if z and e(z)then r:
Set(z,true)b()end end})y:AddButton('Delete selected',{Callback=function()if not
z or not am.customThemes[z]then return end am.customThemes[z]=nil if am.theme==z
then e'Default'r:Set('Default',true)end z=nil s:Refresh(t())r:Refresh(p())b()end
})local A,B=(i:AddLeftGroupbox'Saved configurations')local C,D=A:AddDropdown(
'Configuration',{Options=ah:ListConfigs(),Callback=function(C)B=C end}),i:
AddRightTabbox()local E=D:AddTab'Manage'local F=E:AddInput('Name',{Default=''})
local function G()C:Refresh(ah:ListConfigs())end E:AddButton('Save',{Callback=
function()local H=F.value~=''and F.value or B if H and ah:Save(H)then B=H G()ah:
Toast{title='Configuration saved'}else ah:Toast{title=
'Could not save configuration'}end end})E:AddButton('Load',{Callback=function()
if B and ah:_applyNamedConfig(B)then ah:Toast{title='Configuration loaded'}else
ah:Toast{title='Could not load configuration'}end end})E:AddButton('Delete',{
Callback=function()if B and ah:DeleteConfig(B)then B=nil G()else ah:Toast{title=
'Could not delete configuration'}end end})local H=j:AddLeftGroupbox'Controls'H:
CreateKeybind{name='Toggle key',value=ah.settings.toggleKeybind,isMenuToggle=
true,onChanged=function(I)ah.settings.toggleKeybind=I if ah.hideHintKey then ah.
hideHintKey.Text=I.Name end ah:SaveSettings()end}local function I(J,K,L,M)return
J:AddToggle(K,{Default=ah.settings[L],Callback=function(N)ah.settings[L]=N if M
then M(N)end ah:SaveSettings()end})end local J=ac(ab.Parent.Parent.utility.
variables).secureMode local K=H:AddToggle('Unlock cursor',{Default=ah.settings.
mouseOverride and not J,Callback=function(K)ah.settings.mouseOverride=K ah:
SaveSettings()end})if J then K:Lock'Off in secure mode'end I(H,'Keep on screen',
'keepOnScreen')local L=j:AddRightGroupbox'Window options'I(L,'Welcome toast',
'welcomeToast')I(L,'Haptics','haptics',function(M)ac(ab.Parent.Parent.utility.
HapticEngine).setEnabled(M)end)I(L,'Usage analytics','usageAnalytics',function(M
)if not M and ah._sia then ah._sia:disable()ah._sia=nil end end)if ah.layout.
mode=='sidebar'and ah.profile then I(L,'Show profile','showProfile',function(M)
ac(ab.Parent.sidebar).setProfileEnabled(ah,M)end)end L:AddButton(
'Reset window position',{Callback=function()ah.main.Position=UDim2.fromScale(0.5
,0.5)ah:_syncDragBar()end})end return ae end)()end,[22]=function()local aa,ab,ac
=a(22)local ad return(function(...)local ae=ab.Parent.Parent.utility local af,ag
,ah,ai,aj,ak,al,am,b,c,d,e,f,g,h,i,j,k=ac(ae.variables),ac(ae.image),ac(ae.
locale),ac(ae.constants),ac(ab.Parent.tabSelector),ac(ab.Parent.search),ac(ae.
elementSurface),{},0,0.7,0.95,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),36,8,78,8,12,15 function am.filterTabs(l,m)m=string.lower(m
or'')local n,o=0,{}for p,q in l.tabs do if q.neglectSelector or not q.topbarItem
then continue end local r,s,t=string.lower(tostring(q.name or'')),string.lower(
tostring(q._apolloSubTabParent or'')),string.lower(tostring(q._apolloDescription
or''))local u,v=s~=''and string.find(s,m,1,true)~=nil if m~=''then for w,x in
ipairs(q._apolloSubtabs or{})do local y,z=string.lower(tostring(x.name or'')),
string.lower(tostring(x.description or''))if string.find(y,m,1,true)or string.
find(z,m,1,true)then v=x.group break end end end local w=m==''or u or v~=nil or
string.find(r,m,1,true)~=nil or string.find(t,m,1,true)~=nil q.
_apolloSearchSubtab=v q.topbarItem.Visible=w and not l.hidden and not l.
minimised if q==l.selectedTab and v then v:Select()end if w and s~=''then o[s]=
true end if w then n+=1 end end for p,q in l.tabSections do if q.main then local
r=string.lower(tostring(q._apolloParentTabName or q.name or''))local s=m==''or
string.find(r,m,1,true)~=nil or o[r]q.main.Visible=s and not l.hidden and not l.
minimised end end if l.tabSearchEmpty then l.tabSearchEmpty.Visible=m~=''and n==
0 end end local function l(m)return m.layout.mode=='sidebar'and m.profile~=nil
and m.settings.showProfile and af.localPlayer~=nil end local function m(n,o)
local p=af.localPlayer if not p then return end n.profile=n:Create('Frame',{Name
='Profile',AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-i),Size=
UDim2.new(1,0,0,o.footerHeight),BackgroundTransparency=1,Parent=n.sidebar})n.
profileContainer=n:Create('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2
.new(0,o.rowInset,0.5,0),Size=UDim2.new(1,-o.rowInset,1,0),
BackgroundTransparency=1,Parent=n.profile})n.profileLayout=n:Create(
'UIListLayout',{Padding=UDim.new(0,10),FillDirection=Enum.FillDirection.
Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=
Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Parent=n.
profileContainer})n.profileAvatar=n:Create('ImageLabel',{Name='Avatar',Image=ag.
avatar(p.UserId,function(q)if n.profileAvatar and not n.unloaded then ag.assign(
n.profileAvatar,'Image',q)end end),Size=UDim2.fromOffset(o.avatarSize,o.
avatarSize),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,
BackgroundTransparency=1,ImageTransparency=1,Parent=n.profileContainer})n:
Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=n.profileAvatar})n.
profileLabels=n:Create('Frame',{Size=UDim2.fromOffset(50,o.avatarSize),
AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,LayoutOrder=1,Parent
=n.profileContainer})n:Create('UIListLayout',{Padding=UDim.new(0,2),
FillDirection=Enum.FillDirection.Vertical,VerticalAlignment=Enum.
VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,
SortOrder=Enum.SortOrder.LayoutOrder,Parent=n.profileLabels})n.profileName=n:
Create('TextLabel',{Text=p.DisplayName,Size=UDim2.fromOffset(50,16),
AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,TextSize=16,
TextXAlignment=Enum.TextXAlignment.Left,TextTransparency=1,Parent=n.
profileLabels},{TextColor3='TitlingColor',FontFace='Font'})n.profileSubtitle=n:
Create('TextLabel',{Text='',Size=UDim2.fromOffset(50,14),AutomaticSize=Enum.
AutomaticSize.X,BackgroundTransparency=1,TextSize=14,TextXAlignment=Enum.
TextXAlignment.Left,LayoutOrder=1,Visible=false,TextTransparency=1,Parent=n.
profileLabels},{TextColor3='TitlingColor',FontFace='Font'})end function am.build
(n,o)n.sidebar=n:Create('Frame',{Name='Sidebar',Position=UDim2.fromScale(0,0),
Size=UDim2.new(0,o.railWidth,1,0),BackgroundTransparency=1,Visible=false,Parent=
n.main})n.sidebarPanel=n:Create('Frame',{Name='SidebarPanel',Position=UDim2.
fromOffset(i,i),Size=UDim2.new(1,-(i+j),1,-i*2),BackgroundColor3=Color3.new(1,1,
1),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=1,Parent=n.sidebar})n.
sidebarPanelStroke=al.apply(n,n.sidebarPanel,1)if n.topContainer then n.
topContainer.Parent=n.sidebar n.topContainer.AnchorPoint=Vector2.zero n.
topContainer.Position=UDim2.new(0,k,0,19)n.topContainer.Size=UDim2.new(1,-(k+j+8
),0,42)n.topContainer.ZIndex=3 end if n.topContainerLayout then n.
topContainerLayout.Padding=UDim.new(0,5)end if n.title then n.title.TextSize=18
end for p,q in{n.topbarIcon,n.titleContainer,n.title,n.subtitle,n.tagContainer}
do if q then q.ZIndex=3 end end if n.topbarIcon then n.topbarIcon.Size=UDim2.
fromOffset(23,23)end n.hideHint=n:Create('Frame',{Name='HideHint',AnchorPoint=
Vector2.new(0,1),Position=UDim2.new(0,o.rowInset,1,-i),Size=UDim2.new(1,-o.
rowInset*2,0,27),BackgroundTransparency=1,Parent=n.sidebar})n.hideHintKey=n:
Create('TextLabel',{Name='ToggleKey',Text=n.settings.toggleKeybind.Name,TextSize
=13,BackgroundColor3=Color3.fromRGB(17,19,22),BackgroundTransparency=0.05,
BorderSizePixel=0,Size=UDim2.fromOffset(27,27),TextXAlignment=Enum.
TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.Center,ZIndex=3,Parent=
n.hideHint},{TextColor3='ContentColor',FontFace='Font'})n:Create('UICorner',{
CornerRadius=UDim.new(0,7),Parent=n.hideHintKey})n:Create('UIStroke',{Color=
Color3.fromRGB(70,74,82),Thickness=1,Transparency=0.45,Parent=n.hideHintKey})n.
hideHintText=n:Create('TextLabel',{Name='HintText',Text='to hide',TextSize=12,
Position=UDim2.fromOffset(37,0),Size=UDim2.new(1,-37,1,0),BackgroundTransparency
=1,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=3,Parent=n.hideHint},{
TextColor3='PlaceholderColor',FontFace='Font'})n.tabSearch=n:Create('Frame',{
Name='TabSearch',Position=UDim2.new(0,o.rowInset,0,h),Size=UDim2.new(1,-(o.
rowInset*2+j),0,f),BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=0.94,BorderSizePixel=0,ZIndex=2,Parent=n.sidebar})n:
Create('UICorner',{CornerRadius=UDim.new(0,11),Parent=n.tabSearch})n:Create(
'UIStroke',{Color=Color3.fromRGB(255,255,255),Transparency=0.9,Thickness=1,
Parent=n.tabSearch})n.tabSearchIcon=n:Create('ImageLabel',{Name='SearchIcon',
Image='rbxassetid://'..tostring(ai.icons.search),Position=UDim2.fromOffset(11,10
),Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,ZIndex=3,Parent=n.
tabSearch},{ImageColor3='ContentColor'})n.tabSearchInput=n:Create('TextBox',{
Name='SearchInput',Text='',PlaceholderText=ah.t'Search',Position=UDim2.
fromOffset(34,0),Size=UDim2.new(1,-66,1,0),BackgroundTransparency=1,
ClearTextOnFocus=false,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,
ZIndex=3,Parent=n.tabSearch},{TextColor3='ContentColor',FontFace='Font',
PlaceholderColor3='PlaceholderColor'})n.tabSearchClear=n:Create('TextButton',{
Name='ClearSearch',Text='\u{d7}',TextSize=18,TextTransparency=0.2,Position=UDim2
.new(1,-30,0,0),Size=UDim2.fromOffset(28,f),BackgroundTransparency=1,Visible=
false,ZIndex=4,Parent=n.tabSearch},{TextColor3='ContentColor',FontFace='Font'})n
.tabSearchEmpty=n:Create('TextLabel',{Name='NoMatchingTabs',Text=ah.t
'No matching tabs',Position=UDim2.new(0,o.rowInset,0,h+f+24),Size=UDim2.new(1,-(
o.rowInset*2+j),0,22),BackgroundTransparency=1,TextSize=13,TextXAlignment=Enum.
TextXAlignment.Center,Visible=false,ZIndex=2,Parent=n.sidebar},{TextColor3=
'ContentColor',FontFace='Font'})n:Connect(n.tabSearchInput:
GetPropertyChangedSignal'Text',function()local p=n.tabSearchInput.Text n.
tabSearchClear.Visible=p~=''am.filterTabs(n,p)end)n:Connect(n.tabSearchClear.
MouseButton1Click,function()n.tabSearchInput.Text=''n.tabSearchInput:
CaptureFocus()end)n._apolloFilterTabNames=function(p)am.filterTabs(n,p)end n.
tabList=n:Create('ScrollingFrame',{Name='Tabs',Active=true,Position=UDim2.new(0,
0,0,h+f+g),Size=UDim2.new(1,-j,1,-(h+f+g+o.footerHeight)),BackgroundTransparency
=1,BorderSizePixel=0,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.
new(0,0,0,0),ScrollBarThickness=0,ScrollBarImageTransparency=1,
ScrollingDirection=Enum.ScrollingDirection.Y,ClipsDescendants=true,Parent=n.
sidebar})n:Create('UIPadding',{PaddingTop=UDim.new(0,2),PaddingBottom=UDim.new(0
,o.railPadding),Parent=n.tabList})n.tabListLayout=n:Create('UIListLayout',{
Padding=UDim.new(0,o.rowSpacing),FillDirection=Enum.FillDirection.Vertical,
VerticalAlignment=Enum.VerticalAlignment.Top,HorizontalAlignment=Enum.
HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=n.tabList
})n.tabOverflowDown=n:Create('TextButton',{Name='MoreTabsDown',Text='',
AutoButtonColor=false,AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,(i-j
)/2,1,-(o.footerHeight+7)),Size=UDim2.fromOffset(34,23),BackgroundColor3=Color3.
fromRGB(20,22,25),BackgroundTransparency=0.08,BorderSizePixel=0,Visible=false,
ZIndex=6,Parent=n.sidebar})n:Create('ImageLabel',{Name='Chevron',Image=
'rbxassetid://'..tostring(ai.icons.chevron),Rotation=180,AnchorPoint=Vector2.
new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(16,16),
BackgroundTransparency=1,ImageTransparency=0.18,BorderSizePixel=0,Parent=n.
tabOverflowDown},{ImageColor3='ContentColor'})n:Create('UICorner',{CornerRadius=
UDim.new(1,0),Parent=n.tabOverflowDown})n:Create('UIStroke',{Transparency=0.55,
Thickness=1,Parent=n.tabOverflowDown},{Color='SurfaceStroke'})local function p()
local q,r=n.tabList.AbsoluteCanvasSize.Y,n.tabList.AbsoluteWindowSize.Y local s=
q-r-n.tabList.CanvasPosition.Y n.tabOverflowDown.Visible=s>4 and not n.hidden
and not n.minimised end n:Connect(n.tabList:GetPropertyChangedSignal
'AbsoluteCanvasSize',p)n:Connect(n.tabList:GetPropertyChangedSignal
'AbsoluteWindowSize',p)n:Connect(n.tabList:GetPropertyChangedSignal
'CanvasPosition',p)n:Connect(n.tabOverflowDown.Activated,function()local q=math.
max(0,n.tabList.AbsoluteCanvasSize.Y-n.tabList.AbsoluteWindowSize.Y)n.tabList.
CanvasPosition=Vector2.new(0,math.min(q,n.tabList.CanvasPosition.Y+math.max(80,n
.tabList.AbsoluteWindowSize.Y*0.6)))end)task.defer(p)m(n,o)am.reflowProfile(n)
end function am.reflowProfile(n)local o,p=n.layout,l(n)if n.profile then n.
profile.Visible=p end if n.hideHint then n.hideHint.Visible=not p end local q,r,
s=h+f+g,o.footerHeight,if n._sidebarCollapsed then 0 else j n.tabList.Position=
UDim2.new(0,0,0,q)n.tabList.Size=UDim2.new(1,-s,1,-q-r)end function am.
applyWidth(n,o)local p=n.layout n.sidebar.Size=UDim2.new(0,o,1,0)if n.
sidebarPanel then n.sidebarPanel.Size=UDim2.new(1,-(i+j),1,-i*2)end n.elements.
Size=UDim2.new(1,-o,1,-p.chromeHeight)n.bottomFade.Size=UDim2.new(1,-o,p.
fadeSize.Y.Scale,p.fadeSize.Y.Offset)ak.railWidth(n,o)for q,r in n.tabs do if r.
pageTitle then local s=o+(p.tabPageLeftInset or 0)r.pageTitle.Position=UDim2.
new(0,s,0.5,0)r.pageTitle.Size=UDim2.new(1,-(s+80),1,0)end end local q=o<((p.
railWidth))n._sidebarCollapsed=q local r=if q then 0 else j if n.tabList then n.
tabList.Size=UDim2.new(1,-r,1,-h-f-g-p.footerHeight)end if n.topContainer then
if q then n.topContainer.AnchorPoint=Vector2.new(0.5,0)n.topContainer.Position=
UDim2.new(0.5,0,0,19)n.topContainer.Size=UDim2.fromOffset(30,34)n.
topContainerLayout.HorizontalAlignment=Enum.HorizontalAlignment.Center if n.
titleContainer then n.titleContainer.Visible=false end if n.tagContainer then n.
tagContainer.Visible=false end if n.topbarIcon then n.topbarIcon.Size=UDim2.
fromOffset(24,24)end else n.topContainer.AnchorPoint=Vector2.zero n.topContainer
.Position=UDim2.new(0,k,0,19)n.topContainer.Size=UDim2.new(1,-(k+j+8),0,42)n.
topContainerLayout.HorizontalAlignment=Enum.HorizontalAlignment.Left if n.
titleContainer then n.titleContainer.Visible=true end if n.tagContainer then n.
tagContainer.Visible=true end if n.topbarIcon then n.topbarIcon.Size=UDim2.
fromOffset(23,23)end end end if n.tabSearch then if q then n.tabSearch.Position=
UDim2.new(0,math.max(0,(o-40)/2),0,h)n.tabSearch.Size=UDim2.fromOffset(40,f)n.
tabSearchInput.Visible=false n.tabSearchClear.Visible=false n.tabSearchIcon.
Position=UDim2.new(0.5,-8,0,10)else n.tabSearch.Position=UDim2.new(0,p.rowInset,
0,h)n.tabSearch.Size=UDim2.new(1,-(p.rowInset*2+j),0,f)n.tabSearchInput.Visible=
true n.tabSearchClear.Visible=n.tabSearchInput.Text~=''n.tabSearchIcon.Position=
UDim2.fromOffset(11,10)end end if n.hideHint then if q then n.hideHint.Position=
UDim2.new(0,math.max(0,(o-27)/2),1,-i)n.hideHint.Size=UDim2.fromOffset(27,27)n.
hideHintText.Visible=false else n.hideHint.Position=UDim2.new(0,p.rowInset,1,-i)
n.hideHint.Size=UDim2.new(1,-p.rowInset*2,0,27)n.hideHintText.Visible=true end
end for s,t in n.tabs do if not t.neglectSelector then aj.setRowCollapsed(t,q,p)
end end if n.profileContainer then n.profileContainer.Position=UDim2.new(0,if q
then 0 else p.rowInset,0.5,0)n.profileContainer.Size=UDim2.new(1,if q then 0
else-p.rowInset,1,0)n.profileLayout.HorizontalAlignment=if q then Enum.
HorizontalAlignment.Center else Enum.HorizontalAlignment.Left n.profileLabels.
Visible=not q end end function am.setProfileShown(n,o,p)if not n.profile or not
n.profile.Visible then return end local q={[n.profileAvatar]={ImageTransparency=
if o then 0 else 1,BackgroundTransparency=if o then d else 1},[n.profileName]={
TextTransparency=if o then b else 1},[n.profileSubtitle]={TextTransparency=if o
then c else 1}}for r,s in q do if p then af.tweenService:Create(r,p,s):Play()
else for t,u in s do r[t]=u end end end end function am.setProfileEnabled(n,o)if
not n.profile then n.settings.showProfile=o return end if o then n.settings.
showProfile=true am.reflowProfile(n)am.setProfileShown(n,true,e)return end am.
setProfileShown(n,false,e)task.delay(e.Time,function()if n.unloaded or n.
settings.showProfile then return end am.reflowProfile(n)end)n.settings.
showProfile=false end function am.setSubtitle(n,o)if not n.profileSubtitle then
return end local p=if type(o)=='string'and o~=''then ah.resolve(o)else nil n.
profileSubtitle.Text=p or''n.profileSubtitle.Visible=p~=nil end return am end)()
end,[23]=function()local aa,ab,ac=a(23)local ad return(function(...)local ae={}
ae.__index=ae ae.__type='Slider'local af=ab.Parent.Parent.utility local ag,ah,ai
,aj,ak,al,am=ac(af.variables),ac(af.functions),ac(af.odometer),ac(af.moveable),
ac(af.lockable),ac(af.locale),ac(af.HapticEngine)local function b(c)local d=0
while d<6 do local e=c*10^d if math.abs(e-math.round(e))<1e-9 then break end d+=
1 end return d end local function c(d,e,f)local g=d[1]+math.round((f-d[1])/e)*e
return math.clamp(g,d[1],d[2])end local d,e,f,g,h,i=TweenInfo.new(0.45,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.3,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.3,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out),300,Vector2.new(35,20),Vector2.new(
41,22)local function j(k)return UDim2.new(k,0,1,0)end local function k()return
UDim2.new(1,0,0.5,0)end local function l(m,n,o)return math.clamp((m-n)/o,0,1)end
function ae.new(m,n)n=if typeof(n)=='table'then n else{}local o=setmetatable({
tab=assert(m,'Missing argument #1 (Tab expected)'),window=m.window,name=n.name
or n.Name or'Slider',icon=n.icon or n.Icon,description=n.description or n.
Description,forgetState=n.forgetState or n.ForgetState or m.forgetState,range=n.
range or n.Range or{0,100},increment=n.increment or n.Increment or 1,suffix=n.
suffix or n.Suffix or'',callback=n.callback or n.Callback or function()end,
dragging=false,minimal=n.minimal or n.Minimal or false,_handleWidth=h.X},ae)
assert(typeof(o.range)=='table'and typeof(o.range[1])=='number'and typeof(o.
range[2])=='number','A slider range needs two numbers, like { 0, 100 }.')if o.
range[1]>o.range[2]then o.range={o.range[2],o.range[1]}end if o.increment<=0
then o.increment=1 end o.value=if(n.value or n.Value)~=nil then(n.value or n.
Value)elseif(n.currentValue or n.CurrentValue)~=nil then(n.currentValue or n.
CurrentValue)else o.range[1]o.value=c(o.range,o.increment,o.value)o._decimals=b(
o.increment)o.flag=n.flag or n.Flag or(not o.forgetState and ah.
deriveFlagFromName(o.name)or nil)o.window:_registerControl(o)o.main=o.window:
Create('Frame',{Size=UDim2.new(1,-20,0,65),BorderSizePixel=0,Name=o.name,
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=o.
tab.tabPage},{BackgroundTransparency='ElementTransparency'})o.stroke=o.window:
StyleElementBody(o.main)o._lastValue=o.value if not o.minimal then o:
_buildLabel()end o.track=o.window:Create('Frame',{AnchorPoint=Vector2.new(1,0.5)
,Position=UDim2.new(1,-15,0.5,0),Size=UDim2.fromOffset(222,14),BorderSizePixel=0
,BackgroundTransparency=1,Parent=o.main},{BackgroundColor3='SliderBackground'})o
.window:Create('UICorner',{CornerRadius=UDim.new(0,13),Parent=o.track})o.
progress=o.window:Create('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.
fromScale(0,0.5),Size=UDim2.fromScale(0,1),BackgroundColor3=Color3.fromRGB(255,
255,255),BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,Parent=o.track})o.
window:Create('UICorner',{CornerRadius=UDim.new(0,13),Parent=o.progress})o.
window:Create('UIGradient',{Offset=Vector2.new(0,0.5),Rotation=2,Transparency=
NumberSequence.new{NumberSequenceKeypoint.new(0,0.85),NumberSequenceKeypoint.
new(1,0)},Parent=o.progress},{Color={'SliderProgress',ah.toColorSequence}})o.
progressGlow=o.window:CreateGlow(o.progress,'AccentColor',20,1)o.handle=o.window
:Create('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=k(),Size=UDim2.
fromOffset(h.X,h.Y),BorderSizePixel=0,ZIndex=50,BackgroundTransparency=1,Parent=
o.progress},{BackgroundColor3='SliderHandle'})o.window:Create('UICorner',{
CornerRadius=UDim.new(1,0),Parent=o.handle})o.handleGlow=o.window:CreateGlow(o.
handle,Color3.fromRGB(255,255,255),10,1)o.handleStroke=o.window:Create(
'UIStroke',{Transparency=1,Parent=o.handle},{Color='SliderStroke'})o.interact=o.
window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),
Text='',TextTransparency=1,ZIndex=10,Parent=o.track})o.window:ConnectFor(o,o.
main.MouseEnter,function()if not o.window:_interactive()then return end ag.
tweenService:Create(o.track,d,{BackgroundColor3=o.window.theme.
SliderBackgroundHover}):Play()end)o.window:ConnectFor(o,o.main.MouseLeave,
function()ag.tweenService:Create(o.track,d,{BackgroundColor3=o.window.theme.
SliderBackground}):Play()end)o.window:ConnectFor(o,o.interact.InputBegan,
function(p)if p.UserInputType==Enum.UserInputType.MouseButton1 or p.
UserInputType==Enum.UserInputType.Touch then am.click()o.dragging=true o:
_setHeld(true)o:_updateFromMouse()if o._dragConnection then o._dragConnection:
Disconnect()o._dragConnection=nil end o._dragConnection=ag.runService.
RenderStepped:Connect(function()if o.window.unloaded or not o.dragging then if o
._dragConnection then o._dragConnection:Disconnect()o._dragConnection=nil end
return end o:_updateFromMouse()end)end end)o.window:ConnectFor(o,ag.
userInputService.InputEnded,function(p)if p.UserInputType==Enum.UserInputType.
MouseButton1 or p.UserInputType==Enum.UserInputType.Touch then o:_endDrag()end
end)o.window:ConnectFor(o,ag.userInputService.WindowFocusReleased,function()o:
_endDrag()end)if o.description and not o.minimal then o.descriptor=ac(ab.Parent.
descriptor).new(o.tab,{description=o.description})end o.window:ConnectFor(o,o.
main:GetPropertyChangedSignal'AbsoluteSize',function()if o.window.animating or(o
.window.hidden and o.window.hasShownOnce)then return end o:_applyLayout()end)o:
_applyLayout()if o.minimal then o.main.Size=UDim2.new(1,-20,0,41)o.track.
AnchorPoint=Vector2.new(0.5,0.5)o.track.Position=UDim2.new(0.5,0,0.5,0)o.track.
Size=UDim2.new(1,-30,0,14)end o:_renderProgress()return o end function ae.
_buildLabel(m)m.container=m.window:Create('Frame',{AnchorPoint=Vector2.new(0,0.5
),Position=UDim2.new(0,20,0.5,0),Size=UDim2.fromOffset(170,33),
BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,Parent=m.main})m.
containerLayout=m.window:Create('UIListLayout',{Padding=UDim.new(0,2),
VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.
LayoutOrder,Parent=m.container})m.titleContainer=m.window:Create('Frame',{Size=
UDim2.new(1,0,0,16),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,Parent=m
.container})m.window:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=
Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
SortOrder=Enum.SortOrder.LayoutOrder,Parent=m.titleContainer})m.titleFlex=m.
window:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.None,Parent=m.
titleContainer})if m.icon then m.iconLabel=m.window:Create('ImageLabel',{Image=m
.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=0,BackgroundTransparency=1,
ZIndex=5,ImageTransparency=1,Parent=m.titleContainer},{ImageColor3=
'ContentColor'})end m.title=m.window:Create('TextLabel',{Text=al.t(m.name),Size=
UDim2.new(1,0,0,16),BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,
TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,
RichText=true,LayoutOrder=1,ZIndex=5,TextTransparency=1,Parent=m.titleContainer}
,{TextColor3='ContentColor',FontFace='Font'})m.window:Create('UIFlexItem',{
FlexMode=Enum.UIFlexMode.Shrink,Parent=m.title})m.valueHost=m.window:Create(
'Frame',{Size=UDim2.new(1,0,0,16),BackgroundTransparency=1,BorderSizePixel=0,
ZIndex=6,LayoutOrder=1,Parent=m.container})m.valueOdo=ai.new(m.window,m.
valueHost,{textSize=15,alignment=Enum.HorizontalAlignment.Left,transparency=1,
duration=0.28})m.valueOdo:snap(m:_format(m.value))end function ae._setMainHeight
(m,n)if m._widthManaged then m.main.Size=UDim2.new(m.main.Size.X.Scale,m.main.
Size.X.Offset,0,n)else m.main.Size=UDim2.new(1,-20,0,n)end end function ae.
_applyLayout(m)if m.minimal then return end local n=m.main.AbsoluteSize.X local
o=if n>0 and n<g then'narrow'else'wide'if m._layoutMode==o then return end m.
_layoutMode=o if o=='narrow'then m:_setMainHeight(70)m.container.AnchorPoint=
Vector2.new(0,0)m.container.Position=UDim2.new(0,20,0,14)m.container.Size=UDim2.
new(1,-40,0,16)m.containerLayout.FillDirection=Enum.FillDirection.Horizontal m.
titleFlex.FlexMode=Enum.UIFlexMode.Fill m.valueHost.AutomaticSize=Enum.
AutomaticSize.X m.valueHost.Size=UDim2.new(0,0,0,16)m.track.AnchorPoint=Vector2.
new(0.5,1)m.track.Position=UDim2.new(0.5,0,1,-14)m.track.Size=UDim2.new(1,-30,0,
14)else m:_setMainHeight(65)m.container.AnchorPoint=Vector2.new(0,0.5)m.
container.Position=UDim2.new(0,20,0.5,0)m.container.Size=UDim2.new(0,170,0,33)m.
containerLayout.FillDirection=Enum.FillDirection.Vertical m.titleFlex.FlexMode=
Enum.UIFlexMode.None m.valueHost.AutomaticSize=Enum.AutomaticSize.None m.
valueHost.Size=UDim2.new(1,0,0,16)m.track.AnchorPoint=Vector2.new(1,0.5)m.track.
Position=UDim2.new(1,-15,0.5,0)m.track.Size=UDim2.new(0,222,0,14)end end
function ae._format(m,n)local o=string.format('%.'..m._decimals..'f',n)if m.
suffix~=''then return o..' '..m.suffix end return o end function ae._pillTravel(
m)return math.max(m.track.AbsoluteSize.X,0)end function ae._renderProgress(m,n)
local o=m.range[2]-m.range[1]local p=if o~=0 then math.clamp((m.value-m.range[1]
)/o,0,1)else 0 local q=j(p)if n then ag.tweenService:Create(m.progress,n,{Size=q
}):Play()else m.progress.Size=q end end function ae._updateFromMouse(m)local n=m
:_pillTravel()if n<=0 then return end local o=l(ag.userInputService:
GetMouseLocation().X,m.track.AbsolutePosition.X,n)local p=c(m.range,m.increment,
m.range[1]+o*(m.range[2]-m.range[1]))if p~=m.value then m.value=p if m.valueOdo
then m.valueOdo:snap(m:_format(p))end m._lastValue=p m:_renderProgress(f)m:
_fireCallback(p)end end function ae._endDrag(m)if not m.dragging then return end
m.dragging=false m:_setHeld(false)if m._dragConnection then m._dragConnection:
Disconnect()m._dragConnection=nil end local n=m.range[2]-m.range[1]m.window:
_siaUsed(m,'set',if n>0 then(m.value-m.range[1])/n else 0)m.window:_persist(m)
end function ae._setHeld(m,n)if not n then m:_fireCallback(m.value)end local o=
if n then i else h m._handleWidth=o.X ag.tweenService:Create(m.handle,e,{Size=
UDim2.fromOffset(o.X,o.Y),BackgroundTransparency=if n then 0.7 else 0}):Play()ag
.tweenService:Create(m.handleStroke,e,{Transparency=if n then 0.6 else 1}):Play(
)m:_renderProgress(e)end function ae._fireCallback(m,n)m.window:_runGuarded(m,m.
callback,n,m.dragging==true)end function ae.Set(m,n,o)n=c(m.range,m.increment,n)
m.value=n if m.valueOdo then m.valueOdo:to(m:_format(n),n>=(m._lastValue or n))
end m._lastValue=n m:_renderProgress(d)if not o then m:_fireCallback(n)m.window:
_persist(m)end end local m=TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out,0,false,0.35)function ae._setShown(n,o,p)local q=n.window if
o then q:_revealCommon(n,p)q:_reveal(n.track,{BackgroundTransparency=0},p)q:
_reveal(n.progress,{BackgroundTransparency=0},p)q:_reveal(n.handle,{
BackgroundTransparency=0},p)if n.valueOdo then n.valueOdo:reveal(0.3,p)end q:
_reveal(n.progressGlow,{Transparency=math.max(0.55,q.theme.AccentGlow)},p,m)q:
_reveal(n.handleGlow,{Transparency=0.8},p,m)else q:_hideCommon(n,p)q:_reveal(n.
track,{BackgroundTransparency=1},p)q:_reveal(n.progress,{BackgroundTransparency=
1},p)q:_reveal(n.handle,{BackgroundTransparency=1},p)if n.valueOdo then n.
valueOdo:reveal(1,p)end q:_reveal(n.progressGlow,{Transparency=1},p,m)q:_reveal(
n.handleGlow,{Transparency=1},p,m)end end function ae._refreshTheme(n)ag.
tweenService:Create(n.progressGlow,TweenInfo.new(0.5,Enum.EasingStyle.Quint,Enum
.EasingDirection.Out),{Transparency=math.max(0.55,n.window.theme.AccentGlow)}):
Play()end function ae._minWidth(n)if n.minimal then return 100 end local o=40 if
n.icon then o+=22 end o+=ah.textWidth(n.window.theme.Font,16,al.resolve(n.name))
o+=12 o+=ah.textWidth(n.window.theme.Font,15,n:_format(n.value))return math.max(
o,160)end aj(ae)ak(ae)return ae end)()end,[24]=function()local aa,ab,ac=a(24)
local ad return(function(...)local ae={}ae.__index=ae ae.__type='Statistic'local
af=ab.Parent.Parent.utility local ag,ah,ai,aj,ak,al,am=ac(af.variables),ac(af.
functions),ac(af.odometer),ac(af.moveable),ac(af.constants),ac(af.locale),ac(af.
log)local b,c,d,e=ak.statAccents,NumberSequence.new{NumberSequenceKeypoint.new(0
,0.85),NumberSequenceKeypoint.new(1,0)},41,TweenInfo.new(0.6,Enum.EasingStyle.
Exponential)local function f(g)return g.fill.Keypoints[1].Value end
local function g(h)if h>0 then return string.format('+%.1f%%',h)elseif h<0 then
return string.format('%.1f%%',h)else return'0%'end end local function h(i)if
typeof(i)~='number'then return tostring(i)end local j=math.round(math.abs(i))
local k=string.format('%.0f',j)local l=k:reverse():gsub('%d%d%d','%0,'):reverse(
)if l:sub(1,1)==','then l=l:sub(2)end return if i<0 and j~=0 then'-'..l else l
end local function i(j)local k=math.round(j)if k>0 then return'+'..h(k)elseif k<
0 then return h(k)else return'0'end end function ae.new(j,k)k=if typeof(k)==
'table'then k else{}local l=setmetatable({tab=assert(j,
'Missing argument #1 (Tab expected)'),window=j.window,name=k.name or k.Name or
'Statistic',icon=k.icon or k.Icon,description=k.description or k.Description,
value=if(k.value or k.Value)~=nil then(k.value or k.Value)else 0,_hasValue=(k.
value or k.Value)~=nil,numberEasing=if(k.numberEasing~=nil)then k.numberEasing
elseif k.NumberEasing~=nil then k.NumberEasing else true,changeMode=k.changeMode
or k.ChangeMode or'percentage',changeBaseline=k.changeBaseline or k.
ChangeBaseline or'previous',prefix=k.prefix or k.Prefix or'',suffix=k.suffix or
k.Suffix or'',compact=k.compact or k.Compact or j.compact or false,display=(k.
display or k.Display or'value'),_initialValue=if(k.value or k.Value)~=nil then(k
.value or k.Value)else nil,_lastChange=0},ae)if l.compact then l:_buildCompact()
else l:_buildFull()end if l.description then if l.compact then am.warn(`Rayfield: a compact stat has no room for a description, ignoring it on '{
l.name}'.`)else l.descriptor=ac(ab.Parent.descriptor).new(l.tab,{description=l.
description})end end return l end function ae._buildFull(j)local k=j.window j.
main=k:Create('Frame',{Size=UDim2.new(1,-20,0,90),BorderSizePixel=0,Name=j.name,
ZIndex=5,BackgroundTransparency=1,Parent=j.tab.tabPage},{BackgroundColor3=
'StatBackground',BackgroundTransparency='ElementTransparency'})k:Create(
'UICorner',{Parent=j.main},{CornerRadius='ElementCornerRadius'})j.stroke=k:
Create('UIStroke',{Transparency=1,Color=Color3.fromRGB(255,255,255),Parent=j.
main},{Transparency='ElementStrokeTransparency'})j.strokeGradient=k:Create(
'UIGradient',{Rotation=2,Offset=Vector2.new(0,0.5),Color=b.neutral.stroke,
Transparency=c,Parent=j.stroke})j.titleContainer=k:Create('Frame',{Size=UDim2.
new(1,-40,0,32),Position=UDim2.fromOffset(20,15),BorderSizePixel=0,LayoutOrder=-
1,BackgroundTransparency=1,ZIndex=5,Parent=j.main})j.gradientContainer=k:Create(
'Frame',{Size=UDim2.fromScale(1,1),Position=UDim2.fromOffset(0,0),
BorderSizePixel=0,BackgroundTransparency=1,BackgroundColor3=Color3.fromRGB(255,
255,255),ZIndex=5,Parent=j.main})j.glow=k:CreateGlow(j.main,f(b.neutral),13,1)j.
title=k:Create('TextLabel',{Text=al.t(j.name),Size=UDim2.fromOffset(300,19),
BorderSizePixel=0,BackgroundTransparency=1,TextSize=19,TextXAlignment=Enum.
TextXAlignment.Left,TextWrapped=true,LayoutOrder=1,ZIndex=10,TextTransparency=1,
Parent=j.titleContainer},{TextColor3='ContentColor',FontFace='TitleFont'})j.
mainGradient=k:Create('UIGradient',{Rotation=2,Offset=Vector2.new(0,0.5),Color=b
.neutral.fill,Transparency=c,Parent=j.gradientContainer})k:Create('UICorner',{
Parent=j.gradientContainer},{CornerRadius='ElementCornerRadius'})if j.icon then
j.iconLabel=k:Create('ImageLabel',{Image=j.icon,Size=UDim2.fromOffset(32,32),
BorderSizePixel=0,BackgroundTransparency=1,ZIndex=10,ImageTransparency=1,Parent=
j.titleContainer},{ImageColor3='ContentColor'})end j.containerLayout=k:Create(
'UIListLayout',{Padding=UDim.new(0,8),FillDirection=Enum.FillDirection.
Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=
Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Parent=j.
titleContainer})j.valueHost=k:Create('Frame',{AnchorPoint=Vector2.new(0,1),
Position=UDim2.new(0,20,1,-15),Size=UDim2.fromOffset(200,20),
BackgroundTransparency=1,BorderSizePixel=0,ZIndex=10,Parent=j.main})j.changeHost
=k:Create('Frame',{AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-20,1,-15),
Size=UDim2.fromOffset(200,15),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=
10,Parent=j.main})j.valueOdo=ai.new(k,j.valueHost,{textSize=20,alignment=Enum.
HorizontalAlignment.Left,transparency=1})j.valueOdo:snap(j:_formatValue(j.value)
)j.changeOdo=ai.new(k,j.changeHost,{textSize=15,alignment=Enum.
HorizontalAlignment.Right,transparency=1})j.changeOdo:snap(j:_formatChange(0))j.
_accentGradients={j.strokeGradient,j.mainGradient}end function ae._buildCompact(
j)local k,l=j.window,j.tab.compact or false j.main=k:Create('Frame',{Name=j.name
,Size=if l then UDim2.fromOffset(0,d)else UDim2.new(1,-20,0,d),AutomaticSize=if
l then Enum.AutomaticSize.X else Enum.AutomaticSize.None,ClipsDescendants=true,
BorderSizePixel=0,ZIndex=5,BackgroundTransparency=1,Parent=j.tab.tabPage},{
BackgroundColor3='StatBackground',BackgroundTransparency='ElementTransparency'})
k:Create('UICorner',{Parent=j.main},{CornerRadius='ElementCornerRadius'})j.
stroke=k:Create('UIStroke',{Transparency=1,Color=Color3.fromRGB(255,255,255),
Parent=j.main},{Transparency='ElementStrokeTransparency'})j.strokeGradient=k:
Create('UIGradient',{Rotation=2,Offset=Vector2.new(0,0.5),Color=b.neutral.stroke
,Transparency=c,Parent=j.stroke})if l then k:Create('UIFlexItem',{FlexMode=Enum.
UIFlexMode.Fill,Parent=j.main})end k:Create('UIListLayout',{FillDirection=Enum.
FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalFlex=Enum.UIFlexAlignment.Fill,Parent=j.main})j.card=k:Create('Frame',
{AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,d),BackgroundColor3=
Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=5,BackgroundTransparency=1,
Parent=j.main})k:Create('UICorner',{Parent=j.card},{CornerRadius=
'ElementCornerRadius'})j.mainGradient=k:Create('UIGradient',{Rotation=2,Offset=
Vector2.new(0,0.5),Color=b.neutral.fill,Transparency=c,Parent=j.card})k:Create(
'UIPadding',{PaddingLeft=UDim.new(0,15),PaddingRight=UDim.new(0,15),Parent=j.
card})k:Create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalFlex=Enum.
UIFlexAlignment.SpaceBetween,Padding=UDim.new(0,10),Parent=j.card})j.
titleContainer=k:Create('Frame',{AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.
fromOffset(0,16),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=0,ZIndex
=6,Parent=j.card})k:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Shrink,Parent=
j.titleContainer})k:Create('UIListLayout',{Padding=UDim.new(0,6),FillDirection=
Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.
LayoutOrder,Parent=j.titleContainer})if j.icon then j.iconLabel=k:Create(
'ImageLabel',{Image=j.icon,Size=UDim2.fromOffset(20,20),BorderSizePixel=0,
BackgroundTransparency=1,LayoutOrder=0,ZIndex=6,ImageTransparency=1,Parent=j.
titleContainer},{ImageColor3='ContentColor'})end j.title=k:Create('TextLabel',{
Text=al.t(j.name),Size=UDim2.fromOffset(0,16),AutomaticSize=Enum.AutomaticSize.X
,BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.
TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,LayoutOrder=1,ZIndex=6,
TextTransparency=1,Parent=j.titleContainer},{TextColor3='ContentColor',FontFace=
'Font'})k:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Shrink,Parent=j.title})j
.readoutHost=k:Create('Frame',{AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.
fromOffset(0,18),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=1,ZIndex
=6,Parent=j.card})j.readoutOdo=ai.new(k,j.readoutHost,{textSize=17,alignment=
Enum.HorizontalAlignment.Right,transparency=1})j.readoutOdo:snap(j.display==
'change'and j:_formatChange(0)or j:_formatValue(j.value))j._accentGradients={j.
strokeGradient,j.mainGradient}end function ae._setAccent(j,k,l)local m=b[k]j.
strokeGradient.Color=m.stroke j.mainGradient.Color=m.fill if j.glow then j.glow.
Color=f(m)end local n,o=if l==1 then 14 elseif l==-1 then-10 else 2,if l==1 then
Vector2.new(0.04,0.5)elseif l==-1 then Vector2.new(-4E-2,0.5)else Vector2.new(0,
0.5)for p,q in j._accentGradients do ag.tweenService:Create(q,e,{Rotation=n,
Offset=o}):Play()end end function ae._formatValue(j,k)return j.prefix..h(k)..j.
suffix end function ae._formatChange(j,k)if j.changeMode=='absolute'then return
i(k)else return g(k)end end function ae._showValue(j,k,l,m,n)if j.numberEasing
and not n then k:to(j:_formatValue(l),l>=m)else k:snap(j:_formatValue(l))end end
function ae._updateFullReadouts(j,k,l,m,n,o,p)j:_showValue(j.valueOdo,k,l,p)if o
then j.changeOdo:snap(o)j._lastChange=0 elseif j.numberEasing and not n then j.
changeOdo:to(j:_formatChange(m),m>=j._lastChange)j._lastChange=m else j.
changeOdo:snap(j:_formatChange(m or 0))j._lastChange=m or 0 end end function ae.
_updateCompactReadout(j,k,l,m,n,o,p)if j.display=='change'then if o then j.
readoutOdo:snap(o)j._lastChange=0 elseif j.numberEasing and not n then j.
readoutOdo:to(j:_formatChange(m),m>=j._lastChange)j._lastChange=m else j.
readoutOdo:snap(j:_formatChange(m or 0))j._lastChange=m or 0 end else j:
_showValue(j.readoutOdo,k,l,p)end end function ae.Set(j,k)assert(typeof(k)==
'number','Statistic:Set() - value must be a number, got '..typeof(k))local l,m=j
.value,not j._hasValue j.value=k j._hasValue=true if m then j._initialValue=k
end local n=if j.changeBaseline=='initial'then j._initialValue else l local o,p,
q,r,s=m or n==k if o then p=0 r='neutral's=0 elseif n==0 then local t,u=if k>0
then'+'else'-',if j.changeMode=='percentage'then'\u{221e}%'else'\u{221e}'q=t..u
r=if k>0 then'positive'else'negative's=if k>0 then 1 else-1 elseif j.changeMode
=='percentage'then p=((k-n)/math.abs(n))*100 s=if p>0 then 1 elseif p<0 then-1
else 0 r=if s==1 then'positive'elseif s==-1 then'negative'else'neutral'else p=k-
n s=if p>0 then 1 elseif p<0 then-1 else 0 r=if s==1 then'positive'elseif s==-1
then'negative'else'neutral'end j:_setAccent(r,s)if j.compact then j:
_updateCompactReadout(k,l,p,o,q,m)else j:_updateFullReadouts(k,l,p,o,q,m)end end
function ae.ResetBaseline(j,k)local l,m,n=j.value,not j._hasValue,if typeof(k)==
'number'then k else j.value j._initialValue=n j.value=n j._hasValue=true j.
_lastChange=0 if j.compact then if j.display=='change'then j.readoutOdo:snap(j:
_formatChange(0))else j:_showValue(j.readoutOdo,n,l,m)end else j.changeOdo:snap(
j:_formatChange(0))j:_showValue(j.valueOdo,n,l,m)end j:_setAccent('neutral',0)
end function ae._setShown(j,k,l)local m=j.window if j.compact then m:_reveal(j.
main,{BackgroundTransparency=if k then(j.window.theme.ElementTransparency or 0)
else 1},l)m:_reveal(j.stroke,{Transparency=if k then j.window.theme.
ElementStrokeTransparency else 1},l)m:_reveal(j.card,{BackgroundTransparency=if
k then 0 else 1},l)m:_reveal(j.title,{TextTransparency=if k then 0 else 1},l)if
j.iconLabel then m:_reveal(j.iconLabel,{ImageTransparency=if k then 0 else 1},l)
end j.readoutOdo:reveal(if k then 0 else 1,l)return end if k then m:
_revealCommon(j,l)m:_reveal(j.gradientContainer,{BackgroundTransparency=0},l)m:
_reveal(j.glow,{Transparency=0.82},l)j.valueOdo:reveal(0,l)j.changeOdo:reveal(0,
l)else m:_hideCommon(j,l)m:_reveal(j.gradientContainer,{BackgroundTransparency=1
},l)m:_reveal(j.glow,{Transparency=1},l)j.valueOdo:reveal(1,l)j.changeOdo:
reveal(1,l)end end function ae._minWidth(j)local k=40 if j.icon then k+=26 end k
+=ah.textWidth(j.window.theme.Font,16,al.resolve(j.name))local l=if j.display==
'change'then j:_formatChange(0)else j:_formatValue(j.value)k+=ah.textWidth(j.
window.theme.Font,17,l)return k end aj(ae)return ae end)()end,[25]=function()
local aa,ab,ac=a(25)local ad return(function(...)local ae={}ae.__index=ae ae.
__type='Tab'local af=ab.Parent.Parent.utility local ag,ah,ai,aj,ak,al,am,b=ac(af
.variables),ac(af.ordering),ac(af.HapticEngine),ac(af.locale),ac(af.pageHeading)
,ac(ab.Parent.search),ac(ab.Parent.tabSelector),ac(af.tabMotion)local function c
(d,e)for f,g in e do if g.__type=='Group'then c(d,g.elements)else d:
_unregisterControl(g)end if g.connections then for h,i in g.connections do d:
Disconnect(i)end g.connections=nil end if g._dragConnection then g.
_dragConnection:Disconnect()g._dragConnection=nil end if d._recordingKeybind==g
then d._recordingKeybind=nil end if g._outsideClickConn then d:Disconnect(g.
_outsideClickConn)g._outsideClickConn=nil end end end local d,e=TweenInfo.new(
0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),TweenInfo.new(0.25,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out)function ae.new(f,g)g=if typeof(g)==
'table'then g else{}local h=setmetatable({window=assert(f,
'Missing argument #1 (Window expected)'),name=g.name or g.Name,icon=g.icon or g.
Icon,neglectSelector=g.neglectSelector or g.NeglectSelector or false,customOrder
=g.customOrder or g.CustomOrder or 0,forgetState=g.forgetState or g.ForgetState
or false,elements={},connections={}},ae)assert(h.name or h.icon,
'A tab needs a name or an icon.')if not h.neglectSelector then am.build(h,h.
window.layout)end local i,j=f.layout.tabPageLeftInset or 10,f.layout.
tabPageRightInset or 10 h.tabPage=h.window:Create('ScrollingFrame',{Name=h.name,
Size=UDim2.new(1,-(i+j),1,0),Position=UDim2.new(0,i,0,68),AnchorPoint=Vector2.
new(0,0.5),BorderSizePixel=0,BackgroundTransparency=1,AutomaticCanvasSize=Enum.
AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0),ScrollBarThickness=0,
ScrollingDirection=Enum.ScrollingDirection.Y,LayoutOrder=h.customOrder or 0,
Parent=h.window.elements})if f.layout.mode=='sidebar'then local k=f.sidebar.Size
.X.Offset+i h.pageTitle=f:Create('TextLabel',{Name='PageTitle',Text=aj.t(h.name)
,Position=UDim2.new(0,k,0.5,0),Size=UDim2.new(1,-(k+80),1,0),AnchorPoint=Vector2
.new(0,0.5),BackgroundTransparency=1,BorderSizePixel=0,TextSize=20,
TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.
Center,TextWrapped=false,TextTruncate=Enum.TextTruncate.AtEnd,Visible=false,
ZIndex=3,Parent=f.topbar},{TextColor3='TitlingColor',FontFace='TitleFont'})end h
.tabPageLayout=h.window:Create('UIListLayout',{Padding=UDim.new(0,7),
FillDirection=Enum.FillDirection.Vertical,VerticalAlignment=Enum.
VerticalAlignment.Top,HorizontalAlignment=if f.layout.mode=='sidebar'then Enum.
HorizontalAlignment.Left else Enum.HorizontalAlignment.Center,SortOrder=Enum.
SortOrder.LayoutOrder,Parent=h.tabPage})h.window:Create('UIPadding',{PaddingTop=
UDim.new(0,10),PaddingBottom=UDim.new(0,33),Parent=h.tabPage})if not h.
neglectSelector then table.insert(h.connections,h.window:Connect(h.
topbarItemInteract.MouseButton1Click,function()ai.click()h:Select()end))table.
insert(h.connections,h.window:Connect(h.topbarItemInteract.MouseEnter,function()
if not h.window:_interactive()then return end if h.window.selectedTab~=h then h:
_applyVisual('hover',e)h:_spinGradients()end end))table.insert(h.connections,h.
window:Connect(h.topbarItemInteract.MouseLeave,function()if h.window.selectedTab
~=h then h:_applyVisual('unselected',e)end end))end return h end function ae.
_applyVisual(f,g,h)if f.neglectSelector or not f.topbarItem then return end
local i=am.states[f.window.layout.mode][g]if not i then return end am.
applyVisual(f,i,h)end function ae._spinGradients(f)if f.neglectSelector then
return end local g=TweenInfo.new(0.7,Enum.EasingStyle.Quint,Enum.EasingDirection
.Out)for h,i in{f.topbarItemGradient,f.topbarItemStrokeGradient}do i.Rotation=-
270 ag.tweenService:Create(i,g,{Rotation=90}):Play()end end function ae.Select(f
,g)local h=f.window.selectedTab if f.window._sia then f.window._sia:tab(table.
find(f.window.tabs,f)or 0)end if f.window._searching then al.close(f.window,{
showTabs=true,jumpTo=false})end f.window.selectedTab=f f.window:_jumpTo(f.
tabPage)for i,j in f.window.tabs do if j.pageTitle then j.pageTitle.Visible=j==f
end end local i=g or not f.window:_interactive()if not f.neglectSelector and not
i then f:_applyVisual('selected',d)if h and h~=f then b.play(f.topbarItemAccent,
h.topbarItemAccent,f.window.layout.mode=='sidebar')end end for j,k in f.window.
tabs do if k~=f.window.selectedTab then k:Deselect(i)end end if f~=f.window.
rfSettings and f.window.settingsAction and not i then ag.tweenService:Create(f.
window.settingsAction.iconLabel,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{ImageTransparency=0.6}):Play()end end function ae.Deselect
(f,g)if f.pageTitle then f.pageTitle.Visible=false end if not f.neglectSelector
and not g then f:_applyVisual('unselected',d)end end function ae._register(f,g,h
)ak.collapse(f,g)table.insert(f.elements,g)if h then f.window:_siaElement(g,h)
end ah(g,#f.elements*10)f.window:_restoreLate(g)if not f.window.hidden then g:
_setShown(true,true)end return g end function ae.CreateButton(f,g)return f:
_register(ac(ab.Parent.button).new(f,g),'button')end function ae.CreateToggle(f,
g)return f:_register(ac(ab.Parent.toggle).new(f,g),'toggle')end function ae.
CreateSwitch(f,g)return f:CreateToggle(g)end function ae.CreateSection(f,g)local
h=f:_register(ac(ab.Parent.section).new(f,g))if f.window._sia then f.window._sia
:section(f.window:_siaTab(f),g and(g.name or g.Name))end return h end function
ae.CreateText(f,g)return f:_register(ac(ab.Parent.text).new(f,g))end function ae
.CreateDivider(f,g)return f:_register(ac(ab.Parent.divider).new(f,g))end
function ae.CreateProgress(f,g)return f:_register(ac(ab.Parent.progress).new(f,g
))end function ae.CreateConsole(f,g)return f:_register(ac(ab.Parent.console).
new(f,g))end function ae.CreateStat(f,g)return f:_register(ac(ab.Parent.stat).
new(f,g))end function ae.CreateSlider(f,g)return f:_register(ac(ab.Parent.slider
).new(f,g),'slider')end function ae.CreateDropdown(f,g)return f:_register(ac(ab.
Parent.dropdown).new(f,g),'dropdown')end function ae.CreateInput(f,g)return f:
_register(ac(ab.Parent.input).new(f,g),'input')end function ae.CreateKeybind(f,g
)return f:_register(ac(ab.Parent.keybind).new(f,g),'keybind')end function ae.
CreateColorPicker(f,g)return f:_register(ac(ab.Parent.colorpicker).new(f,g),
'colorpicker')end function ae.CreateGroup(f,g)return f:_register(ac(ab.Parent.
group).new(f,g))end function ae._moveElement(f,g,h)local i=table.find(f.elements
,g)if not i then return end table.remove(f.elements,i)h=math.clamp(h,1,#f.
elements+1)table.insert(f.elements,h,g)for j,k in f.elements do ah(k,j*10)end
end function ae.Remove(f)local g=f.window if g._searching then al.close(g,{
showTabs=true,jumpTo=g.selectedTab and g.selectedTab.tabPage})end local h=table.
find(g.tabs,f)if h then table.remove(g.tabs,h)end if g.selectedTab==f then g.
selectedTab=nil for i,j in ipairs(g.tabs)do if not j.neglectSelector then j:
Select()break end end end c(g,f.elements)for i,j in f.connections do g:
Disconnect(j)end f.connections={}if f.topbarItem then g:DestroySubtree(f.
topbarItem)end if f.pageTitle then g:DestroySubtree(f.pageTitle)f.pageTitle=nil
end if f.tabPage then g:DestroySubtree(f.tabPage)end f.topbarItem=nil f.tabPage=
nil f.elements={}end return ae end)()end,[26]=function()local aa,ab,ac=a(26)
local ad return(function(...)local ae={}ae.__index=ae ae.__type='TabSection'
local af,ag,ah,ai,aj=ac(ab.Parent.Parent.utility.locale),ac(ab.Parent.Parent.
utility.log),20,6,3 local function ak(al)for am,b in al.tabs do if not b.
neglectSelector then return true end end return#al.tabSections>0 end function ae
.new(al,am)am=if typeof(am)=='table'then am else{}local b=setmetatable({window=
assert(al,'Missing argument #1 (Window expected)'),name=am.name or am.Name or
'Section',icon=am.icon or am.Icon},ae)if al.layout.mode~='sidebar'then if not al
._warnedTabSection then al._warnedTabSection=true ag.warn
[[Rayfield: Window:CreateSection needs the sidebar layout; it does nothing on the top strip.]]
end b.inert=true return b end b.main=al:Create('Frame',{Name=b.name,Size=UDim2.
new(1,-ah*2,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
BorderSizePixel=0,Visible=false,Parent=al.tabList})b.padding=al:Create(
'UIPadding',{PaddingTop=UDim.new(0,if ak(al)then ai else 0),PaddingBottom=UDim.
new(0,aj),Parent=b.main})al:Create('UIListLayout',{FillDirection=Enum.
FillDirection.Horizontal,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.
LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Left,VerticalAlignment=
Enum.VerticalAlignment.Top,Parent=b.main})if b.icon then b.iconLabel=al:Create(
'ImageLabel',{Image=b.icon,Size=UDim2.fromOffset(16,16),BackgroundTransparency=1
,BorderSizePixel=0,LayoutOrder=0,ImageTransparency=1,Parent=b.main},{ImageColor3
='ContentColor'})end b.title=al:Create('TextLabel',{Text=af.t(b.name),Size=UDim2
.fromOffset(0,15),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,
BorderSizePixel=0,TextSize=15,TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Bottom,TextWrapped=true,LayoutOrder=1,
TextTransparency=1,Parent=b.main},{TextColor3='ContentColor',FontFace='Font'})
return b end function ae._setShown(al,am,b)if not al.main then return end local
c=al.window c:_reveal(al.title,{TextTransparency=if am then 0.6 else 1},b)if al.
iconLabel then c:_reveal(al.iconLabel,{ImageTransparency=if am then 0.65 else 1}
,b)end end function ae._setVisible(al,am)if al.main then al.main.Visible=am end
end function ae.Remove(al)local am=table.find(al.window.tabSections,al)if am
then table.remove(al.window.tabSections,am)end al.window:DestroySubtree(al.main)
al.main=nil end return ae end)()end,[27]=function()local aa,ab,ac=a(27)local ad
return(function(...)local ae=ab.Parent.Parent.utility local af,ag,ah,ai,aj=ac(ae
.variables),ac(ae.functions),ac(ae.locale),ac(ae.image),{}local function ak(al)
if type(al)~='string'or al==''then return'?'end local am=utf8.offset(al,2)local
b=if am then string.sub(al,1,am-1)else al return string.upper(b)end aj.states={
top={selected={background=0,stroke=0,content=0,accent=0},hover={background=0.4,
stroke=0.3,content=0.3,accent=1},unselected={background=0.8,stroke=0.65,content=
0.5,accent=1},hidden={background=1,stroke=1,content=1,accent=1}},sidebar={
selected={background=0.4,stroke=0.18,content=0,shadow=0.8,accent=0,accentIcon=
true},hover={background=0.7,stroke=0.8,content=0.3,shadow=1,accent=0.7},
unselected={background=1,stroke=1,content=0.18,shadow=1,accent=1},hidden={
background=1,stroke=1,content=1,shadow=1,accent=1}}}local function al(am,b,c)am.
topbarItemGradient=am.window:Create('UIGradient',{Rotation=90,Parent=b},{Color={
'TabBackground',ag.toColorSequence}})am.topbarItemStrokeGradient=am.window:
Create('UIGradient',{Rotation=90,Parent=c},{Color={'TabStroke',ag.
toColorSequence}})end local function am(b,c,d)if d and not b.icon then b.
topbarItemInitial=b.window:Create('TextLabel',{Text=ak(b.name),Size=UDim2.
fromOffset(c,c),BorderSizePixel=0,BackgroundTransparency=1,TextSize=c-4,
TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.
Center,Visible=false,TextTransparency=1,Parent=b.topbarItemContainer},{
TextColor3='TabColor',FontFace='Font'})end if b.icon then local e=ai.lucideText(
b.icon)if e then b.topbarItemIconIsText=true b.topbarItemIcon=b.window:Create(
'TextLabel',{Text=e.Text,FontFace=e.FontFace,Size=UDim2.fromOffset(c,c),
BorderSizePixel=0,BackgroundTransparency=1,TextSize=c,TextXAlignment=Enum.
TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.Center,TextTransparency
=1,Parent=b.topbarItemContainer},{TextColor3=if d then'ContentColor'else
'TabColor'})else b.topbarItemIcon=b.window:Create('ImageLabel',{Image=b.icon,
Size=UDim2.fromOffset(c,c),BorderSizePixel=0,BackgroundTransparency=1,
ImageTransparency=1,Parent=b.topbarItemContainer},{ImageColor3=if d then
'ContentColor'else'TabColor'})end end if b.name then b.topbarItemTitle=b.window:
Create('TextLabel',{Text=ah.t(b.name),Size=UDim2.fromOffset(0,16),
BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,AutomaticSize=Enum.
AutomaticSize.XY,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,
LayoutOrder=1,TextTransparency=1,Parent=b.topbarItemContainer},{TextColor3=if d
then'ContentColor'else'TabColor',FontFace='Font'})end end local function b(c)c.
topbarItem=c.window:Create('Frame',{Name=c.name,Size=UDim2.fromOffset(0,34),
AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=Color3.fromRGB(255,255,255),
BorderSizePixel=0,BackgroundTransparency=1,Visible=false,LayoutOrder=c.
customOrder or 0,Parent=c.window.tabList})c.topbarItemInteract=c.window:Create(
'TextButton',{Active=false,BackgroundTransparency=1,Size=UDim2.fromScale(1,1),
BorderSizePixel=0,Text='',TextTransparency=1,Parent=c.topbarItem})c.window:
Create('UICorner',{Parent=c.topbarItem},{CornerRadius='PillCornerRadius'})c.
topbarItemStroke=c.window:Create('UIStroke',{ApplyStrokeMode=Enum.
ApplyStrokeMode.Border,Color=Color3.fromRGB(255,255,255),Transparency=1,Parent=c
.topbarItem})c.topbarItemAccent=c.window:Create('Frame',{Name='ActiveUnderline',
AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-2),Size=UDim2.new(
0.55,0,0,3),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=3,Parent=c.
topbarItem},{BackgroundColor3='AccentColor'})c.window:Create('UICorner',{
CornerRadius=UDim.new(1,0),Parent=c.topbarItemAccent})al(c,c.topbarItem,c.
topbarItemStroke)c.topbarItemContainer=c.window:Create('Frame',{Size=UDim2.
fromOffset(0,34),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,
BorderSizePixel=0,Parent=c.topbarItem})c.window:Create('UIPadding',{PaddingLeft=
UDim.new(0,13),PaddingRight=UDim.new(0,14),Parent=c.topbarItemContainer})c.
topbarItemLayout=c.window:Create('UIListLayout',{Padding=UDim.new(0,6),
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Center,
SortOrder=Enum.SortOrder.LayoutOrder,Parent=c.topbarItemContainer})am(c,16,false
)end local function c(d,e)d.topbarItem=d.window:Create('Frame',{Name=d.name,Size
=UDim2.new(1,-e.rowInset*2,0,e.rowHeight),BackgroundColor3=Color3.fromRGB(255,
255,255),BorderSizePixel=0,BackgroundTransparency=1,Visible=false,LayoutOrder=d.
customOrder or 0,Parent=d.window.tabList})d.topbarItemInteract=d.window:Create(
'TextButton',{Active=false,BackgroundTransparency=1,Size=UDim2.fromScale(1,1),
BorderSizePixel=0,Text='',TextTransparency=1,Parent=d.topbarItem})d.window:
Create('UICorner',{CornerRadius=UDim.new(0,e.rowCornerRadius),Parent=d.
topbarItem})d.topbarItemAccent=d.window:Create('Frame',{Name='ActiveAccent',
AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,6,0.5,0),Size=UDim2.
fromOffset(3,math.min(20,e.rowHeight-12)),BackgroundTransparency=1,
BorderSizePixel=0,ZIndex=2,Parent=d.topbarItem},{BackgroundColor3='AccentColor'}
)d.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=d.
topbarItemAccent})d.topbarItemStroke=d.window:Create('UIStroke',{ApplyStrokeMode
=Enum.ApplyStrokeMode.Border,Color=Color3.fromRGB(255,255,255),Transparency=1,
Parent=d.topbarItem})al(d,d.topbarItem,d.topbarItemStroke)d.topbarItemShadow=d.
window:Create('UIShadow',{BlurRadius=UDim.new(0,20),Color=Color3.fromRGB(255,255
,255),Offset=UDim2.new(0,0,0,-15),Spread=UDim2.new(0,10,0,-30),ZIndex=-1,
Transparency=1,Parent=d.topbarItem})d.topbarItemContainer=d.window:Create(
'Frame',{Size=UDim2.new(1,-e.rowPadding,0,24),Position=UDim2.new(0,e.rowPadding,
0.5,0),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,BorderSizePixel=0
,Parent=d.topbarItem})d.topbarItemLayout=d.window:Create('UIListLayout',{Padding
=UDim.new(0,e.rowContentSpacing),FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Parent=d.
topbarItemContainer})am(d,e.rowIconSize,true)end function aj.build(d,e)if e.mode
=='sidebar'then c(d,e)else b(d)end end function aj.setRowCollapsed(d,e,f)if f.
mode~='sidebar'or not d.topbarItem then return end if d.topbarItemTitle then d.
topbarItemTitle.Visible=not e end if d.topbarItemInitial then d.
topbarItemInitial.Visible=e end local g=if e then 0 else f.rowPadding d.
topbarItemContainer.Size=UDim2.new(1,-g,0,24)d.topbarItemContainer.Position=
UDim2.new(0,g,0.5,0)d.topbarItemLayout.HorizontalAlignment=if e then Enum.
HorizontalAlignment.Center else Enum.HorizontalAlignment.Left end function aj.
applyVisual(d,e,f)local g={[d.topbarItem]={BackgroundTransparency=e.background},
[d.topbarItemStroke]={Transparency=e.stroke}}if d.topbarItemAccent and e.accent
~=nil then g[d.topbarItemAccent]={BackgroundTransparency=e.accent}end if d.
topbarItemIcon then local h=if e.accentIcon and d.window.theme.AccentColor then
d.window.theme.AccentColor elseif d.window.layout.mode=='sidebar'then d.window.
theme.ContentColor else d.window.theme.TabColor if d.topbarItemIconIsText then g
[d.topbarItemIcon]={TextTransparency=e.content}d.topbarItemIcon.TextColor3=h
else g[d.topbarItemIcon]={ImageTransparency=e.content}d.topbarItemIcon.
ImageColor3=h end end if d.topbarItemTitle then g[d.topbarItemTitle]={
TextTransparency=e.content}end if d.topbarItemInitial then g[d.topbarItemInitial
]={TextTransparency=e.content}end if d.topbarItemShadow and e.shadow then g[d.
topbarItemShadow]={Transparency=e.shadow}end for h,i in g do if f then af.
tweenService:Create(h,f,i):Play()else for j,k in i do h[j]=k end end end end
return aj end)()end,[28]=function()local aa,ab,ac=a(28)local ad return(function(
...)local ae={}ae.__index=ae ae.__type='Tag'local af=ab.Parent.Parent.utility
local ag,ah,ai,aj,ak=ac(af.variables),ac(af.functions),ac(af.image),Color3.
fromRGB(255,175,15),TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out)function ae.new(al,am)am=if typeof(am)=='table'then am else{
}local b=setmetatable({window=assert(al,'Missing argument #1 (Window expected)')
,text=am.text or am.Text or am.title or am.Title,icon=am.icon or am.Icon,color=
am.color or am.Color or aj},ae)assert(b.icon or(b.text and b.text~=''),
'A Tag requires an icon, text, or both.')b.main=b.window:Create('Frame',{Name=
'Tag',Size=UDim2.fromOffset(10,24),AutomaticSize=Enum.AutomaticSize.X,
BackgroundColor3=b.color,BorderSizePixel=0,LayoutOrder=am.order or am.Order or 0
,BackgroundTransparency=1,Parent=b.window.tagContainer})b.window:Create(
'UICorner',{CornerRadius=UDim.new(1,0),Parent=b.main})b.window:Create(
'UIPadding',{PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10),Parent=b.
main})b.window:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.
FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
SortOrder=Enum.SortOrder.LayoutOrder,Parent=b.main})local c=ah.contrastColor(b.
color)b.iconLabel=b.window:Create('ImageLabel',{Name='Icon',Image=b.icon or'',
ImageColor3=c,Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,Visible=b.
icon~=nil,ZIndex=5,ImageTransparency=1,Parent=b.main})b.title=b.window:Create(
'TextLabel',{Name='Title',AnchorPoint=Vector2.new(0,0.5),Size=UDim2.fromOffset(
10,15),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,Text=b.text
or'',TextColor3=c,TextSize=15,TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,RichText=true,Visible=b.text~=nil and b.text~='',LayoutOrder=1,
ZIndex=5,TextTransparency=1,Parent=b.main},{FontFace='Font'})b.window.
tagContainer.Visible=true if not b.window.hidden then b:_setShown(true,ak)end
return b end function ae._setShown(al,am,b)local c,d=if am then 0 else 1,if
typeof(b)=='TweenInfo'then b elseif b then ak else nil if d then ag.tweenService
:Create(al.main,d,{BackgroundTransparency=c}):Play()ag.tweenService:Create(al.
iconLabel,d,{ImageTransparency=c}):Play()ag.tweenService:Create(al.title,d,{
TextTransparency=c}):Play()else al.main.BackgroundTransparency=c al.iconLabel.
ImageTransparency=c al.title.TextTransparency=c end end function ae.SetColor(al,
am)al.color=am local b=ah.contrastColor(am)ag.tweenService:Create(al.main,ak,{
BackgroundColor3=am}):Play()ag.tweenService:Create(al.iconLabel,ak,{ImageColor3=
b}):Play()ag.tweenService:Create(al.title,ak,{TextColor3=b}):Play()end function
ae.SetText(al,am)al.text=am al.title.Text=am or''al.title.Visible=am~=nil and am
~=''end function ae.SetIcon(al,am)al.icon=am ai.assign(al.iconLabel,'Image',am)
al.iconLabel.Visible=am~=nil end function ae.Set(al,am)if am.color or am.Color
then al:SetColor(am.color or am.Color)end if am.text or am.Text or am.title or
am.Title then al:SetText(am.text or am.Text or am.title or am.Title)end if am.
icon~=nil or am.Icon~=nil then al:SetIcon(am.icon or am.Icon)end end function ae
.Remove(al)al.window:DestroySubtree(al.main)local am=table.find(al.window.tags,
al)if am then table.remove(al.window.tags,am)end if#al.window.tags==0 then al.
window.tagContainer.Visible=false end end return ae end)()end,[29]=function()
local aa,ab,ac=a(29)local ad return(function(...)local ae={}ae.__index=ae ae.
__type='Text'local af,ag,ah,ai,aj=ac(ab.Parent.Parent.utility.moveable),ac(ab.
Parent.Parent.utility.locale),16,14,0.45 function ae.new(ak,al)al=if typeof(al)
=='table'then al else{}local am=setmetatable({tab=assert(ak,
'Missing argument #1 (Tab expected)'),window=ak.window,name=tostring(al.name or
al.Name or''),text=tostring(al.text or al.Text or''),icon=al.icon or al.Icon},ae
)am.main=am.window:Create('Frame',{Size=UDim2.new(1,-20,0,0),AutomaticSize=Enum.
AutomaticSize.Y,BorderSizePixel=0,Name=if am.name~=''then am.name else'Text',
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=am.
tab.tabPage},{BackgroundTransparency='ElementTransparency'})am.stroke=am.window:
StyleElementBody(am.main)am.window:Create('UIPadding',{PaddingTop=UDim.new(0,14)
,PaddingBottom=UDim.new(0,14),PaddingLeft=UDim.new(0,20),PaddingRight=UDim.new(0
,20),Parent=am.main})am.window:Create('UIListLayout',{Padding=UDim.new(0,6),
SortOrder=Enum.SortOrder.LayoutOrder,Parent=am.main})am.titleRow=am.window:
Create('Frame',{Name='Title',Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y,BorderSizePixel=0,BackgroundTransparency=1,LayoutOrder=1,Parent=
am.main})am.window:Create('UIListLayout',{FillDirection=Enum.FillDirection.
Horizontal,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,
VerticalAlignment=Enum.VerticalAlignment.Top,Parent=am.titleRow})if am.icon then
am.iconLabel=am.window:Create('ImageLabel',{Image=am.icon,Size=UDim2.fromOffset(
16,16),BorderSizePixel=0,BackgroundTransparency=1,ImageTransparency=1,Parent=am.
titleRow},{ImageColor3='ContentColor'})end am.title=am.window:Create('TextLabel'
,{Text=ag.t(am.name),Size=UDim2.new(1,if am.icon then-22 else 0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,BorderSizePixel=0,BackgroundTransparency=1,
RichText=true,TextSize=ah,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.
Left,LayoutOrder=1,TextTransparency=1,Parent=am.titleRow},{TextColor3=
'TitlingColor',FontFace='Font'})am.body=am.window:Create('TextLabel',{Text=ag.t(
am.text),Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,
BorderSizePixel=0,BackgroundTransparency=1,RichText=true,TextSize=ai,TextWrapped
=true,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=2,TextTransparency=1,
Parent=am.main},{TextColor3='ContentColor',FontFace='Font'})am:_applyPresence()
return am end function ae._applyPresence(ak)ak.titleRow.Visible=ak.name~=''or ak
.icon~=nil ak.body.Visible=ak.text~=''end function ae.Set(ak,al)ak.text=
tostring(al)ak.window:_bindLocale(ak.body,'Text',ak.text)ak:_applyPresence()end
function ae.SetTitle(ak,al)ak.name=tostring(al)ak.window:_bindLocale(ak.title,
'Text',ak.name)ak:_applyPresence()end function ae._setShown(ak,al,am)if al then
ak.window:_revealCommon(ak,am)else ak.window:_hideCommon(ak,am)end ak.window:
_reveal(ak.body,{TextTransparency=if al then aj else 1},am)end af(ae)return ae
end)()end,[30]=function()local aa,ab,ac=a(30)local ad return(function(...)local
ae={}ae.__index=ae ae.__type='Toast'local af=ab.Parent.Parent.utility local ag,
ah,ai,aj,ak,al,am,b,c,d,e,f,g,h,i,j,k,l,m,n,o,p,q,r=ac(af.variables),ac(af.
functions),ac(af.constants),ac(af.image),ac(af.HapticEngine),TweenInfo.new(0.6,
Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.6,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.4,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.3,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.6,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out),24,32,18,18,10,28,12,8,140,320
,6,UDim2.new(0.5,0,0.5,-180),UDim2.new(0.5,0,0.5,180),UDim2.new(0.5,0,0.5,0)
local function s(t)return math.clamp(#t*0.06+3,3,9)end local function t(u)if
type(u)=='number'then return'rbxassetid://'..tostring(u)end return u end
function ae.new(u,v,w)v=if typeof(v)=='table'then v else{}local x=setmetatable({
window=assert(u,'Missing argument #1 (Window expected)'),title=v.title or v.
Title or'',subtitle=v.subtitle or v.Subtitle,icon=v.icon or v.Icon,avatar=v.
avatar or v.Avatar,minWidth=v.minWidth or v.MinWidth,subtitleAbove=v.
subtitleAbove or v.SubtitleAbove or false,position=v.position or'Top',_hovered=
false,_dismissed=false},ae)x.duration=v.duration or v.Duration or s(x.title..(x.
subtitle or''))local y=x.avatar~=nil and x.avatar~=0 local z=y or(x.icon~=nil
and x.icon~=0 and x.icon~='')x._iconImage=if y then aj.avatar(x.avatar,function(
A)if x.iconLabel and not x._dismissed and x.main.Parent then aj.assign(x.
iconLabel,'Image',A)end end)elseif z then t(x.icon)else nil x._iconSize=if y
then f else e x._leftPad=if y then i else g x._rightPad=if y then j else h x.
_minWidth=math.clamp(x.minWidth or 0,m,n)local A=x.subtitle~=nil and x.subtitle
~=''x.main=x.window:Create('Frame',{Name='Toast',BackgroundTransparency=1,Size=
UDim2.new(0,0,0,0),BorderSizePixel=0,ZIndex=ai.zIndex.toast,Parent=w or x.window
.toasts})x.window:Create('UIPadding',{PaddingTop=UDim.new(0,l),Parent=x.main})x.
body=x.window:Create('Frame',{BackgroundColor3=Color3.fromRGB(255,255,255),Size=
UDim2.new(1,0,1,0),Position=if x.position=='Bottom'then q else p,AnchorPoint=
Vector2.new(0.5,0.5),Active=true,BorderSizePixel=0,ZIndex=ai.zIndex.toast,
BackgroundTransparency=1,Parent=x.main})x.window:Create('UIGradient',{Rotation=
270,Offset=Vector2.new(0,-0.1),Parent=x.body},{Color={'WindowColor',ah.
toColorSequence}})x.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=
x.body})x.stroke=x.window:Create('UIStroke',{Transparency=1,Parent=x.body},{
Color='SurfaceStroke'})x.shadow=x.window:CreateGlow(x.body,'ShadowColor',20,1)x.
window:Create('UIPadding',{PaddingLeft=UDim.new(0,x._leftPad),PaddingRight=UDim.
new(0,x._rightPad),Parent=x.body})x.window:Create('UIListLayout',{FillDirection=
Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,k),Parent=x.body})if z then x.iconLabel=x.window:
Create('ImageLabel',{Image=x._iconImage,Size=UDim2.fromOffset(x._iconSize,x.
_iconSize),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,
LayoutOrder=1,ZIndex=ai.zIndex.toastContent,BackgroundTransparency=1,
ImageTransparency=1,Parent=x.body},if y then nil else{ImageColor3='ContentColor'
})x.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=x.iconLabel})end
x.container=x.window:Create('Frame',{AutomaticSize=Enum.AutomaticSize.X,Size=
UDim2.fromOffset(0,A and 32 or 16),BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=2,ZIndex=ai.zIndex.toastContent,Parent=x.body})x.window:Create(
'UIListLayout',{FillDirection=Enum.FillDirection.Vertical,VerticalAlignment=Enum
.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(
0,1),Parent=x.container})x.titleLabel=x.window:Create('TextLabel',{Text=x.title,
AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,16),
BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,
LayoutOrder=if x.subtitleAbove then 2 else 1,ZIndex=ai.zIndex.toastContent,
TextTransparency=1,Parent=x.container},{TextColor3='ContentColor',FontFace=
'TitleFont'})if A then x.subtitleLabel=x.window:Create('TextLabel',{Text=x.
subtitle,AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,14),
BackgroundTransparency=1,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,
LayoutOrder=if x.subtitleAbove then 1 else 2,ZIndex=ai.zIndex.toastContent,
TextTransparency=1,Parent=x.container},{TextColor3='ContentColor',FontFace=
'Font'})end x.window._toastCount=(x.window._toastCount or 0)+1 x.main.
LayoutOrder=-x.window._toastCount local B=x.window._liveToasts if not B then B={
}x.window._liveToasts=B end local C=B[x.main.Parent]if not C then C={}B[x.main.
Parent]=C end x._live=C table.insert(C,x)while#C>o do local D=table.remove(C,1)
if D and D~=x then task.spawn(D._dismiss,D)end end x._connections={x.window:
Connect(x.body.MouseEnter,function()x._hovered=true end),x.window:Connect(x.body
.MouseLeave,function()x._hovered=false end),x.window:Connect(x.body.InputBegan,
function(D)if D.UserInputType==Enum.UserInputType.MouseButton1 or D.
UserInputType==Enum.UserInputType.Touch then x:_dismiss()end end)}task.spawn(
function()x:_show()end)return x end function ae._measure(u)local v,w=ah.
textWidth(u.window.theme.TitleFont,16,u.title),if u.subtitleLabel then ah.
textWidth(u.window.theme.Font,14,u.subtitle)else 0 local x,y=math.max(v,w),if u.
iconLabel then u._leftPad+u._iconSize+k else u._leftPad local z=math.clamp(y+x+u
._rightPad,u._minWidth,n)if y+x+u._rightPad>n then local A=n-y-u._rightPad for B
,C in{u.titleLabel,u.subtitleLabel}do if C then C.AutomaticSize=Enum.
AutomaticSize.None C.TextTruncate=Enum.TextTruncate.AtEnd C.Size=UDim2.
fromOffset(A,C.Size.Y.Offset)end end end local A=if u.subtitleLabel then 31 else
16 local B=math.max(A,if u.iconLabel then u._iconSize else 0)+18 return z,B end
function ae._show(u)if not u.main.Parent then return end ak.notify()local v,w=u:
_measure()if u._dismissed or not u.main.Parent then return end u.main.Size=UDim2
.new(0,v,0,0)ag.tweenService:Create(u.main,am,{Size=UDim2.new(0,v,0,w+l)}):Play(
)ag.tweenService:Create(u.body,al,{Position=r}):Play()ag.tweenService:Create(u.
body,b,{BackgroundTransparency=0}):Play()ag.tweenService:Create(u.stroke,b,{
Transparency=0.9}):Play()ag.tweenService:Create(u.shadow,c,{Transparency=0.6}):
Play()ag.tweenService:Create(u.titleLabel,c,{TextTransparency=0}):Play()task.
wait(0.05)if u._dismissed or not u.main.Parent then return end if u.iconLabel
then ag.tweenService:Create(u.iconLabel,c,{BackgroundTransparency=0.95}):Play()
ag.tweenService:Create(u.iconLabel,c,{ImageTransparency=0}):Play()end task.wait(
0.05)if u._dismissed or not u.main.Parent then return end if u.subtitleLabel
then ag.tweenService:Create(u.subtitleLabel,c,{TextTransparency=0.5}):Play()end
local x=0 while x<u.duration and not u._dismissed and u.main.Parent do local y=
task.wait()if not u._hovered then x+=y end end u:_dismiss()end function ae.
_dismiss(u)if u._dismissed then return end u._dismissed=true local v=u._live
local w=v and table.find(v,u)if v and w then table.remove(v,w)end if not u.main.
Parent then return end ag.tweenService:Create(u.body,b,{BackgroundTransparency=1
}):Play()ag.tweenService:Create(u.stroke,b,{Transparency=1}):Play()ag.
tweenService:Create(u.shadow,c,{Transparency=1}):Play()ag.tweenService:Create(u.
titleLabel,c,{TextTransparency=1}):Play()if u.subtitleLabel then ag.tweenService
:Create(u.subtitleLabel,c,{TextTransparency=1}):Play()end if u.iconLabel then ag
.tweenService:Create(u.iconLabel,c,{ImageTransparency=1,BackgroundTransparency=1
}):Play()end ag.tweenService:Create(u.body,d,{Size=UDim2.new(1,-60,1,0)}):Play()
local x=ag.tweenService:Create(u.main,d,{Size=UDim2.new(0,u.main.Size.X.Offset,0
,0)})x:Play()x.Completed:Wait()if not u.main.Parent then return end for y,z in u
._connections do u.window:Disconnect(z)end u.window:DestroySubtree(u.main)end
return ae end)()end,[31]=function()local aa,ab,ac=a(31)local ad return(function(
...)local ae={}ae.__index=ae ae.__type='Toggle'local af=ab.Parent.Parent.utility
local ag,ah,ai,aj,ak,al=ac(af.variables),ac(af.functions),ac(af.moveable),ac(af.
lockable),ac(af.locale),ac(af.HapticEngine)function ae.new(am,b)b=if typeof(b)==
'table'then b else{}local c=setmetatable({tab=assert(am,
'Missing argument #1 (Tab expected)'),window=am.window,name=b.name or b.Name or
'Switch',icon=b.icon or b.Icon,description=b.description or b.Description,
forgetState=b.forgetState or b.ForgetState or am.forgetState,compact=am.compact
or false,flag=b.flag or b.Flag or(not(b.forgetState or b.ForgetState or am.
forgetState)and ah.deriveFlagFromName(b.name or b.Name or'Switch')or nil),
callback=b.callback or b.Callback or function()end,value=if(b.value or b.Value)
~=nil then(b.value or b.Value)else false},ae)c.window:_registerControl(c)if c.
compact then c:_buildCompact()else c:_buildFull()end if c.description and not c.
compact then c.descriptor=ac(ab.Parent.descriptor).new(c.tab,{description=c.
description})end return c end function ae._buildSwitch(am,b)local c=am.window am
.functionContainer=c:Create('Frame',{BorderSizePixel=0,Size=UDim2.fromOffset(50,
21),BackgroundTransparency=1,Parent=b},{BackgroundColor3='ToggleTrack'})c:
Create('UICorner',{CornerRadius=UDim.new(0,15),Parent=am.functionContainer})am.
containerStroke=c:Create('UIStroke',{Transparency=1,Parent=am.functionContainer}
,{Color='SurfaceStroke'})am.indicator=c:Create('Frame',{BorderSizePixel=0,Size=
UDim2.fromOffset(25,17),Position=am.value and UDim2.new(1,-28,0.5,0)or UDim2.
new(1,-47,0.5,0),AnchorPoint=Vector2.new(0,0.5),BackgroundColor3=am.value and am
.window.theme.AccentColor or am.window.theme.ToggleKnobOff,
BackgroundTransparency=1,Parent=am.functionContainer})c:Create('UICorner',{
CornerRadius=UDim.new(1,0),Parent=am.indicator})am.indicatorStroke=c:Create(
'UIStroke',{Color=am.value and am.window.theme.AccentStroke or Color3.fromRGB(
255,255,255),Transparency=1,Parent=am.indicator})am.indicatorGlow=c:CreateGlow(
am.indicator,'AccentColor',20,1)am.overlay=c:Create('Frame',{BorderSizePixel=0,
Size=UDim2.fromScale(1,1),Position=UDim2.fromScale(0,0),AnchorPoint=Vector2.new(
0,0),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
Parent=am.functionContainer},{Visible='DarkToggleOverlay'})c:Create('UICorner',{
CornerRadius=UDim.new(0,15),Parent=am.overlay})am.overlayGradient=c:Create(
'UIGradient',{Rotation=90,Color=ColorSequence.new{ColorSequenceKeypoint.new(0,
Color3.fromRGB(30,30,30)),ColorSequenceKeypoint.new(1,Color3.fromRGB(30,30,30))}
,Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(1,0.35)},Parent=am.overlay})return am.
functionContainer end function ae._performToggle(am)al.click()am.value=not am.
value am:_animateIndicator()am.window:_siaUsed(am,if am.value then'on'else'off',
am.value)am.window:_runGuarded(am,am.callback,am.value)am.window:_persist(am)end
function ae._buildFull(am)local b=am.window am.main=b:Create('Frame',{Size=UDim2
.new(1,-20,0,41),BorderSizePixel=0,Name=am.name,BackgroundColor3=Color3.fromRGB(
255,255,255),BackgroundTransparency=1,Parent=am.tab.tabPage},{
BackgroundTransparency='ElementTransparency'})am.stroke=b:StyleElementBody(am.
main)am.hoverOverlay=b:CreateHoverOverlay(am.main)am.container=b:Create('Frame',
{BorderSizePixel=0,Parent=am.main,Size=UDim2.new(0,170,0,16),Position=UDim2.new(
0,20,0.5,0),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1})am.
containerLayout=b:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=
Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Left,Parent=am.container})if am.
icon then am.iconLabel=b:Create('ImageLabel',{Image=am.icon,Size=UDim2.
fromOffset(16,16),BorderSizePixel=0,BackgroundTransparency=1,ImageTransparency=1
,Parent=am.container},{ImageColor3='ContentColor'})end am.title=b:Create(
'TextLabel',{Text=ak.t(am.name),Size=UDim2.fromOffset(250,16),BorderSizePixel=0,
BackgroundTransparency=1,TextSize=16,AutomaticSize=Enum.AutomaticSize.X,
TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,LayoutOrder=1,
TextTransparency=1,Parent=am.container},{TextColor3='ContentColor',FontFace=
'Font'})am.interact=b:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.
new(1,0,1,0),BorderSizePixel=0,Position=UDim2.fromScale(1,0.5),AnchorPoint=
Vector2.new(1,0.5),TextTransparency=1,ZIndex=10,Parent=am.main})am:_buildSwitch(
am.main)am.functionContainer.Position=UDim2.new(1,-15,0,20)am.functionContainer.
AnchorPoint=Vector2.new(1,0.5)am.window:_wireElementHover(am)am.window:
ConnectFor(am,am.interact.MouseButton1Click,function()ag.tweenService:Create(am.
stroke,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{
Transparency=1}):Play()ag.tweenService:Create(am.main,TweenInfo.new(0.6,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=UDim2.new(1,-26,0,41)}):
Play()am:_performToggle()task.wait(0.11)ag.tweenService:Create(am.main,TweenInfo
.new(0.25,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=UDim2.
new(1,-20,0,41)}):Play()ag.tweenService:Create(am.stroke,TweenInfo.new(0.25,Enum
.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=am.window.theme.
ElementStrokeTransparency}):Play()end)end function ae._buildCompact(am)local b=
am.window am.main,am.stroke,am.interact=b:_buildCompactRow(am.tab,am.name,10)am.
hoverOverlay=am.interact b:Create('UIPadding',{PaddingLeft=UDim.new(0,15),
PaddingRight=UDim.new(0,15),Parent=am.interact})b:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,HorizontalFlex=Enum.UIFlexAlignment.SpaceBetween,
Padding=UDim.new(0,10),Parent=am.interact})am.container=b:Create('Frame',{
AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,16),
BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=0,Parent=am.interact})b:
Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Shrink,Parent=am.container})b:
Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.
Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=
Enum.HorizontalAlignment.Left,Parent=am.container})if am.icon then am.iconLabel=
b:Create('ImageLabel',{Image=am.icon,Size=UDim2.fromOffset(16,16),
BorderSizePixel=0,BackgroundTransparency=1,LayoutOrder=0,ImageTransparency=1,
Parent=am.container},{ImageColor3='ContentColor'})end am.title=b:Create(
'TextLabel',{Text=ak.t(am.name),Size=UDim2.fromOffset(0,16),AutomaticSize=Enum.
AutomaticSize.X,BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,
TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,
LayoutOrder=1,TextTransparency=1,Parent=am.container},{TextColor3='ContentColor'
,FontFace='Font'})b:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Shrink,Parent=
am.title})am:_buildSwitch(am.interact)am.functionContainer.LayoutOrder=1 am.
window:_wireElementHover(am)am.window:ConnectFor(am,am.interact.
MouseButton1Click,function()ag.tweenService:Create(am.stroke,TweenInfo.new(0.25,
Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=1}):Play()am:
_performToggle()task.wait(0.11)ag.tweenService:Create(am.stroke,TweenInfo.new(
0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=am.window.
theme.ElementStrokeTransparency}):Play()end)end function ae._animateIndicator(am
)local b=TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out
)if am.indicatorGlow then ag.tweenService:Create(am.indicatorGlow,b,{
Transparency=am.value and am.window.theme.AccentGlow or 1}):Play()end if am.
value then ag.tweenService:Create(am.indicator,b,{Position=UDim2.new(1,-28,0.5,0
),BackgroundColor3=am.window.theme.AccentColor,BackgroundTransparency=0}):Play()
ag.tweenService:Create(am.indicatorStroke,b,{Color=am.window.theme.AccentStroke,
Transparency=0}):Play()else ag.tweenService:Create(am.indicator,b,{Position=
UDim2.new(1,-47,0.5,0),BackgroundColor3=am.window.theme.ToggleKnobOff,
BackgroundTransparency=am.window.theme.ToggleKnobOffTransparency}):Play()ag.
tweenService:Create(am.indicatorStroke,b,{Color=Color3.fromRGB(255,255,255),
Transparency=0.7}):Play()end end local am,b=TweenInfo.new(0.6,Enum.EasingStyle.
Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.6,Enum.EasingStyle.
Exponential,Enum.EasingDirection.Out,0,false,0.35)function ae._setShown(c,d,e)
local f=c.window if d then f:_revealCommon(c,e)f:_reveal(c.indicator,{
BackgroundColor3=c.value and f.theme.AccentColor or f.theme.ToggleKnobOff,
BackgroundTransparency=c.value and 0 or f.theme.ToggleKnobOffTransparency},e,am)
f:_reveal(c.indicatorStroke,{Color=c.value and f.theme.AccentStroke or Color3.
fromRGB(255,255,255),Transparency=c.value and 0 or 0.7},e,am)f:_reveal(c.
indicatorGlow,{Transparency=c.value and f.theme.AccentGlow or 1},e,b)f:_reveal(c
.overlay,{BackgroundTransparency=0},e,am)f:_reveal(c.containerStroke,{
Transparency=0.85},e,am)f:_reveal(c.functionContainer,{BackgroundTransparency=f.
theme.ToggleTrackTransparency},e,am)else f:_hideCommon(c,e)f:_reveal(c.indicator
,{BackgroundTransparency=1},e,am)f:_reveal(c.indicatorStroke,{Transparency=1},e,
am)f:_reveal(c.indicatorGlow,{Transparency=1},e,b)f:_reveal(c.overlay,{
BackgroundTransparency=1},e,am)f:_reveal(c.containerStroke,{Transparency=1},e,am
)f:_reveal(c.functionContainer,{BackgroundTransparency=1},e,am)end end function
ae._refreshTheme(c)local d,e,f=c.window.theme,TweenInfo.new(0.5,Enum.EasingStyle
.Quint,Enum.EasingDirection.Out),ag.tweenService f:Create(c.functionContainer,e,
{BackgroundTransparency=d.ToggleTrackTransparency}):Play()f:Create(c.indicator,e
,{BackgroundColor3=c.value and d.AccentColor or d.ToggleKnobOff,
BackgroundTransparency=c.value and 0 or d.ToggleKnobOffTransparency}):Play()f:
Create(c.indicatorStroke,e,{Color=c.value and d.AccentStroke or Color3.fromRGB(
255,255,255)}):Play()if c.indicatorGlow then f:Create(c.indicatorGlow,e,{
Transparency=c.value and d.AccentGlow or 1}):Play()end end function ae._minWidth
(c)local d=90 if c.icon then d+=21 end d+=ah.textWidth(c.window.theme.Font,16,ak
.resolve(c.name))return d end ai(ae)aj(ae)function ae.Set(c,d,e)local f=c.value
~=d c.value=d if f then c:_animateIndicator()end if not e then c.window:
_runGuarded(c,c.callback,c.value)c.window:_persist(c)end end return ae end)()end
,[32]=function()local aa,ab,ac=a(32)local ad return(function(...)local ae=ab.
Parent.Parent.utility local af,ag,ah,ai,aj,ak,al,am,b,c,d,e,f,g,h=ac(ae.image),
ac(ae.functions),ac(ae.persistence),ac(ae.constants),ac(ae.locale),ac(ae.log),
ac(ae.HapticEngine),ac(ae.windowSizing),ac(ae.layouts),ac(ab.Parent.chrome),ac(
ab.Parent.search),ac(ab.Parent.sidebar),ac(ae.variables),ab.Parent.Parent.themes
,{}h.__index=h local i,j,k,l,m=TweenInfo.new(0.4,Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out),UDim2.fromOffset(185,50),UDim2.fromOffset(50,50),UDim2
.new(0.5,0,0,20),UDim2.new(0.5,0,0,12)local n,o,p,q,r,s,t,u,v=UDim2.new(0.5,0,0,
l.Y.Offset+j.Y.Offset+12),TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),320,41,0.55,0.55,0.04,8,2 local function w(x,y)local z=f.
workspace.CurrentCamera return am.fit(z and z.ViewportSize,x,y)end local x,y={
'TopLeftRadius','TopRightRadius','BottomLeftRadius','BottomRightRadius'},(
function()return(pcall(function()local x=Instance.new'UICorner'x.TopLeftRadius=
UDim.new(0,1)x:Destroy()end))end)()local function z(A)return if A then b.sidebar
else b.top end local A={WindowColor=true,WindowGradientColor=true,
SidebarGradient=true,ElementGradient=true,ElementStrokeGradient=true,
TabBackground=true,TabStroke=true,SliderProgress=true}local function B(C,D)if A[
C]and typeof(D)=='Color3'then return ColorSequence.new(D)end return D end
local function C(D)return if typeof(D)=='ColorSequence'then D.Keypoints[1].Value
else D end local function D(E,F)local G=E._toastsTop if not G then return end
local H=if E._collapsedShown then n else m if not F or G.Position==H then G.
Position=H return end f.tweenService:Create(G,o,{Position=H}):Play()end
local function E(F,G)local H=0.299*F.R+0.587*F.G+0.114*F.B local I=if H>0.5 then
Color3.new(0,0,0)else Color3.new(1,1,1)return F:Lerp(I,G)end local function F(G,
H)if H.ElementGradient then local I=C(G.ElementGradient)if H.ElementStroke==nil
then G.ElementStroke=E(I,0.28)end if H.ElementStrokeGradient==nil then G.
ElementStrokeGradient=ColorSequence.new(E(I,0.4))end if H.ElementStrokeHover==
nil then G.ElementStrokeHover=E(I,0.52)end end if H.TabBackground and H.
TabStroke==nil then G.TabStroke=ColorSequence.new(E(C(G.TabBackground),0.4))end
end local function G(H)if typeof(H)=='table'then return H elseif typeof(H)==
'string'then local I=g:FindFirstChild(string.lower(H))if I then return ac(I)end
ak.warn("Rayfield: unknown theme '"..H.."', using default")elseif H~=nil then ak
.warn
[[Rayfield: invalid theme (expected a built-in name or a theme table), using default]]
end return ac(g.default)end local function H(I)local J=ac(g.default)local K,L=
table.clone(J),G(I)for M,N in L do K[M]=B(M,N)end if typeof(I)=='table'and L~=J
and L.WindowColor~=nil and L.WindowGradientColor==nil then K.WindowGradientColor
=K.WindowColor K.WindowGradientTransparency=NumberSequence.new(0)end if typeof(I
)=='table'then F(K,L)end local M=if typeof(I)=='table'then I else nil if not(M
and(M.Font or M.font))then K.Font=f.brandFont(Enum.FontWeight.Medium)end if not(
M and(M.TitleFont or M.titleFont))then K.TitleFont=f.brandFont(Enum.FontWeight.
SemiBold)end return K end function h.new(I)I=if typeof(I)=='table'then I else{}
if I.translations or I.Translations then aj.register(I.translations or I.
Translations)end if I.translator or I.Translator then aj.translator=I.translator
or I.Translator end aj.setActive(I.locale or I.Locale or aj.detect())local J=I.
fallbackFont or I.FallbackFont if J then f.setFallbackFont(J)end local K,L=z(I.
sidebarLayout or I.SidebarLayout or I.sidebarlayout),I.size or I.Size if typeof(
L)=='UDim2'then L=Vector2.new(L.X.Offset,L.Y.Offset)else local M,N=tonumber(I.
width or I.Width),tonumber(I.height or I.Height)if M or N then local O=am.
profile(K.mode).defaultSize L=Vector2.new(M or O.X,N or O.Y)else L=nil end end
local M=setmetatable({name=I.name or I.Name or'Rayfield Window',subheading=I.
subtitle or I.Subtitle,layout=K,_preferredSize=L,size=w(K.mode,L),instances={},
connections={},icon=I.icon or I.Icon,showName=I.showName or I.ShowName or
'Rayfield',showIcon=I.showIcon or I.ShowIcon or ai.icons.rayfield,showIconOnly=I
.showIconOnly or I.ShowIconOnly or false,sidebarActions=I.sidebarActions or I.
SidebarActions or false,profileText=I.profile or I.Profile,themeProperties={},
localeProperties={},tabs={},tabSections={},tags={},selectedTab=nil,theme=H(I.
theme or I.Theme),controls={},configuration=(function()local M=I.configuration
or I.Configuration if not M then return{}end return{autoSave=M.autoSave or M.
AutoSave,autoLoad=M.autoLoad or M.AutoLoad,fileName=M.fileName or M.FileName,
customFolder=M.customFolder or M.CustomFolder}end)(),_settingsThemes=I.
settingsThemes or I.SettingsThemes or{},_settingsInitialTheme=I.
settingsInitialTheme or I.theme or I.Theme or'Default'},h)M.Flags=setmetatable({
},{__index=function(N,O)local P=M.controls[O]return P and P.value end,__newindex
=function(N,O,P)local Q=M.controls[O]if not Q then ak.warn("Rayfield: no flag '"
..tostring(O).."' to set")return end Q:Set(P)end,__iter=function()local N return
function()local O N,O=next(M.controls,N)if N then return N,O.value end return
nil end end})M.settings={toggleKeybind=Enum.KeyCode.K,mouseOverride=true,
keepOnScreen=true,welcomeToast=true,haptics=true,showProfile=false,
usageAnalytics=true}M.screenGui=M:Create('ScreenGui',{Name=f.httpService:
GenerateGUID(false),IgnoreGuiInset=true,ResetOnSpawn=false,Enabled=true,
DisplayOrder=ai.displayOrder.window,ZIndexBehavior=Enum.ZIndexBehavior.Global,
Parent=f.guiContainer})M.main=M:Create('Frame',{Name=M.name,ZIndex=1,AnchorPoint
=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,0),Size=UDim2.fromOffset((M.
size.X.Offset-50),0),BackgroundTransparency=1,Visible=false,Parent=M.screenGui},
{BackgroundColor3={'WindowColor',C}})M.drag=ac(ab.Parent.drag).new(M)M.
windowCorner=M:Create('UICorner',{Parent=M.main},{CornerRadius='CornerRoundness'
})M.windowGradientOverlay=M:Create('Frame',{Name='WindowGradientOverlay',
Position=UDim2.fromScale(0,0),Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.
fromRGB(255,255,255),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=1,Parent=
M.main})M.windowGradientOverlayCorner=M:Create('UICorner',{Parent=M.
windowGradientOverlay},{CornerRadius='CornerRoundness'})M.windowStroke=M:Create(
'UIStroke',{Transparency=1,Parent=M.main},{Color='SurfaceStroke'})M.
windowGradient=M:Create('UIGradient',{Rotation=135,Offset=Vector2.new(0,0),
Parent=M.windowGradientOverlay},{Color={'AccentColor',function(N)return ag.
toColorSequence(M.theme.WindowGradientColor or N)end},Transparency={
'WindowColor',function()return M.theme.WindowGradientTransparency or
NumberSequence.new(0)end}})M.bottomFade=M:Create('Frame',{BackgroundColor3=
Color3.fromRGB(255,255,255),BorderSizePixel=0,AnchorPoint=Vector2.new(1,1),
Position=UDim2.fromScale(1,1),Size=M.layout.fadeSize,ZIndex=ai.zIndex.bottomFade
,BackgroundTransparency=1,Parent=M.main})M.bottomFadeCorner=M:_roundCorners(M.
bottomFade,M.layout.fadeCorners)M.bottomFadeGradient=M:Create('UIGradient',{
Rotation=270,Offset=Vector2.new(0,0.2),Transparency=M.layout.fadeTransparency,
Parent=M.bottomFade},{Color={'WindowColor',function(N)return ColorSequence.new(
ag.toColorSequence(N).Keypoints[1].Value)end}})M.topbar=M:Create('Frame',{
BackgroundTransparency=1,Size=UDim2.new(1,0,0,M.layout.topbarHeight),Active=true
,Parent=M.main})M.topContainer=M:Create('Frame',{Size=UDim2.new(0,300,0,24),
Position=UDim2.new(0,25,0.5,0),AutomaticSize=Enum.AutomaticSize.Y,AnchorPoint=
Vector2.new(0,0.5),BackgroundTransparency=1,Parent=M.topbar})M.
topContainerLayout=M:Create('UIListLayout',{Padding=UDim.new(0,8),FillDirection=
Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.
LayoutOrder,Parent=M.topContainer})M.titleContainer=M:Create('Frame',{Size=UDim2
.fromOffset(50,24),Position=UDim2.new(0,25,0.5,0),AutomaticSize=Enum.
AutomaticSize.XY,AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,
LayoutOrder=1,Parent=M.topContainer})M.titleContainerLayout=M:Create(
'UIListLayout',{Padding=UDim.new(0,3),FillDirection=Enum.FillDirection.Vertical,
VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.
LayoutOrder,Parent=M.titleContainer})if M.name then M.title=M:Create('TextLabel'
,{Text=aj.t(M.name),FontFace=f.brandFont(Enum.FontWeight.Medium),Size=UDim2.
fromOffset(50,20),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,
TextSize=20,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,
TextTransparency=1,Parent=M.titleContainer},{FontFace='Font',TextColor3=
'TitlingColor'})end if M.icon then M.topbarIcon=M:Create('ImageLabel',{Image=M.
icon,BackgroundTransparency=1,Size=UDim2.fromOffset(32,32),ImageTransparency=1,
Parent=M.topContainer},{ImageColor3='TitlingColor'})end if M.subheading then M.
subtitle=M:Create('TextLabel',{Text=aj.t(M.subheading),Size=UDim2.fromOffset(50,
12),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,TextSize=12,
TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,TextTransparency=1,
Parent=M.titleContainer},{TextColor3='TitlingColor',FontFace='Font'})end M.
tagContainer=M:Create('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.
new(0,25,0.5,0),Size=UDim2.fromOffset(50,24),AutomaticSize=Enum.AutomaticSize.XY
,BackgroundTransparency=1,LayoutOrder=2,Visible=false,Parent=M.topContainer})M.
tagContainerLayout=M:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=
Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
SortOrder=Enum.SortOrder.LayoutOrder,Parent=M.tagContainer})M.windowShadow=M:
CreateGlow(M.main,'ShadowColor',20,1)M.elements=M:Create('Frame',{Size=UDim2.
new(1,0,1,-M.layout.chromeHeight),Position=UDim2.fromScale(1,1),AnchorPoint=
Vector2.new(1,1),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,
BackgroundTransparency=1,ClipsDescendants=true,Parent=M.main})M.elementsLayout=M
:Create('UIPageLayout',{Padding=UDim.new(0,0),FillDirection=M.layout.
pageDirection,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.
LayoutOrder,ScrollWheelInputEnabled=false,GamepadInputEnabled=false,
TouchInputEnabled=false,EasingStyle=Enum.EasingStyle.Exponential,TweenTime=0.4,
Parent=M.elements})if M.layout.mode=='sidebar'then e.build(M,M.layout)e.
applyWidth(M,b.railWidthFor(M.layout,M.size.X.Offset))else M.tabList=M:Create(
'ScrollingFrame',{Name='Tabs',Active=true,Size=UDim2.new(1,0,0,M.layout.
tabStripHeight),Position=UDim2.new(0.5,0,0,M.layout.tabStripTop),AnchorPoint=
Vector2.new(0.5,0),BackgroundTransparency=1,AutomaticCanvasSize=Enum.
AutomaticSize.X,CanvasSize=UDim2.new(0,0,0,0),ScrollBarThickness=0,
ScrollBarImageTransparency=1,ScrollingDirection=Enum.ScrollingDirection.X,Parent
=M.main})M.tabListLayout=M:Create('UIListLayout',{Padding=UDim.new(0,11),
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,
SortOrder=Enum.SortOrder.LayoutOrder,Parent=M.tabList})M:Create('UIPadding',{
PaddingLeft=UDim.new(0,22),PaddingRight=UDim.new(0,10),Parent=M.tabList})end M.
actionContainer=M:Create('Frame',{AnchorPoint=Vector2.new(1,0.5),AutomaticSize=
Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,24),Position=UDim2.new(1,-20,0.5,0)
,BackgroundTransparency=1,Parent=M.topbar})M.actionsListLayout=M:Create(
'UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.
Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=
Enum.HorizontalAlignment.Right,SortOrder=Enum.SortOrder.LayoutOrder,Parent=M.
actionContainer})M.rfSettings=M:CreateTab{name='Settings',customOrder=1000,
neglectSelector=true,forgetState=true}ac(ab.Parent.action).new(M,{name='Close',
icon=ai.icons.close,order=1,callback=function()M:ToggleHide()end})M.
minimiseAction=ac(ab.Parent.action).new(M,{name='Minimise',icon=ai.icons.
minimise,order=2,callback=function()M:ToggleMinimise()end})M.settingsAction=ac(
ab.Parent.action).new(M,{name='Settings',icon=ai.icons.settings,order=3,
linkedTab=M.rfSettings,callback=function()M.rfSettings:Select()end})d.build(M)M:
_applyRailWidth()if M.layout.mode=='sidebar'and not M.sidebarActions then M.
minimiseAction.action.Visible=false M.searchAction.action.Visible=false end M.
unloaded=false M.minimised=false M.hidden=true M.animating=false M._revealing=
false M.hasShownOnce=false M._collapsedShown=false M:LoadSettings()if M.layout.
mode=='sidebar'then local N=I.showProfile if N==nil then N=I.ShowProfile end if
type(N)=='boolean'then M.settings.showProfile=N end if M.hideHintKey then M.
hideHintKey.Text=M.settings.toggleKeybind.Name end e.reflowProfile(M)e.
setSubtitle(M,M.profileText)end al.setContainer(M.screenGui)al.setEnabled(M.
settings.haptics)M:_siaStart(I)c.buildCollapsedFace(M)M:_bindKeybind()M:
_bindMouseOverride()M:_bindTopbarDrag()M:_watchViewport()M:_buildSettingsUI()M:
_syncLiveAnimation()return M end function h._syncLiveAnimation(I)if not I.theme.
LiveAnimation then I._liveAnimating=false return end if I._liveAnimating then
return end I._liveAnimating=true I._liveGeneration=(I._liveGeneration or 0)+1
local J=I._liveGeneration task.spawn(function()local K,L=true,TweenInfo.new(10,
Enum.EasingStyle.Quint,Enum.EasingDirection.Out)while I._liveGeneration==J and I
._liveAnimating and not I.unloaded do local M=f.tweenService:Create(I.
windowGradient,L,{Offset=Vector2.new(if K then 0.4 else-0.2,0),Rotation=(if K
then 220 else 280)})I._liveTween=M M:Play()M.Completed:Wait()K=not K end if I.
_liveGeneration==J then I._liveAnimating=false I._liveTween=nil end end)end
function h.ChangeTheme(I,J)local K=if typeof(J)=='table'then J else H(J)if
typeof(J)~='table'then for L in I.theme do if K[L]==nil then I.theme[L]=nil end
end end for L,M in K do I.theme[L]=B(L,M)end if typeof(J)=='table'then F(I.theme
,K)end for L,M in I.themeProperties do for N,O in M do local P=if typeof(O)==
'table'then O[2](I.theme[O[1] ])else I.theme[O]if typeof(P)=='Color3'or typeof(P
)=='number'then f.tweenService:Create(L,TweenInfo.new(0.5,Enum.EasingStyle.Quint
,Enum.EasingDirection.Out),{[N]=P}):Play()else L[N]=P end end end if I.hidden
then I._themeRefreshPending=true else I:_refreshElementThemes()end I:
_syncLiveAnimation()end function h._refreshElementThemes(I)for J,K in I.tabs do
for L,M in K.elements do if M._refreshTheme then M:_refreshTheme()end end end
end function h.CreateTab(I,J)assert(not I.unloaded,
'Cannot create a tab on an unloaded window.')local K=ac(ab.Parent.tab).new(I,J)
table.insert(I.tabs,K)if I._sia then I._sia:tabName(#I.tabs,K.name)end if not K.
neglectSelector then local L=true for M,N in I.tabs do if N~=K and not N.
neglectSelector then L=false break end end if L then K:Select(true)end if not I.
hidden and not I.minimised then K.topbarItem.Visible=true K:_applyVisual(if I.
selectedTab==K then'selected'else'unselected',TweenInfo.new(0.4,Enum.EasingStyle
.Quint,Enum.EasingDirection.Out))end end if I.layout.mode=='sidebar'and I.
tabSearchInput and I.tabSearchInput.Text~=''then e.filterTabs(I,I.tabSearchInput
.Text)end return K end function h.CreateSection(I,J)assert(not I.unloaded,
'Cannot create a section on an unloaded window.')local K=ac(ab.Parent.tabSection
).new(I,J)table.insert(I.tabSections,K)if not K.inert and not I.hidden and not I
.minimised then K:_setVisible(true)K:_setShown(true,TweenInfo.new(0.4,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out))end return K end function h.
_setTabSectionsShown(I,J,K)for L,M in I.tabSections do M:_setShown(J,K)end end
function h._setTabSectionsVisible(I,J)for K,L in I.tabSections do L:_setVisible(
J)end end function h.CreateTag(I,J)assert(not I.unloaded,
'Cannot create a tag on an unloaded window.')local K=ac(ab.Parent.tag).new(I,J)
table.insert(I.tags,K)return K end function h._siaStart(I,J)if not I.settings.
usageAnalytics or f.runService:IsStudio()then return end local K=false pcall(
function()K=getgenv().RAYFIELD_ANALYTICS==false end)if K then return end local L
,M=pcall(function()return ac(ab.Parent.Parent.utility.sia).new{token=ai.siaToken
,lib='gen2',libVersion=ai.version,subtitle=J and(J.subtitle or J.Subtitle),theme
=if typeof(J and J.theme)=='string'then J.theme elseif J and J.theme~=nil then
'custom'else'default',script={name=J and J.name,id=J and J.scriptId,token=J and
J.scriptToken}}end)if L then I._sia=M M:window'open'end end local I={[true]=1,[
false]=0}function h._siaTab(J,K)while K and K.__type=='Group'do K=K.tab end if K
==J.rfSettings then return 0 end return table.find(J.tabs,K)or 0 end function h.
_siaElement(J,K,L)if not J._sia then return end K._sia=J._sia:element(L,K.name,J
:_siaTab(K.tab))K._siaKind=L if K.description then J._sia:describe(K._sia,K.
description)end J:_siaState(K)end function h._siaUsed(J,K,L,M)if not J._sia or
not K._sia then return end if type(M)=='boolean'then M=I[M]end J._sia:used(K.
_sia,L,M)end function h._registerControl(J,K)if not K.flag or K.flag==''or K.
forgetState then return end local L=K.flag if J.controls[L]then local M=2 while
J.controls[L..M]do M+=1 end L=L..M ak.warn("Rayfield: duplicate config flag '"..
K.flag.."', saving this one as '"..L..
"'. Set a unique flag to keep it stable across sessions.")end K.flag=L J.
controls[L]=K return L end function h._restoreLate(J,K)if not J._loadedConfig or
not K.flag or K.forgetState then return end local L=J._loading J._loading=true
ah.applyTo(K,J._loadedConfig[K.flag])J._loading=L end function h._siaState(J,K)
if not J._sia or not K._sia then return end local L,M=(K._siaKind)if L=='toggle'
then M=if K.value then 1 else 0 elseif L=='slider'and K.range then local N=K.
range[2]-K.range[1]M=if N>0 then(K.value-K.range[1])/N else 0 end if M then J.
_sia:state(K._sia,M)end end function h._persist(J,K)J:_siaState(K)if K.flag and
not K.forgetState and J.configuration.autoSave and not J._loading then task.
spawn(J.Save,J)end end function h._unregisterControl(J,K)if K.flag and J.
controls[K.flag]==K then J.controls[K.flag]=nil end end function h._keybindUsing
(J,K,L)if typeof(K)~='EnumItem'or K==Enum.KeyCode.Unknown then return nil end
local function M(N)for O,P in N do if P.__type=='Group'then local Q=M(P.elements
)if Q then return Q end elseif P~=L and P.__type=='Keybind'and P.value==K then
return P end end return nil end for N,O in J.tabs do local P=M(O.elements)if P
then return P end end return nil end function h.Notify(J,K)if J.unloaded then
return end if not J.notifications then J.notifications=J:Create('Frame',{Name=
'Notifications',Size=UDim2.new(0,300,0,800),Position=UDim2.new(1,-20,1,-20),
AnchorPoint=Vector2.new(1,1),BackgroundTransparency=1,Parent=J.screenGui})J:
Create('UIListLayout',{FillDirection=Enum.FillDirection.Vertical,
VerticalAlignment=Enum.VerticalAlignment.Bottom,HorizontalAlignment=Enum.
HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.
new(0,0),Parent=J.notifications})end return ac(ab.Parent.notification).new(J,K)
end function h.Toast(J,K)if J.unloaded then return end K=if typeof(K)=='table'
then K else{}local L=K.position or K.Position or'Top'local M=typeof(L)~='string'
or L:lower()~='bottom'K.position=if M then'Top'else'Bottom'local N=if M then
'_toastsTop'else'_toastsBottom'local O=J[N]if not O then O=J:Create('Frame',{
Name='Toasts',Size=UDim2.new(0,p,1,-24),Position=if M then m else UDim2.new(0.5,
0,1,-12),AnchorPoint=if M then Vector2.new(0.5,0)else Vector2.new(0.5,1),
BackgroundTransparency=1,ZIndex=ai.zIndex.toast,Parent=J.screenGui})J:Create(
'UIListLayout',{FillDirection=Enum.FillDirection.Vertical,VerticalAlignment=if M
then Enum.VerticalAlignment.Top else Enum.VerticalAlignment.Bottom,
HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,0),Parent=O})J[N]=O if M then D(J,false)end end
return ac(ab.Parent.toast).new(J,K,O)end function h.Popup(J,K)if J.unloaded then
return end return ac(ab.Parent.popup).new(J,K)end function h.Hide(J)if J.
animating or J.hidden then return end if J._sia then J._sia:window'minimise'end
if J._searching then d.close(J,{showTabs=false,jumpTo=J.selectedTab and J.
selectedTab.tabPage})end if J._recordingKeybind then J._recordingKeybind:
_stopRecording()end J.animating=true J._revealing=true J.hidden=true J:
_syncSettingsBlur()J.collapsedInteract.Visible=false if J.minimised then J.
minimised=false J:_syncSettingsBlur()af.assign(J.minimiseAction.iconLabel,
'Image',ai.icons.minimise)end J._restorePosition=J.main.Position local K,L=J:
_collapsedRect()local M,N,O,P=TweenInfo.new(0.18,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),TweenInfo.new(0.35,Enum.EasingStyle.Exponential,Enum.
EasingDirection.InOut),TweenInfo.new(0.35,Enum.EasingStyle.Exponential,Enum.
EasingDirection.InOut),TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out)f.tweenService:Create(J.drag.dragCosmetic,M,{Size=UDim2.
fromOffset(0,4),BackgroundTransparency=1}):Play()task.delay(0.18,function()if
not J.hidden then return end J.drag.drag.Visible=false end)J:_fadeSurfaces(false
,M)if J.title then f.tweenService:Create(J.title,M,{TextTransparency=1}):Play()
end if J.subtitle then f.tweenService:Create(J.subtitle,M,{TextTransparency=1}):
Play()end if J.topbarIcon then f.tweenService:Create(J.topbarIcon,M,{
ImageTransparency=1}):Play()end for Q,R in ipairs(J.actionContainer:GetChildren(
))do if R:IsA'Frame'then f.tweenService:Create(R.ImageLabel,M,{ImageTransparency
=1}):Play()end end for Q,R in J.tags do R:_setShown(false,M)end for Q,R in
pairs(J.tabs)do if not R.neglectSelector and R.topbarItem then R:_applyVisual(
'hidden',M)end end J:_setTabSectionsShown(false,M)J:_fadeSelectedElementsOut()
local Q=f.tweenService:Create(J.main,N,{Size=L,Position=K})Q.Completed:Connect(
function()if J.unloaded or not J.hidden then return end J._collapsedShown=true
D(J,true)J.collapsedInteract.Visible=true J.animating=false J._revealing=false
end)Q:Play()f.tweenService:Create(J.windowCorner,O,{CornerRadius=UDim.new(1,0)})
:Play()task.delay(0.18,function()if not J.hidden then return end J.topbar.
Visible=false J:_setContentVisible(false)c.setCollapsedShown(J,true,P)end)end
function h.ToggleHide(J)if J.animating then return end if J.hidden then J:Show()
else J:Hide()end end function h.ToggleMinimise(J)if J.animating or J.hidden then
return end if J._sia then J._sia:window(if J.minimised then'restore'else
'minimise')end if J._searching then d.close(J,{showTabs=true})end J.animating=
true local K,L=TweenInfo.new(0.5,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out),TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out)if J.minimised then J.minimised=false af.assign(J.
minimiseAction.iconLabel,'Image',ai.icons.minimise)f.tweenService:Create(J.main,
K,{Size=J.size}):Play()J:_fadeSurfaces(true,L)f.tweenService:Create(J.drag.drag,
K,{Position=UDim2.new(J.main.Position.X.Scale,J.main.Position.X.Offset,J.main.
Position.Y.Scale,J.main.Position.Y.Offset+J.size.Y.Offset/2+15)}):Play()task.
delay(0.2,function()if J.minimised or J.hidden then return end J:
_setContentVisible(true)for M,N in pairs(J.tabs)do if not N.neglectSelector and
N.topbarItem then N.topbarItem.Visible=true N:_applyVisual(if J.selectedTab==N
then'selected'else'unselected',L)end end J:_setTabSectionsVisible(true)J:
_setTabSectionsShown(true,L)J:_revealElements(0.035,0.4)end)task.delay(0.5,
function()J.animating=false end)else J.minimised=true J:_syncSettingsBlur()af.
assign(J.minimiseAction.iconLabel,'Image',ai.icons.maximise)J:
_fadeSelectedElementsOut()for M,N in pairs(J.tabs)do if not N.neglectSelector
and N.topbarItem then N:_applyVisual('hidden',L)end end J:_setTabSectionsShown(
false,L)task.delay(0.3,function()if not J.minimised then return end J:
_setContentVisible(false)for M,N in pairs(J.tabs)do if not N.neglectSelector and
N.topbarItem then N.topbarItem.Visible=false end end J:_setTabSectionsVisible(
false)end)J:_fadeSurfaces(false,L)f.tweenService:Create(J.main,K,{Size=UDim2.
fromOffset(J.size.X.Offset,J.layout.topbarHeight)}):Play()f.tweenService:Create(
J.drag.drag,K,{Position=UDim2.new(J.main.Position.X.Scale,J.main.Position.X.
Offset,J.main.Position.Y.Scale,J.main.Position.Y.Offset+J.layout.topbarHeight/2+
15)}):Play()task.delay(0.5,function()J.animating=false end)end end function h.
_syncDragBar(J)local K=J.drag and J.drag.drag if not K then return end local L,M
=J.main.Position,J.size.Y.Offset/2+15 K.Position=UDim2.new(L.X.Scale,L.X.Offset,
L.Y.Scale,L.Y.Offset+M)end function h._clampedPosition(J,K)if not J.settings or
not J.settings.keepOnScreen then return K end if K.X.Scale~=0 or K.Y.Scale~=0
then return K end local L,M,N,O=J.screenGui.AbsoluteSize,J.size.X.Offset/2,J.
size.Y.Offset/2,8 local P,Q=math.clamp(K.X.Offset,M+O,math.max(M+O,L.X-M-O)),
math.clamp(K.Y.Offset,N+O,math.max(N+O,L.Y-N-O))if P==K.X.Offset and Q==K.Y.
Offset then return K end return UDim2.fromOffset(P,Q)end function h.
_clampToScreen(J)J.main.Position=J:_clampedPosition(J.main.Position)end function
h._applyWindowSize(J)if J.unloaded then return end local K=w(J.layout.mode,J.
_preferredSize)local L=K~=J.size J.size=K J:_applyRailWidth()if J.hidden or J.
minimised or J.animating or J._revealing then J._pendingResize=J._pendingResize
or L return end if not L and not J._pendingResize then return end J.
_pendingResize=false J.main.Size=K J:_clampToScreen()J:_syncDragBar()end
function h.SetSize(J,K,L)local M if typeof(K)=='UDim2'then M=Vector2.new(K.X.
Offset,K.Y.Offset)else local N,O=tonumber(K),tonumber(L)assert(N and O,
'SetSize expects UDim2 or width and height')M=Vector2.new(N,O)end assert(M.X>0
and M.Y>0,'SetSize dimensions must be positive')J._preferredSize=M J.size=w(J.
layout.mode,M)J:_applyRailWidth()if J.hidden or J.minimised or J.animating or J.
_revealing then J._pendingResize=true return J end J.main.Size=J.size J:
_clampToScreen()J:_syncDragBar()return J end function h._applyRailWidth(J)if J.
layout.mode~='sidebar'then return end e.applyWidth(J,b.railWidthFor(J.layout,J.
size.X.Offset))end function h._watchViewport(J)local K,L=false local function M(
)if K then return end K=true task.defer(function()K=false J:_applyWindowSize()
end)end local function N()if L then J:Disconnect(L)L=nil end local O=f.workspace
.CurrentCamera if O then L=J:Connect(O:GetPropertyChangedSignal'ViewportSize',M)
end M()end J:Connect(f.workspace:GetPropertyChangedSignal'CurrentCamera',N)N()
local O=0 J:Connect(f.runService.Heartbeat,function(P)O+=P if O<v then return
end O=0 J:_applyWindowSize()end)end function h._bindKeybind(J)J:Connect(f.
userInputService.InputBegan,function(K,L)if L or J._recordingKeybind then return
end if K.KeyCode==J.settings.toggleKeybind or K.UserInputType==J.settings.
toggleKeybind then J:ToggleHide()end end)end function h._bindMouseOverride(J)
local K=f.userInputService local function L()return J.settings.mouseOverride and
not f.secureMode and not J.hidden and not J.minimised end local function M()if
not L()then return end if K:IsMouseButtonPressed(Enum.UserInputType.MouseButton2
)then return end if K.MouseBehavior~=Enum.MouseBehavior.Default then K.
MouseBehavior=Enum.MouseBehavior.Default end if not K.MouseIconEnabled then K.
MouseIconEnabled=true end end J:Connect(K:GetPropertyChangedSignal
'MouseBehavior',M)J:Connect(K:GetPropertyChangedSignal'MouseIconEnabled',M)J:
Connect(K.InputEnded,function(N)if N.UserInputType==Enum.UserInputType.
MouseButton2 then M()end end)J._freeMouse=M end function h._bindTopbarDrag(J)
local K,L,M,N=f.userInputService,false,Vector2.zero,Vector2.zero if J.screenGui
and J.screenGui.IgnoreGuiInset then N=f.guiService:GetGuiInset()end
local function O()local P=K:GetMouseLocation()+M+N local Q,R=P.X,P.Y if J.
settings and J.settings.keepOnScreen then local S,T,U=J.main.AbsoluteSize,J.
screenGui.AbsoluteSize,8 local V,W=S.X/2,S.Y/2 Q=math.clamp(Q,V+U,math.max(V+U,T
.X-V-U))R=math.clamp(R,W+U,math.max(W+U,T.Y-W-U))end return UDim2.fromOffset(Q,R
)end local function P(Q,R)for S,T in{J.tabList,J.actionContainer}do local U,V=T.
AbsolutePosition,T.AbsoluteSize if Q>=U.X and Q<=U.X+V.X and R>=U.Y and R<=U.Y+V
.Y then return true end end return false end J:Connect(J.topbar.InputBegan,
function(Q,R)if R then return end local S=Q.UserInputType.Name if S~=
'MouseButton1'and S~='Touch'then return end if P(Q.Position.X,Q.Position.Y)then
return end if not J:_interactive()then return end L=true if J.screenGui and J.
screenGui.IgnoreGuiInset then N=f.guiService:GetGuiInset()end M=J.main.
AbsolutePosition+J.main.AbsoluteSize*J.main.AnchorPoint-K:GetMouseLocation()end)
J:Connect(K.InputEnded,function(Q)local R=Q.UserInputType.Name if R==
'MouseButton1'or R=='Touch'then L=false end end)J:Connect(K.WindowFocusReleased,
function()L=false end)J:Connect(f.runService.RenderStepped,function()if not L
then return end if not J:_interactive()then L=false return end J.main.Position=
O()if J.drag and J.drag.drag then local Q=J.main.Position J.drag.drag.Position=
UDim2.new(Q.X.Scale,Q.X.Offset,Q.Y.Scale,Q.Y.Offset+(J.main.Size.Y.Offset/2+15))
end end)end function h._syncSettingsBlur(J)local K=J.settings and J.settings.
appearance local L=K and tonumber(K.blur)or 0 local M=L>0 and not J.hidden and
not J.minimised and not J.unloaded if not M then if J._settingsBlur then J.
_settingsBlur:Destroy()J._settingsBlur=nil end return end if not J._settingsBlur
then local N,O=pcall(function()local N=Instance.new'BlurEffect'N.Name=
'RayfieldWindowBlur'N.Size=math.clamp(L,0,56)N.Parent=game:GetService'Lighting'
return N end)if N then J._settingsBlur=O end else J._settingsBlur.Size=math.
clamp(L,0,56)end end function h._setSettingsRadius(J,K,L)local M=UDim.new(0,math
.clamp(L,0,48))J.theme[K]=M for N,O in J.themeProperties do if O.CornerRadius==K
then N.CornerRadius=M end end end function h._buildSettingsUI(J)local K=ac(ab.
Parent.Parent.apollo)ac(ab.Parent.settingsUI).build(J,K._decorateHost)end
function h.SetProfile(J,K)J.profileText=K e.setSubtitle(J,K)end function h.
SaveSettings(J)return ah.saveSettings(J)end function h.LoadSettings(J)return ah.
loadSettings(J)end function h._roundCorners(J,K,L)if not L or not y then return
J:Create('UICorner',{Parent=K},{CornerRadius='CornerRoundness'})end local M,N={
Parent=K},{}for O,P in x do M[P]=UDim.new(0,0)end for O,P in L do M[P]=nil N[P]=
'CornerRoundness'end return J:Create('UICorner',M,N)end function h.
_setElementLocked(J,K,L,M)L=L==true local N=K.locked==true if N==L and not(L and
M)then return end K.locked=L if not K.lockScrim then J:_buildLockScrim(K)end
local O=TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)if L
then K.lockScrim.Visible=true end f.tweenService:Create(K.lockScrim,O,{
BackgroundTransparency=if L then r else 1}):Play()if not L then task.delay(O.
Time,function()if not K.locked and K.lockScrim then K.lockScrim.Visible=false
end end)end local P=K.descriptor if not P then return end if L then K.
_descriptionBefore=K._descriptionBefore or P.titleLabel.Text P.titleLabel.Text=
aj.resolve(M or'This element is locked.')elseif K._descriptionBefore then P.
titleLabel.Text=K._descriptionBefore K._descriptionBefore=nil end f.tweenService
:Create(P.titleLabel,O,{TextTransparency=if L then s else 0.7}):Play()end
function h._buildLockScrim(J,K)K.lockScrim=J:Create('TextButton',{Name=
'ElementLock',Active=true,AutoButtonColor=false,Size=UDim2.fromScale(1,1),
BorderSizePixel=0,Text='',TextTransparency=1,ZIndex=ai.zIndex.elementLock,
Visible=false,BackgroundTransparency=1,Parent=K.main},{BackgroundColor3={
'WindowColor',C}})J:Create('UICorner',{Parent=K.lockScrim},{CornerRadius=
'ElementCornerRadius'})end function h._setContentVisible(J,K)J.elements.Visible=
K J.tabList.Visible=K if J.sidebar then J.sidebar.Visible=K end end function h.
_fadeSurfaces(J,K,L)local M={[J.windowShadow]={Transparency=if K then 0.6 else 1
},[J.windowStroke]={Transparency=if K then(J.theme.WindowStrokeTransparency or
0.95)else 1},[J.bottomFade]={BackgroundTransparency=if K then 0 else 1}}if J.
elementsStroke then M[J.elements]={BackgroundTransparency=if K then J.layout.
cardTransparency else 1}M[J.elementsStroke]={Transparency=if K then 0 else 1}end
if J.sidebarPanel and J.sidebarPanelStroke then M[J.sidebarPanel]={
BackgroundTransparency=if K then 0 else 1}M[J.sidebarPanelStroke]={Transparency=
if K then 0 else 1}end for N,O in M do if L then f.tweenService:Create(N,L,O):
Play()else for P,Q in O do N[P]=Q end end end e.setProfileShown(J,K,L)end
function h._fadeSelectedElementsOut(J)if J.selectedTab then for K,L in ipairs(J.
selectedTab.elements)do L:_setShown(false,true)end end end function h.
_revealElements(J,K,L)for M,N in pairs(J.tabs)do if N~=J.selectedTab then for O,
P in ipairs(N.elements)do P:_setShown(true,false)end end end local M=J.
selectedTab if not M then return end local N=M.tabPage local O=N.
AbsolutePosition.Y local P,Q,R=O+N.AbsoluteWindowSize.Y,math.floor(L/K),0 for S,
T in ipairs(M.elements)do local U=T.main.AbsolutePosition.Y local V=(U+T.main.
AbsoluteSize.Y)>O and U<P if V then T:_setShown(true,true)R+=1 if R<=Q then task
.wait(K)end else T:_setShown(true,false)end end end function h.Show(J)if J.
animating or not J.hidden then return end J.animating=true J._revealing=true if
J._sia then J._sia:window(if J._siaShown then'restore'else'open')end J._siaShown
=true if J.configuration.autoLoad and not J._autoLoaded then J._autoLoaded=true
local K,L=pcall(J.Load,J)if not K then ak.warn(
'Rayfield: Failed to load configuration - '..tostring(L))end end J.hidden=false
J.minimised=false J:_syncSettingsBlur()if J._themeRefreshPending then J.
_themeRefreshPending=false J:_refreshElementThemes()end J.collapsedInteract.
Visible=false if J._freeMouse then J._freeMouse()end if J.hasShownOnce then J:
_quickRestore()else J.hasShownOnce=true J:_firstShow()end end function h.
_quickRestore(J)local K=J:_clampedPosition(J._restorePosition or UDim2.new(0.5,0
,0.5,0))J._restorePosition=K local L,M,N=TweenInfo.new(0.35,Enum.EasingStyle.
Exponential,Enum.EasingDirection.InOut),TweenInfo.new(0.35,Enum.EasingStyle.
Exponential,Enum.EasingDirection.InOut),TweenInfo.new(0.28,Enum.EasingStyle.
Exponential,Enum.EasingDirection.Out)c.setCollapsedShown(J,false,TweenInfo.new(
0.15,Enum.EasingStyle.Quint,Enum.EasingDirection.Out))local O=f.tweenService:
Create(J.main,L,{Size=J.size,Position=K})O.Completed:Connect(function()if J.
hidden or J.unloaded then return end J._collapsedShown=false D(J,true)end)O:
Play()f.tweenService:Create(J.windowCorner,M,{CornerRadius=J.theme.
CornerRoundness}):Play()task.delay(0.22,function()J.topbar.Visible=true J:
_setContentVisible(true)J:_fadeSurfaces(true,N)if J.topbarIcon then f.
tweenService:Create(J.topbarIcon,N,{ImageTransparency=0}):Play()end if J.title
then f.tweenService:Create(J.title,N,{TextTransparency=0}):Play()end if J.
subtitle then f.tweenService:Create(J.subtitle,N,{TextTransparency=0.7}):Play()
end for P,Q in ipairs(J.actionContainer:GetChildren())do if Q:IsA'Frame'then f.
tweenService:Create(Q.ImageLabel,N,{ImageTransparency=0.6}):Play()end end if J.
settingsAction and J.selectedTab==J.rfSettings then f.tweenService:Create(J.
settingsAction.iconLabel,N,{ImageTransparency=0.2}):Play()end for P,Q in J.tags
do Q:_setShown(true,N)end for P,Q in pairs(J.tabs)do if not Q.neglectSelector
and Q.topbarItem then Q.topbarItem.Visible=true Q:_applyVisual(if J.selectedTab
==Q then'selected'else'unselected',N)end end J:_setTabSectionsVisible(true)J:
_setTabSectionsShown(true,N)if J.layout.mode=='sidebar'and J.tabSearchInput then
e.filterTabs(J,J.tabSearchInput.Text)end J:_revealElements(0.035,0.4)end)task.
delay(0.22,function()J.drag.drag.Position=UDim2.new(K.X.Scale,K.X.Offset,K.Y.
Scale,K.Y.Offset+J.size.Y.Offset/2+15)J.drag.dragCosmetic.Size=UDim2.fromOffset(
0,4)J.drag.dragCosmetic.BackgroundTransparency=1 J.drag.drag.Visible=true f.
tweenService:Create(J.drag.dragCosmetic,L,{Size=UDim2.fromOffset(100,4),
BackgroundTransparency=0.7}):Play()end)task.delay(0.6,function()J.animating=
false J._revealing=false end)end function h._firstShow(J)J:_setContentVisible(
true)J.drag.drag.Visible=false J.main.Visible=true f.tweenService:Create(J.main,
TweenInfo.new(1,Enum.EasingStyle.Exponential,Enum.EasingDirection.InOut),{
BackgroundTransparency=0,Size=J.size}):Play()f.tweenService:Create(J.
windowGradientOverlay,TweenInfo.new(1,Enum.EasingStyle.Exponential,Enum.
EasingDirection.InOut),{BackgroundTransparency=0}):Play()task.wait(0.85)J:
_fadeSurfaces(true,TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out))task.wait(0.3)if J.icon then f.tweenService:Create(J.
topbarIcon,TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.
Out),{ImageTransparency=0}):Play()end if J.title then f.tweenService:Create(J.
title,TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{
TextTransparency=0}):Play()end task.wait(0.1)if J.subtitle then f.tweenService:
Create(J.subtitle,TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out),{TextTransparency=0.7}):Play()end for K,L in ipairs(J.
actionContainer:GetChildren())do if L:IsA'Frame'then task.wait(0.02)f.
tweenService:Create(L.ImageLabel,TweenInfo.new(0.4,Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out),{ImageTransparency=0.6}):Play()end end for K,L in J.
tags do L:_setShown(true,TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out))end task.wait(0.2)task.spawn(function()local K=TweenInfo.
new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)J:
_setTabSectionsVisible(true)J:_setTabSectionsShown(true,K)local L=0 for M,N in
pairs(J.tabs)do if not N.neglectSelector then N.topbarItem.Visible=true N:
_applyVisual(if J.selectedTab==N then'selected'else'unselected',K)N:
_spinGradients()L+=1 if L<=u then task.wait(t)end end end if J.layout.mode==
'sidebar'and J.tabSearchInput then e.filterTabs(J,J.tabSearchInput.Text)end end)
J:_revealElements(0.03,2)task.wait(1)J:_syncDragBar()J.drag.drag.Visible=true f.
tweenService:Create(J.drag.dragCosmetic,TweenInfo.new(0.6,Enum.EasingStyle.
Exponential,Enum.EasingDirection.Out),{BackgroundTransparency=0.7}):Play()f.
tweenService:Create(J.drag.dragCosmetic,TweenInfo.new(1,Enum.EasingStyle.
Exponential,Enum.EasingDirection.Out),{Size=UDim2.fromOffset(100,4)}):Play()J.
animating=false J._revealing=false local K=f.localPlayer if K and J.settings.
welcomeToast and c.isNewUser()then J:Toast{title=K.DisplayName,subtitle=aj.
resolve'Signed in as',subtitleAbove=true,avatar=K.UserId,minWidth=220}end end
function h.GetPath(J)return ah.getPath(J)end function h.Save(J,K)if K~=nil and(
type(K)~='string'or K=='')then return false end return ah.save(J,K)end function
h.Load(J,K)if K~=nil and(type(K)~='string'or K=='')then return false end return
ah.load(J,K)end function h._applyNamedConfig(J,K)if not J:Load(K)then return
false end local L,M=ah.getPath(J)J._loadedConfigPath=M J:Save()return true end
function h.ListConfigs(J)return ah.list(J)end function h.DeleteConfig(J,K)return
ah.delete(J,K)end function h.Get(J,K)local L=J.controls[K]return L and L.value
end function h.Set(J,K,L)local M=J.controls[K]if not M then return false end M:
Set(L)return true end function h._jumpTo(J,K)if K then J.elementsLayout:JumpTo(K
)end end function h.Navigate(J,K)if K==nil then return end local L for M,N in J.
tabs do if N==K or N.name==K or N.tabPage==K then L=N break end end if not L
then return end L:Select()end function h.Create(J,K,L,M)assert(typeof(K)==
'string','Invalid argument #1 (string expected)')local N=Instance.new(K)if M and
J.theme then for O,P in M do N[O]=(if typeof(P)=='table'then P[2](J.theme[P[1] ]
)else J.theme[P])end J.themeProperties[N]=M end if L then for O,P in L do if aj.
isToken(P)then J:_bindLocale(N,O,aj.sourceOf(P))else af.assign(N,O,P)end end end
table.insert(J.instances,N)return N end function h._bindLocale(J,K,L,M)K[L]=aj.
resolve(M)local N=J.localeProperties[K]if not N then N={}J.localeProperties[K]=N
end N[L]=M end function h.SetLocale(J,K)aj.setActive(K)for L,M in J.
localeProperties do for N,O in M do L[N]=aj.resolve(O)end end end function h.
SetTranslator(J,K)aj.translator=K end function h.RegisterTranslations(J,K)aj.
register(K)J:SetLocale(aj.current)end function h.CreateGlow(J,K,L,M,N)local O={
BlurRadius=UDim.new(0,M),Transparency=N,ZIndex=-1,Parent=K}if typeof(L)==
'string'then return J:Create('UIShadow',O,{Color={L,function(P)return if typeof(
P)=='ColorSequence'then P.Keypoints[1].Value else P end}})end O.Color=L return J
:Create('UIShadow',O)end function h._flashResult(J,K,L)local M=K.box if not M
then return end local N,O,P,Q,R,S=K.glow,K.boxStroke,L and ai.accent.on or J.
theme.ErrorColor,L and ai.accent.onStroke or J.theme.ErrorStrokeColor,TweenInfo.
new(0.1,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),TweenInfo.new(0.45,Enum
.EasingStyle.Quint,Enum.EasingDirection.Out)f.tweenService:Create(M,R,{
BackgroundColor3=P}):Play()if O then f.tweenService:Create(O,R,{Color=Q,
Transparency=0.4}):Play()end if N then f.tweenService:Create(N,R,{Color=Q,
Transparency=0.6}):Play()end K._flashToken=(K._flashToken or 0)+1 local T=K.
_flashToken task.delay(0.22,function()if K._flashToken~=T then return end f.
tweenService:Create(M,S,{BackgroundColor3=J.theme.FieldBackground}):Play()if O
then f.tweenService:Create(O,S,{Color=J.theme.SurfaceStroke,Transparency=0.85}):
Play()end if N then f.tweenService:Create(N,S,{Color=J.theme.FieldGlow,
Transparency=K._glowIdle or 1}):Play()end end)end function h.CreateHoverOverlay(
J,K)local L=J:Create('Frame',{BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,Size=UDim2.fromScale(1,1),BorderSizePixel=0,ZIndex=1,
Parent=K})J:Create('UICorner',{Parent=L},{CornerRadius='ElementCornerRadius'})
return L end function h._wireElementHover(J,K)local L,M=TweenInfo.new(0.25,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out),J.theme J:ConnectFor(K,K.main.
MouseEnter,function()if not J:_interactive()then return end f.tweenService:
Create(K.stroke,L,{Transparency=M.ElementStrokeHoverTransparency,Color=M.
ElementStrokeHover}):Play()f.tweenService:Create(K.title,L,{TextColor3=M.
ElementTextHoverColor}):Play()if K.hoverOverlay then f.tweenService:Create(K.
hoverOverlay,L,{BackgroundTransparency=0.97}):Play()end end)J:ConnectFor(K,K.
main.MouseLeave,function()f.tweenService:Create(K.stroke,L,{Transparency=M.
ElementStrokeTransparency,Color=M.ElementStroke}):Play()f.tweenService:Create(K.
title,L,{TextColor3=M.ContentColor}):Play()if K.hoverOverlay then f.tweenService
:Create(K.hoverOverlay,L,{BackgroundTransparency=1}):Play()end end)end function
h._runGuarded(J,K,L,...)if K.locked then J:_siaUsed(K,'dead')return end local M=
table.pack(...)task.spawn(function()local N,O=pcall(function()return L(table.
unpack(M,1,M.n))end)if not N and J._sia then J._sia:error(K._sia)end if N or K.
_errored then return end K._errored=true local P,Q=K.flashTarget or K.main,
TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)f.
tweenService:Create(P,Q,{BackgroundColor3=J.theme.ErrorColor}):Play()f.
tweenService:Create(K.stroke,Q,{Color=J.theme.ErrorStrokeColor}):Play()if K.
title then K.title.Text=aj.resolve'Error, log recorded in console.'end ak.warn(`Rayfield encountered an error, with the callback for a {
K.__type} component named '{K.name}':`)ak.print(O)task.wait(1)if K.title then K.
title.Text=aj.resolve(K.name)end f.tweenService:Create(P,TweenInfo.new(0.4,Enum.
EasingStyle.Quint,Enum.EasingDirection.In),{BackgroundColor3=Color3.fromRGB(255,
255,255)}):Play()f.tweenService:Create(K.stroke,TweenInfo.new(0.6,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out),{Color=J.theme.ElementStroke}):Play(
)K._errored=false end)end function h.StyleElementBody(J,K)J:Create('UIGradient',
{Rotation=270,Parent=K},{Color='ElementGradient'})J:Create('UICorner',{Parent=K}
,{CornerRadius='ElementCornerRadius'})return J:Create('UIStroke',{Transparency=1
,Parent=K},{Color='ElementStroke',Transparency='ElementStrokeTransparency'})end
function h._buildCompactRow(J,K,L,M)local N=J:Create('Frame',{Name=L,Size=UDim2.
fromOffset(0,q),AutomaticSize=Enum.AutomaticSize.X,ClipsDescendants=true,
BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,
BackgroundTransparency=1,Parent=K.tabPage},{BackgroundTransparency=
'ElementTransparency'})local O=J:StyleElementBody(N)J:Create('UIFlexItem',{
FlexMode=Enum.UIFlexMode.Fill,Parent=N})J:Create('UIListLayout',{FillDirection=
Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalFlex=Enum.UIFlexAlignment.Fill,Parent=N})local P=J:Create('TextButton'
,{Text='',BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,q),BorderSizePixel=0,
TextTransparency=1,ZIndex=M or 1,Parent=N})J:Create('UICorner',{Parent=P},{
CornerRadius='ElementCornerRadius'})return N,O,P end function h.
StyleElementPanel(J,K)J:Create('UIGradient',{Rotation=270,Parent=K},{Color=
'ElementGradient'})J:Create('UICorner',{Parent=K},{CornerRadius=
'ElementCornerRadius'})local L=J:Create('UIStroke',{Color=Color3.fromRGB(255,255
,255),Transparency=1,Parent=K})J:Create('UIGradient',{Rotation=270,Parent=L},{
Color='ElementStrokeGradient'})return L end function h._reveal(J,K,L,M,N)if not
K then return end if M then f.tweenService:Create(K,N or i,L):Play()else for O,P
in L do K[O]=P end end end function h._revealCommon(J,K,L)J:_reveal(K.stroke,{
Transparency=J.theme.ElementStrokeTransparency},L)J:_reveal(K.title,{
TextTransparency=0},L)J:_reveal(K.main,{BackgroundTransparency=J.theme.
ElementTransparency or 0},L)if K.iconLabel then J:_reveal(K.iconLabel,{
ImageTransparency=0},L)end if K.descriptor then local M=if K.locked then s else
0.7 J:_reveal(K.descriptor.titleLabel,{TextTransparency=M},L)end end function h.
_hideCommon(J,K,L)J:_reveal(K.stroke,{Transparency=1},L)J:_reveal(K.title,{
TextTransparency=1},L)J:_reveal(K.main,{BackgroundTransparency=1},L)if K.
iconLabel then J:_reveal(K.iconLabel,{ImageTransparency=1},L)end if K.descriptor
then J:_reveal(K.descriptor.titleLabel,{TextTransparency=1},L)end end function h
._collapsedRect(J)local K=if J.showIconOnly then k else j if J.
_collapsedPosition then return J._collapsedPosition,K end local L=UDim2.new(l.X.
Scale,l.X.Offset,l.Y.Scale,l.Y.Offset+K.Y.Offset/2)return L,K end function h.
_interactive(J)return not J.animating and not J.hidden end function h._settled(J
)return not J.hidden and not J._revealing end function h.Connect(J,K,L)local M=K
:Connect(L)table.insert(J.connections,M)return M end function h.ConnectFor(J,K,L
,M)local N=J:Connect(L,M)K.connections=K.connections or{}table.insert(K.
connections,N)return N end function h.Disconnect(J,K)if not K then return end
local L=table.find(J.connections,K)if L then table.remove(J.connections,L)end K:
Disconnect()end function h.DestroySubtree(J,K)if not K then return end local L={
[K]=true}for M,N in K:GetDescendants()do L[N]=true end for M=#J.instances,1,-1
do local N=J.instances[M]if L[N]then table.remove(J.instances,M)J.
themeProperties[N]=nil J.localeProperties[N]=nil end end K:Destroy()end function
h.DisconnectMany(J,K,L)if not L or#L==0 then return end local M={}for N,O in L
do M[O]=true O:Disconnect()end local function N(O)if not O then return end local
P=0 for Q=1,#O do local R=O[Q]if not M[R]then P+=1 O[P]=R end end for Q=#O,P+1,-
1 do O[Q]=nil end end N(J.connections)if K and K~=J then N(K.connections)end end
function h.DestroySubtrees(J,K)if not K or#K==0 then return end local L={}for M,
N in K do L[N]=true for O,P in N:GetDescendants()do L[P]=true end end local M=0
for N=1,#J.instances do local O=J.instances[N]if L[O]then J.themeProperties[O]=
nil J.localeProperties[O]=nil else M+=1 J.instances[M]=O end end for N=#J.
instances,M+1,-1 do J.instances[N]=nil end for N,O in K do O:Destroy()end end
function h.Unload(J)J.unloaded=true if J._settingsBlur then J._settingsBlur:
Destroy()J._settingsBlur=nil end if J._sia then J._sia:window'close'end al.
teardown()al.releaseContainer(J.screenGui)if J._liveTween then J._liveTween:
Cancel()J._liveTween=nil end for K=#J.connections,1,-1 do J.connections[K]:
Disconnect()end for K=#J.instances,1,-1 do J.instances[K]:Destroy()end table.
clear(J.connections)table.clear(J.instances)table.clear(J.themeProperties)table.
clear(J.localeProperties)table.clear(J.controls)table.clear(J.tabs)end return h
end)()end,[34]=function()local aa,ab,ac=a(34)local ad return(function(...)return
{WindowColor=ColorSequence.new(Color3.fromRGB(0,0,0)),ShadowColor=Color3.
fromRGB(12,6,22),ElementStroke=Color3.fromRGB(54,42,74),ElementGradient=
ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(32,24,48)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(36,28,54))},ElementStrokeGradient=
ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(72,58,104)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(88,72,124))},ElementStrokeHover=
Color3.fromRGB(84,68,118),TabBackground=ColorSequence.new(Color3.fromRGB(54,42,
80),Color3.fromRGB(34,26,52)),TabStroke=ColorSequence.new(Color3.fromRGB(88,70,
128),Color3.fromRGB(54,42,80)),SliderBackground=Color3.fromRGB(46,36,68),
SliderBackgroundHover=Color3.fromRGB(60,48,90),SliderProgress=ColorSequence.new(
Color3.fromRGB(170,112,248),Color3.fromRGB(138,80,224)),AccentColor=Color3.
fromRGB(168,110,246),AccentStroke=Color3.fromRGB(200,154,255),ToggleKnobOff=
Color3.fromRGB(224,214,236),StatBackground=Color3.fromRGB(24,18,38),
DropdownHighlight=Color3.fromRGB(168,110,246),NeutralButton=Color3.fromRGB(46,36
,68),NeutralButtonHover=Color3.fromRGB(60,48,90),NeutralButtonStroke=Color3.
fromRGB(140,116,190)}end)()end,[35]=function()local aa,ab,ac=a(35)local ad
return(function(...)return{WindowColor=ColorSequence.new(Color3.fromRGB(0,0,0)),
ShadowColor=Color3.fromRGB(6,8,20),ElementStroke=Color3.fromRGB(44,52,82),
ElementGradient=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(26,
32,58)),ColorSequenceKeypoint.new(1,Color3.fromRGB(30,38,66))},
ElementStrokeGradient=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.
fromRGB(56,66,104)),ColorSequenceKeypoint.new(1,Color3.fromRGB(70,82,124))},
ElementStrokeHover=Color3.fromRGB(64,76,116),TabBackground=ColorSequence.new(
Color3.fromRGB(48,58,92),Color3.fromRGB(30,38,64)),TabStroke=ColorSequence.new(
Color3.fromRGB(78,92,140),Color3.fromRGB(48,58,92)),SliderBackground=Color3.
fromRGB(40,48,78),SliderBackgroundHover=Color3.fromRGB(54,64,100),SliderProgress
=ColorSequence.new(Color3.fromRGB(64,132,248),Color3.fromRGB(42,104,224)),
AccentColor=Color3.fromRGB(48,120,240),AccentStroke=Color3.fromRGB(96,164,255),
ToggleKnobOff=Color3.fromRGB(196,206,232),StatBackground=Color3.fromRGB(20,26,48
),DropdownHighlight=Color3.fromRGB(48,120,240),NeutralButton=Color3.fromRGB(40,
48,78),NeutralButtonHover=Color3.fromRGB(54,64,100),NeutralButtonStroke=Color3.
fromRGB(120,138,195)}end)()end,[36]=function()local aa,ab,ac=a(36)local ad
return(function(...)local ae=ac(ab.Parent.Parent.utility.variables)return{
CornerRoundness=UDim.new(0,26),GroupboxCornerRadius=UDim.new(0,8),WindowColor=
ColorSequence.new(Color3.fromRGB(0,0,0)),WindowGradientTransparency=
NumberSequence.new{NumberSequenceKeypoint.new(0,0.8),NumberSequenceKeypoint.new(
0.08,0.88),NumberSequenceKeypoint.new(0.2,0.97),NumberSequenceKeypoint.new(0.34,
1),NumberSequenceKeypoint.new(1,1)},ShadowColor=Color3.fromRGB(5,7,9),
WindowStrokeTransparency=0.84,SidebarBackground=Color3.fromRGB(25,27,30),
SidebarGradient=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(31,
33,36)),ColorSequenceKeypoint.new(1,Color3.fromRGB(22,24,27))},SidebarStroke=
Color3.fromRGB(78,82,88),ElementStroke=Color3.fromRGB(37,40,44),ElementGradient=
ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(19,21,24)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(23,25,28))},ElementStrokeGradient=
ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(42,45,49)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(53,57,61))},TabColor=Color3.fromRGB(
255,255,255),TabBackground=ColorSequence.new(Color3.fromRGB(52,56,60),Color3.
fromRGB(37,40,44)),TabStroke=ColorSequence.new(Color3.fromRGB(91,96,102),Color3.
fromRGB(57,61,66)),SliderBackground=Color3.fromRGB(43,46,50),
SliderBackgroundHover=Color3.fromRGB(58,62,67),SliderProgress=ColorSequence.new(
Color3.fromRGB(245,247,249),Color3.fromRGB(194,199,204)),SliderStroke=Color3.
fromRGB(255,255,255),ActionColor=Color3.fromRGB(255,255,255),TitleFont=ae.
brandFont(Enum.FontWeight.SemiBold),Font=ae.brandFont(Enum.FontWeight.Medium),
ContentColor=Color3.fromRGB(255,255,255),LiveAnimation=false,DarkToggleOverlay=
true,ElementTransparency=0,ElementStrokeTransparency=0,
ElementStrokeHoverTransparency=0,ElementStrokeHover=Color3.fromRGB(68,73,78),
ElementCornerRadius=UDim.new(0,12),ElementTextHoverColor=Color3.fromRGB(255,255,
255),TitlingColor=Color3.fromRGB(255,255,255),DropdownHighlight=Color3.fromRGB(
255,255,255),AccentColor=Color3.fromRGB(238,241,244),AccentStroke=Color3.
fromRGB(255,255,255),AccentGlow=0.82,StatBackground=Color3.fromRGB(20,22,25),
SliderHandle=Color3.fromRGB(255,255,255),PillCornerRadius=UDim.new(1,0),
ToggleTrack=Color3.fromRGB(0,0,0),ToggleTrackTransparency=0.72,ToggleKnobOff=
Color3.fromRGB(255,255,255),ToggleKnobOffTransparency=0.8,FieldBackground=Color3
.fromRGB(255,255,255),FieldTransparency=0.9,FieldGlow=Color3.fromRGB(255,255,255
),PlaceholderColor=Color3.fromRGB(151,156,163),SurfaceStroke=Color3.fromRGB(112,
117,123),NeutralButton=Color3.fromRGB(35,38,42),NeutralButtonHover=Color3.
fromRGB(51,55,59),NeutralButtonStroke=Color3.fromRGB(126,131,137),ErrorColor=
Color3.fromRGB(185,50,50),ErrorStrokeColor=Color3.fromRGB(240,75,75)}end)()end,[
37]=function()local aa,ab,ac=a(37)local ad return(function(...)return{
WindowColor=ColorSequence.new(Color3.fromRGB(0,0,0)),ShadowColor=Color3.fromRGB(
16,12,8),ElementStroke=Color3.fromRGB(54,46,40),ElementGradient=ColorSequence.
new{ColorSequenceKeypoint.new(0,Color3.fromRGB(32,27,23)),ColorSequenceKeypoint.
new(1,Color3.fromRGB(38,32,27))},ElementStrokeGradient=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.fromRGB(72,62,52)),ColorSequenceKeypoint.new(
1,Color3.fromRGB(88,76,64))},ElementStrokeHover=Color3.fromRGB(84,72,60),
TabBackground=ColorSequence.new(Color3.fromRGB(56,47,40),Color3.fromRGB(36,30,26
)),TabStroke=ColorSequence.new(Color3.fromRGB(92,78,66),Color3.fromRGB(56,47,40)
),SliderBackground=Color3.fromRGB(48,40,34),SliderBackgroundHover=Color3.
fromRGB(62,52,44),SliderProgress=ColorSequence.new(Color3.fromRGB(244,152,44),
Color3.fromRGB(220,110,24)),AccentColor=Color3.fromRGB(240,142,40),AccentStroke=
Color3.fromRGB(255,182,92),ToggleKnobOff=Color3.fromRGB(232,224,214),
StatBackground=Color3.fromRGB(26,21,18),DropdownHighlight=Color3.fromRGB(240,142
,40),NeutralButton=Color3.fromRGB(48,40,34),NeutralButtonHover=Color3.fromRGB(64
,54,46),NeutralButtonStroke=Color3.fromRGB(150,128,104)}end)()end,[38]=function(
)local aa,ab,ac=a(38)local ad return(function(...)local ae=ac(ab.Parent.Parent.
utility.variables)return{WindowColor=ColorSequence.new(Color3.fromRGB(0,0,0)),
ShadowColor=Color3.fromRGB(5,7,9),LiveAnimation=false,ElementTransparency=0,
ElementStroke=Color3.fromRGB(37,43,47),ElementGradient=ColorSequence.new(Color3.
fromRGB(19,23,26),Color3.fromRGB(23,28,31)),ElementStrokeGradient=ColorSequence.
new(Color3.fromRGB(42,49,53),Color3.fromRGB(53,61,65)),ElementStrokeTransparency
=0,ElementStrokeHoverTransparency=0,ElementStrokeHover=Color3.fromRGB(0,176,208)
,DarkToggleOverlay=false,TabColor=Color3.fromRGB(238,242,244),TabBackground=
ColorSequence.new(Color3.fromRGB(0,176,208),Color3.fromRGB(0,150,184)),TabStroke
=ColorSequence.new(Color3.fromRGB(80,206,230),Color3.fromRGB(0,160,196)),
SliderBackground=Color3.fromRGB(43,50,54),SliderBackgroundHover=Color3.fromRGB(
58,67,72),SliderProgress=ColorSequence.new(Color3.fromRGB(0,182,214),Color3.
fromRGB(0,146,182)),SliderStroke=Color3.fromRGB(82,92,97),AccentColor=Color3.
fromRGB(0,176,208),AccentStroke=Color3.fromRGB(96,210,232),AccentGlow=0.85,
StatBackground=Color3.fromRGB(20,25,28),SliderHandle=Color3.fromRGB(238,242,244)
,ToggleTrack=Color3.fromRGB(0,0,0),ToggleTrackTransparency=0.72,
ToggleKnobOffTransparency=0.05,FieldBackground=Color3.fromRGB(255,255,255),
FieldTransparency=0.9,FieldGlow=Color3.fromRGB(0,176,208),PlaceholderColor=
Color3.fromRGB(138,144,150),SurfaceStroke=Color3.fromRGB(74,84,89),NeutralButton
=Color3.fromRGB(35,42,46),NeutralButtonHover=Color3.fromRGB(50,59,64),
NeutralButtonStroke=Color3.fromRGB(94,108,114),ActionColor=Color3.fromRGB(190,
201,205),TitlingColor=Color3.fromRGB(245,248,249),TitleFont=ae.brandFont(Enum.
FontWeight.SemiBold),Font=ae.brandFont(Enum.FontWeight.Medium),ContentColor=
Color3.fromRGB(232,238,240),ElementTextHoverColor=Color3.fromRGB(255,255,255),
DropdownHighlight=Color3.fromRGB(0,176,208),ErrorColor=Color3.fromRGB(200,60,55)
,ErrorStrokeColor=Color3.fromRGB(240,80,70)}end)()end,[39]=function()local aa,ab
,ac=a(39)local ad return(function(...)return{WindowColor=ColorSequence.new(
Color3.fromRGB(0,0,0)),ShadowColor=Color3.fromRGB(18,10,14),ElementStroke=Color3
.fromRGB(58,44,50),ElementGradient=ColorSequence.new{ColorSequenceKeypoint.new(0
,Color3.fromRGB(34,25,29)),ColorSequenceKeypoint.new(1,Color3.fromRGB(40,30,34))
},ElementStrokeGradient=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.
fromRGB(76,58,66)),ColorSequenceKeypoint.new(1,Color3.fromRGB(92,70,80))},
ElementStrokeHover=Color3.fromRGB(88,66,74),TabBackground=ColorSequence.new(
Color3.fromRGB(62,46,53),Color3.fromRGB(38,29,33)),TabStroke=ColorSequence.new(
Color3.fromRGB(102,78,88),Color3.fromRGB(62,46,53)),SliderBackground=Color3.
fromRGB(50,38,44),SliderBackgroundHover=Color3.fromRGB(64,50,56),SliderProgress=
ColorSequence.new(Color3.fromRGB(244,88,140),Color3.fromRGB(220,60,116)),
AccentColor=Color3.fromRGB(240,82,138),AccentStroke=Color3.fromRGB(255,134,178),
ToggleKnobOff=Color3.fromRGB(236,220,226),StatBackground=Color3.fromRGB(28,20,24
),DropdownHighlight=Color3.fromRGB(240,82,138),NeutralButton=Color3.fromRGB(50,
38,44),NeutralButtonHover=Color3.fromRGB(64,50,56),NeutralButtonStroke=Color3.
fromRGB(170,122,140)}end)()end,[40]=function()local aa,ab,ac=a(40)local ad
return(function(...)return{}end)()end,[42]=function()local aa,ab,ac=a(42)local
ad return(function(...)local ae,af=ac(ab.Parent.variables),{}af.enabled=false
local ag,ah,ai={},pcall(function()Instance.new'HapticEffect':Destroy()return{
click=Enum.HapticEffectType.UIHover,notify=Enum.HapticEffectType.UIClick}end)if
ah then ag=ai end local aj,ak={}function af.setContainer(al)ak=al end function
af.releaseContainer(al)if al==nil or ak==al then ak=nil end end local function
al()if ak and ak.Parent then return ak end return ae.guiContainer end
local function am(b)local c=aj[b]if c and c.Parent then return c end local d,e=
pcall(Instance.new,'HapticEffect')if not d then return nil end local f=e f.Type=
b local g=pcall(function()e.Parent=al()end)if not g then e:Destroy()return nil
end aj[b]=e return e end local function b(c)if not c or not af.enabled then
return end local d=am(c)if d then local e=d pcall(e.Play,d)end end function af.
click()b(ag.click)end function af.notify()b(ag.notify)end function af.setEnabled
(c)af.enabled=c and true or false if not af.enabled then af.teardown()end end
function af.teardown()for c,d in aj do pcall(d.Destroy,d)aj[c]=nil end end
return af end)()end,[43]=function()local aa,ab,ac=a(43)local ad return(function(
...)local ae,af=ac(ab.Parent.network),ac(ab.Parent.log)local ag={Enum={
AssetDownloadUrl={RobloxDownloadUrl=
'https://assetdelivery.roblox.com/v1/asset/?id=%d',RoProxyDownloadUrl=
'https://assetdelivery.roproxy.com/v1/asset?id=%d'}}}ag.__index=ag ag.__type=
'assetResolver'local ah=8 function ag.new(ai,aj)local ak=if ai then{}else nil
local al=(setmetatable({contentCache=ak,contentCacheOrder=if ai then{}else nil,
contentDownloadUrl=aj or ag.Enum.AssetDownloadUrl.RobloxDownloadUrl,
pendingRequests={}},ag))return al end function ag.resolve(ai,aj)if type(aj)==
'number'then return aj end if type(aj)~='string'then return nil end if string.
sub(aj,1,11)=='rbxasset://'or string.sub(aj,1,11)=='rbxthumb://'then return aj
end local ak=tonumber(string.match(aj,'^rbxassetid://(%d+)$'))if ak then return
ak end return nil end local function ai(aj)if type(aj)~='table'then return false
end local ak=aj local al=ak.Body if type(al)~='string'or#al==0 then return false
end if type(ak.StatusCode)=='number'then local am=(ak.StatusCode)return am>=200
and am<300 end if type(ak.Success)=='boolean'then return(ak.Success)end return
false end function ag.getAssetContentFromUrl(aj,ak,al,am)local b=aj.contentCache
if al~=nil and b and not am then local c=b[al]if c then return c end end local c
=aj.pendingRequests if al~=nil then local d=c[al]if d then table.insert(d,
coroutine.running())return coroutine.yield()end c[al]={}end local d,e=(ae.
getRequestFn())if not d then af.warn
'No request function available to download asset content.'else local f,g=pcall(d
,{Url=ak,Method='GET'})if f and ai(g)then local h=(g).Body e=h if al~=nil and b
then local i=aj.contentCacheOrder if i and b[al]==nil then table.insert(i,al)
local j=if#i>ah then table.remove(i,1)else nil if j~=nil then b[j]=nil end end b
[al]=h end elseif not am then af.warn(
'Failed to download asset content for url: '..tostring(ak))end end if al~=nil
then local f=c[al]c[al]=nil if f then for g,h in f do coroutine.resume(h,e)end
end end return e end function ag.getAssetContentFromId(aj,ak,al)local am=aj:
resolve(ak)if not am or type(am)~='number'then af.warn('Invalid asset id: '..
tostring(am))return nil end local b=string.format(aj.contentDownloadUrl,am)
return aj:getAssetContentFromUrl(b,am,al)end return ag end)()end,[44]=function()
local aa,ab,ac=a(44)local ad return(function(...)local ae={}function ae.
contrastColor(af)local ag=0.299*af.R+0.587*af.G+0.114*af.B return if ag>0.5 then
Color3.fromRGB(0,0,0)else Color3.fromRGB(255,255,255)end function ae.
toColorSequence(af)return if typeof(af)=='ColorSequence'then af else
ColorSequence.new(af)end function ae.contrastText(af)local ag=0.299*af.R+0.587*
af.G+0.114*af.B return if ag>0.6 then Color3.fromRGB(20,20,20)else Color3.
fromRGB(255,255,255)end return ae end)()end,[45]=function()local aa,ab,ac=a(45)
local ad return(function(...)local ae={}ae.fontAsset='rbxassetid://12187365364'
ae.version='1.2.7'ae.siaToken='sia_rayfield_bd0f30653a58a75bac2987e3'ae.
pillResizeInfo=TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out)ae.icons={close=83277910885129,minimise=108115485663409,
maximise=88738500661569,settings=129180860773723,search=100604009889706,chevron=
88479147175134,check=125626312718314,dot=91452555903853,colorpicker=
91452555903853,banner=111263549366178,config=125823673784681,rayfield=
80387863064905}ae.accent={on=Color3.fromRGB(238,241,244),onStroke=Color3.
fromRGB(255,255,255)}ae.statAccents={positive={fill=ColorSequence.new(Color3.
fromRGB(0,170,127),Color3.fromRGB(0,134,98)),stroke=ColorSequence.new(Color3.
fromRGB(0,213,156),Color3.fromRGB(0,189,135))},negative={fill=ColorSequence.new(
Color3.fromRGB(172,47,47),Color3.fromRGB(135,37,37)),stroke=ColorSequence.new(
Color3.fromRGB(255,75,75),Color3.fromRGB(244,67,67))},neutral={fill=
ColorSequence.new(Color3.fromRGB(220,224,228),Color3.fromRGB(160,165,171)),
stroke=ColorSequence.new(Color3.fromRGB(248,250,252),Color3.fromRGB(205,210,216)
)}}ae.zIndex={elementLock=60,elementLockContent=65,bottomFade=100,notification=
1500,drag=1000,toast=2000,toastContent=2001,restoreContent=100001,
restoreInteract=100002}ae.displayOrder={window=99999,banner=100000,popup=100001}
return ae end)()end,[46]=function()local aa,ab,ac=a(46)local ad return(function(
...)local ae={}function ae.apply(af,ag,ah)ag.BackgroundColor3=Color3.new(1,1,1)
af:Create('UICorner',{Parent=ag},{CornerRadius='GroupboxCornerRadius'})af:
Create('UIGradient',{Rotation=270,Parent=ag},{Color='ElementGradient'})local ai=
af:Create('UIStroke',{Color=Color3.new(1,1,1),Thickness=1,Transparency=ah or 0,
Parent=ag})af:Create('UIGradient',{Rotation=270,Parent=ai},{Color=
'ElementStrokeGradient'})return ai end return ae end)()end,[47]=function()local
aa,ab,ac=a(47)local ad return(function(...)local ae={}function ae.itemFromValue(
af,ag)local ah,ai=pcall(function()return af:FromValue(ag)end)if ah and ai then
return ai end local aj,ak=pcall(function()return af:GetEnumItems()end)if not aj
then return nil end for al,am in ak do if am.Value==ag then return am end end
return nil end return ae end)()end,[48]=function()local aa,ab,ac=a(48)local ad
return(function(...)local ae,af=ac(ab.Parent.services),{}local ag=ae.getService
'RunService':IsStudio()local ah=not ag and typeof(writefile)=='function'and
typeof(readfile)=='function'and typeof(isfile)=='function'and typeof(isfolder)==
'function'and typeof(makefolder)=='function'and typeof(listfiles)=='function'and
typeof(delfile)=='function'and typeof(delfolder)=='function'if ah then function
af.writefile(ai,aj)writefile(ai,aj)end function af.readfile(ai)return readfile(
ai)end if typeof(appendfile)=='function'then function af.appendfile(ai,aj)
appendfile(ai,aj)end end function af.isfile(ai)return isfile(ai)end function af.
delfile(ai)delfile(ai)end function af.listfiles(ai)return listfiles(ai)end
function af.makefolder(ai)makefolder(ai)end function af.isfolder(ai)return
isfolder(ai)end function af.delfolder(ai)delfolder(ai)end elseif ag then local
ai=Instance.new'Folder'ai.Name='Filesystem'ai.Parent=ae.getService
'ReplicatedStorage'local function aj(ak)local al={}for am in string.gmatch(ak,
'[^/]+')do table.insert(al,am)end return al end local function ak(al,am)local b=
ai for c=1,#al-1 do local d=b:FindFirstChild(al[c])if not d then if not am then
return nil end local e=Instance.new'Folder'e.Name=al[c]e.Parent=b d=e end b=d
end return b end local function al(am)if am and am:IsA'StringValue'then return
am end return nil end function af.writefile(am,b)local c=aj(am)assert(#c>0,
'Invalid path')local d=ak(c,true)assert(d,'Invalid path')local e=c[#c]local f=d:
FindFirstChild(e)local g=al(f)if g then g.Value=b else if f then f:Destroy()end
local h=Instance.new'StringValue'h.Name=e h.Value=b h.Parent=d end end function
af.readfile(am)local b=aj(am)assert(#b>0,'Invalid path')local c=ak(b,false)
assert(c,'File not found: '..am)local d=c:FindFirstChild(b[#b])local e=al(d)
assert(e,'File not found: '..am)return e.Value end function af.isfile(am)local b
=aj(am)if#b==0 then return false end local c=ak(b,false)if not c then return
false end return al(c:FindFirstChild(b[#b]))~=nil end function af.listfiles(am)
local b,c=aj(am),ai for d,e in b do local f=c:FindFirstChild(e)if not f or not f
:IsA'Folder'then error('Folder not found: '..am)end c=f end local d={}for e,f in
c:GetChildren()do table.insert(d,am..'/'..f.Name)end return d end function af.
delfile(am)local b=aj(am)assert(#b>0,'Invalid path')local c=ak(b,false)assert(c,
'File not found: '..am)local d=c:FindFirstChild(b[#b])local e=al(d)assert(e,
'File not found: '..am)e:Destroy()end function af.makefolder(am)local b=aj(am)if
#b==0 then return end local c=ai for d,e in b do local f=c:FindFirstChild(e)if
not f then local g=Instance.new'Folder'g.Name=e g.Parent=c f=g end c=f end end
function af.isfolder(am)local b=aj(am)if#b==0 then return false end local c=ai
for d,e in b do local f=c:FindFirstChild(e)if not f or not f:IsA'Folder'then
return false end c=f end return true end function af.delfolder(am)local b=aj(am)
assert(#b>0,'Invalid path')local c=ak(b,false)assert(c,'Folder not found: '..am)
local d=c:FindFirstChild(b[#b])assert(d and d:IsA'Folder','Folder not found: '..
am)d:Destroy()end end if af.writefile and not af.appendfile then function af.
appendfile(ai,aj)local ak=if af.isfile(ai)then af.readfile(ai)else nil af.
writefile(ai,if ak then ak..aj else aj)end end function af.ensureFolder(ai)if
not af.isfolder(ai)then af.makefolder(ai)end end function af.ensureDir(ai)local
aj=''for ak in string.gmatch(ai,'[^/]+')do aj=if aj==''then ak else aj..'/'..ak
if not af.isfolder(aj)then af.makefolder(aj)end end end return af end)()end,[49]
=function()local aa,ab,ac=a(49)local ad return(function(...)local ae,af,ag,ah=
ac(ab.Parent.filesystem),ac(ab.Parent.path),'Rayfield',{}ah.__index=ah function
ah.new(ai)local aj=ai or ag local ak=(setmetatable({root=aj,assets=aj..'/Assets'
},ah))pcall(ae.ensureFolder,ak.root)pcall(ae.ensureFolder,ak.assets)return ak
end function ah.getPath(ai,aj)return af.join(ai.root,aj)end function ah.
getAssetsFolder(ai,aj)if aj then local ak=af.join(ai.assets,aj)pcall(ae.
ensureFolder,ak)return ak end return ai.assets end function ah.getRootFolder(ai)
return ai.root end return ah end)()end,[50]=function()local aa,ab,ac=a(50)local
ad return(function(...)local ae,af,ag={},2166136261,16777619 local function ah(
ai)local aj=af for ak=1,#ai do aj=bit32.bxor(aj,string.byte(ai,ak))local al=aj%
65536 local am=(aj-al)/65536 aj=(((am*ag)%65536)*65536+al*ag)%4294967296 end
return aj end function ae.deriveFlagFromName(ai)local aj=ai:gsub('(%S+)',
function(aj)return aj:sub(1,1):upper()..aj:sub(2,-1)end):gsub('[^%w]','')if aj==
''and ai~=''then return string.format('Flag%08x',ah(ai))end return aj end return
ae end)()end,[51]=function()local aa,ab,ac=a(51)local ad return(function(...)
local ae=ac(ab.Parent.services)local af,ag,ah,ai,aj,ak=ae.getService
'HttpService',ae.getService'RunService',ac(ab.Parent.filesystem),ac(ab.Parent.
assetResolver),ac(ab.Parent.log),ac(ab.Parent.path)local function al(am)local b,
c=pcall(function()return af:JSONEncode(am)end)if b and type(c)=='string'then
return c else aj.warn('Failed to encode JSON:',c)return nil end end
local function am(b)local c,d=pcall(function()return af:JSONDecode(b)end)if c
then return d else aj.warn('Failed to decode JSON:',d)return nil end end local b
={}b.__type='fontManager'local function c(d)local e=d if type(e)~='table'or
type(e.name)~='string'or type(e.faces)~='table'then return nil end e.name=ak.
sanitizeFile(e.name)if#e.name==0 or#e.faces==0 then return nil end for f,g in e.
faces do if type(g)~='table'or type(g.name)~='string'or type(g.assetId)~=
'string'then return nil end g.name=ak.sanitizeFile(g.name)if#g.name==0 then
return nil end end return e end local d={'\0\1\0\0','OTTO','true','ttcf','wOFF',
'wOF2'}local function e(f)for g,h in d do if string.sub(f,1,#h)==h then return
true end end return false end local f=getfenv()local function g(h,i)return
tostring(h)..'|'..tostring(i)end local function h(i)if type(i)=='number'then
return i end if type(i)=='string'then return tonumber(i)end return nil end
function b.__index(i,j)local k=(b)[j]if k~=nil then return k end local l=h(j)if
not l then return nil end local m=i.fontCache if m then local n=m[l]if n then
local o=g(Enum.FontWeight.Regular,Enum.FontStyle.Normal)local p=n.variants and n
.variants[o]if p then return p end for q,r in pairs(n.variants or{})do return r
end end end return nil end function b.new(i,j,k,l,m)local n=m or{saveToDisk=true
,skipCache=not k or false,fallbackFont=Font.fromEnum(Enum.Font.SourceSans)}local
o=(setmetatable({rootFolder=i,fontCache=if k then{}else nil,assetResolver=ai.
new(k,l),defaultOptions=n,_debug=j or ag:IsStudio()or false,_pendingLoads={}},b)
)pcall(ah.ensureFolder,i)return o end local function i(j,k,l,m,n)local o=j.
rootFolder..'/'..k..'.json'if typeof(ah.isfile)~='function'then return j.
defaultOptions.fallbackFont end local p,q=false if ag:IsStudio()and j._debug
then aj.warn
[[Font manifest loading is not supported in Studio. Using default font manifest for testing.]]
q=
[[{"name":"Inter","faces":[{"name":"Thin","weight":100,"style":"normal","assetId":"rbxassetid://12187277209"},{"name":"Extra Light","weight":200,"style":"normal","assetId":"rbxassetid://12187293441"},{"name":"Light","weight":300,"style":"normal","assetId":"rbxassetid://12187268450"},{"name":"Regular","weight":400,"style":"normal","assetId":"rbxassetid://12187266066"},{"name":"Medium","weight":500,"style":"normal","assetId":"rbxassetid://12187336822"},{"name":"Semi Bold","weight":600,"style":"normal","assetId":"rbxassetid://12187254443"},{"name":"Bold","weight":700,"style":"normal","assetId":"rbxassetid://12187275575"},{"name":"Extra Bold","weight":800,"style":"normal","assetId":"rbxassetid://12187267750"},{"name":"Black","weight":900,"style":"normal","assetId":"rbxassetid://12187359223"}]}]]
elseif ah.isfile(o)then local r,s=pcall(ah.readfile,o)q=r and s or nil else q=j.
assetResolver:getAssetContentFromId(k,false)p=q~=nil end local r if q then local
s,t=pcall(am,q)if s and t then r=c(t)else if j._debug then aj.warn(
'Failed to parse font manifest for font id: '..tostring(k)..'. Error: '..
tostring(t))end end else return j.defaultOptions.fallbackFont end if not r then
if j._debug then aj.warn('Font manifest is nil for font id: '..tostring(k))end
pcall(ah.delfile,o)return j.defaultOptions.fallbackFont end if p and q then
pcall(ah.writefile,o,q)end local s,t=j.rootFolder..'/'..r.name,true if not
pcall(ah.ensureFolder,s)then return j.defaultOptions.fallbackFont end for u,v in
ipairs(r.faces)do local w=s..'/'..v.name:gsub(' ','-')..'.ttf'if ah.isfile(w)
then local x,y=pcall(ah.readfile,w)if not x or type(y)~='string'or not e(y)then
pcall(ah.delfile,w)end end if not ah.isfile(w)then local x=j.assetResolver:
resolve(v.assetId)local y=if x~=nil then j.assetResolver:getAssetContentFromId(x
,false)else nil if not y or not e(y)then t=false if j._debug then aj.warn(
'Font face content is missing or not a font for font id: '..tostring(k)..
', face: '..v.name)end continue end pcall(ah.writefile,w,y)end local x,y=pcall(f
.getcustomasset,w)if x and type(y)=='string'then r.faces[u].assetId=y if j.
_debug then aj.print('Loaded font face for id: '..tostring(k)..', face: '..v.
name)end else t=false if j._debug then aj.warn(
'Failed to load font face for id: '..tostring(k)..', face: '..v.name)end end end
if not t then return j.defaultOptions.fallbackFont end local u=al(r)if not u or
not pcall(ah.writefile,s..'/manifest.json',u)then return j.defaultOptions.
fallbackFont end local v,w=pcall(f.getcustomasset,s..'/manifest.json')if not v
or not w then if j._debug then aj.warn('Failed to load font manifest for id: '..
tostring(k))end return j.defaultOptions.fallbackFont end local x,y=pcall(Font.
new,w,l,m)if not x or not y then if j._debug then aj.warn(
'Failed to load font for id: '..tostring(k))end return j.defaultOptions.
fallbackFont end local z=j.fontCache if z then z[k]={customId=w,manifest=r,
loadedFromDisk=true,variants={[n]=y}}if j._debug then aj.print(
'Cached font for id: '..tostring(k))end end return y end function b.loadFont(j,k
,l,m,n,o)if n==nil then n=j.defaultOptions.saveToDisk end if o==nil then o=j.
defaultOptions.skipCache end local p,q=l or Enum.FontWeight.Regular,m or Enum.
FontStyle.Normal local r,s=g(p,q),j.assetResolver:resolve(k)local t=h(s)if not t
then aj.warn('Invalid font id: '..tostring(k))return j.defaultOptions.
fallbackFont end local u=j.fontCache if u and not o then local v=u[t]if v then
local w=v.variants and v.variants[r]if w then if j._debug then aj.print(
'Loaded font from cache for id: '..tostring(t))end return w end local x,y=pcall(
Font.new,(v.customId),p,q)if x and y then v.variants=v.variants or{}v.variants[r
]=y if j._debug then aj.print('Loaded font variant from cache for id: '..
tostring(t))end return y else if j._debug then aj.warn(
'Failed to load font from cache for id: '..tostring(t))end u[t]=nil return j.
defaultOptions.fallbackFont end end end if not n then if j._debug then aj.warn
[[Font loading without saving to disk can be detected by Anti-cheats.]]end
return j.defaultOptions.fallbackFont end local v,w=j._pendingLoads,tostring(t)..
'|'..r local x=v[w]if x then table.insert(x,coroutine.running())return coroutine
.yield()end v[w]={}local y,z=pcall(i,j,t,p,q,r)local A=if y then z else j.
defaultOptions.fallbackFont x=v[w]v[w]=nil if x then for B,C in x do coroutine.
resume(C,A)end end return A end function b.resolve(j,k)local l=h(k)if not l then
return nil end local m=j.fontCache if m then local n=m[l]if n then if j._debug
then aj.print('Resolved font for id: '..tostring(l))end for o,p in pairs(n.
variants or{})do return p end end end return nil end function b.getFontFromId(j,
k)return j:resolve(k)end return b end)()end,[52]=function()local aa,ab,ac=a(52)
local ad return(function(...)local ae,af,ag,ah={},ac(ab.Parent.textMetrics),ac(
ab.Parent.colors),ac(ab.Parent.flagNames)ae.textWidth=af.textWidth ae.textHeight
=af.textHeight ae.deriveFlagFromName=ah.deriveFlagFromName ae.contrastColor=ag.
contrastColor ae.toColorSequence=ag.toColorSequence ae.contrastText=ag.
contrastText return ae end)()end,[53]=function()local aa,ab,ac=a(53)local ad
return(function(...)local ae,af,ag,ah=ac(ab.Parent.network),ac(ab.Parent.log),
ac(ab.Parent.runtime),{}ah.period=300 ah.giveUpAfter=3 local ai={}ah.base=
'https://www.sentivel.com/api/heartbeat/'local aj={['sentivel.com']=true,[
'www.sentivel.com']=true}local function ak(al)return#al>=32 and#al<=128 and
string.match(al,'^%x+$')~=nil end function ah.resolve(al)if type(al)~='string'
then return nil,`heartbeat takes your Sentivel ping URL or token as a string, got {
typeof(al)}`end if#al>512 then return nil,
[[heartbeat is far too long to be a Sentivel ping URL. Copy the ping URL and try again]]
end local am=string.gsub(string.gsub(al,'\u{a0}',' '),'\u{200b}','')am=string.
gsub(am,'\u{feff}','')local b=(string.match(am,'^%s*(.-)%s*$'))if b==''then
return nil,
[[heartbeat is empty. Paste the ping URL from your Sentivel heartbeat monitor]]
end if not string.find(b,'://',1,true)and string.find(b,'/',1,true)then b=
'https://'..b end local c=b if string.find(b,'://',1,true)then local d,e=string.
match(b,'^[Hh][Tt][Tt][Pp][Ss]?://([^/?#]+)(.*)$')local f=if d then string.gsub(
string.gsub(string.lower(d),':443$',''),'%.$','')else nil if not f or not aj[f]
then return nil,
[[heartbeat only pings Sentivel. Use the ping URL from your heartbeat monitor]]
end local g=string.match(e,'^/api/heartbeat/([^/?#]+)/?$')if not g then return
nil,[[That Sentivel link isn't a heartbeat ping URL. It should look like ]]..ah.
base..'<token>'end c=g end if not ak(c)then if string.match(c,
'^%x+%-%x+%-%x+%-%x+%-%x+$')then return nil,
[[That looks like a monitor ID. heartbeat needs the monitor's ping URL, not its ID]]
end return nil,
[[That doesn't look like a Sentivel heartbeat token. Copy the whole ping URL and try again]]
end return ah.base..string.lower(c),nil end function ah.transport(al,am)local b=
ae.getRequestFn(al)if b then return function(c)local d=b{Url=c,Method='GET'}
return if type(d)=='table'then tonumber(d.StatusCode)else nil end end local c=am
or game local d,e=pcall(function()return c.HttpGet end)if d and type(e)==
'function'then return function(f)local g,h=pcall(function()return c:HttpGet(f)
end)if not g and string.find(tostring(h),'404',1,true)then return 404 end return
nil end end return nil end local function al()local am=ag.runService:IsStudio()
return{isStudio=am,get=if am then nil else ah.transport(),spawn=function(b)task.
defer(b)end,wait=function(b)task.wait(b)end}end function ah.start(am,b,c)local d
,e=ah.resolve(am)if not d then af.warn(`Rayfield: {e}.`)return false end local f
=c or al()if f.isStudio then return false end local g=f.get if not g then af.
warn
[[Rayfield: heartbeat couldn't find an HTTP function in this executor, so no pings will be sent.]]
return false end local h,i,j=g,d,{}ai[i]=j f.spawn(function()local k=0 while ai[
i]==j and b()do local l,m=pcall(h,i)k=if l and m==404 then k+1 else 0 if k>=ah.
giveUpAfter then af.warn
[[Rayfield: Sentivel doesn't recognise this heartbeat, so pings have stopped. Check the ping URL.]]
break end f.wait(ah.period)end if ai[i]==j then ai[i]=nil end end)return true
end return ah end)()end,[54]=function()local aa,ab,ac=a(54)local ad return(
function(...)local ae,af,ag=ac(ab.Parent.imageCache),ac(ab.Parent.lucide),ac(ab.
Parent.variables)local ah,ai,aj={},{home='house',['globe-2']='globe',smile=
'face-slightly-smiling',history='rotate-ccw'},{}for ak,al in ipairs(af.Icons)do
aj[string.lower(al)]=al end local function ak(al)if type(al)~='string'then
return nil end local am=string.lower(string.gsub(string.gsub(al,'^%s*(.-)%s*$',
'%1'),'[_%s]+','-'))local b=aj[ai[am]or am]if not b then return nil end local c,
d=pcall(af.GetAsset,b)return if c and type(d)=='table'and d.IconName==b and
type(d.Url)=='string'then d else nil end ah.rewrites=ae.rewrites ah.onBlock=nil
function ah.lucideText(al)local am=ak(al)if am and am.FontFace and type(am.Text)
=='string'then return{FontFace=am.FontFace,Text=am.Text}end return nil end ah.
pending={}local al,am=false,{Image=true,HoverImage=true,PressedImage=true}
local function b(c)if type(c)=='number'then return c elseif type(c)=='string'
then return tonumber(string.match(c,'^rbxassetid://(%d+)$'))end return nil end
local function c(d)if ah.onBlock then ah.onBlock(d)end return''end function ah.
preload(d)al=false return ae.preload(function(e)al=true table.clear(ah.pending)
if d then d(e)end end)end function ah.avatar(d,e)if not ag.secureMode then
return`rbxthumb://type=AvatarHeadShot&id={d}&w=48&h=48`end return ae.avatar(d,e)
end function ah.assign(d,e,f)local g=d if not am[e]then g[e]=f return end if e==
'Image'then local h=ak(f)if h then g.Image=h.Url g.ImageRectSize=h.ImageRectSize
or Vector2.new(0,0)g.ImageRectOffset=h.ImageRectOffset or Vector2.new(0,0)return
end g.ImageRectSize=Vector2.new(0,0)g.ImageRectOffset=Vector2.new(0,0)end g[e]=
ah.resolve(f)if ag.secureMode and not al then local h=b(f)if h and not ah.
rewrites[h]then local i=ah.pending[h]if not i then i=(setmetatable({},{__mode=
'k'}))ah.pending[h]=i end local j=i[d]if not j then j={}i[d]=j end j[e]=true end
end end ae.onCached=function(d)local e=ah.pending[d]if not e then return end
local f=ah.rewrites[d]if f then for g,h in e do if g.Parent then local i=g for j
in h do i[j]=f end end end end ah.pending[d]=nil end function ah.resolve(d)if d
==nil or d==0 or d==''then return''end if type(d)=='string'then if string.sub(d,
1,11)=='rbxasset://'then return d end if string.sub(d,1,11)=='rbxthumb://'then
return if ag.secureMode then c(d)else d end local e=ak(d)if e then return e.Url
end end local e if type(d)=='number'then e=d elseif type(d)=='string'then e=
tonumber(string.match(d,'^rbxassetid://(%d+)$'))end local f=if e then ah.
rewrites[e]else nil if f then return f end if ag.secureMode then return c(d)end
if type(d)=='number'then return'rbxassetid://'..d end if type(d)=='string'then
return d end return c(d)end return ah end)()end,[55]=function()local aa,ab,ac=a(
55)local ad return(function(...)local ae,af,ag,ah=ac(ab.Parent.filesystem),ac(ab
.Parent.path),ac(ab.Parent.variables),ac(ab.Parent.constants)local ai,aj,ak,al,
am,b,c,d={},ag.fileSystemManager:getRootFolder(),ag.fileSystemManager:
getAssetsFolder(),ag.assetResolver,
[[https://raw.githubusercontent.com/SiriusSoftwareLtd/rayfield-gen2/main/assets/]]
,48,
[[https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=%d&size=%dx%d&format=Png&isCircular=false]]
,{}for e,f in ah.icons do local g=f d[g]=am..tostring(g)..'.png'end local e=0
for f in d do e+=1 end ai.rewrites={}ai.onCached=nil local f='\137PNG\r\n\26\n'
local function g(h,i)if type(getfenv().getcustomasset)~='function'or typeof(ae.
isfile)~='function'then return nil end if not ae.isfile(h)then pcall(ae.
ensureFolder,aj)pcall(ae.ensureFolder,ak)local j=al:getAssetContentFromUrl(i,h,
false)if not j or string.sub(j,1,8)~=f then return nil end if not pcall(ae.
writefile,h,j)then return nil end end local j,k=pcall(getfenv().getcustomasset,h
)return if j and type(k)=='string'then k else nil end local function h(i)return
af.join(ak,'avatar_'..tostring(i)..'.png')end local function i(j)local k,l=
pcall(function()return ag.httpService:JSONDecode(j)end)if not k or type(l)~=
'table'then return nil end local m=(l).data if type(m)~='table'then return nil
end local n=m[1]if type(n)~='table'then return nil end local o=n if o.state==
'Completed'and type(o.imageUrl)=='string'then return o.imageUrl end return nil
end local function j(k)local l for m=1,4 do local n=al:getAssetContentFromUrl(
string.format(c,k,b,b),'avatar:'..tostring(k),m>1)if n then local o=i(n)if o
then l=o break end end if m<4 then task.wait(0.3)end end if not l then return
nil end return g(h(k),l)end local k,l={},{}function ai.preload(m)local n=
getfenv()if type(n.getcustomasset)~='function'or typeof(ae.isfile)~='function'
then if m then task.defer(m,e)end return false,e end local o=ai.rewrites table.
clear(o)local function p()if not m then return end local q=0 for r in d do if
not o[r]then q+=1 end end m(q)end local q,r,s=0,0,true for t,u in d do local v,w
=(af.join(ak,tostring(t)..'.png'))if ae.isfile(v)then local x,y=pcall(n.
getcustomasset,v)w=if x and type(y)=='string'then y else nil end if w then o[t]=
w else r+=1 q+=1 task.spawn(function()local x=g(v,u)if x then o[t]=x if ai.
onCached then pcall(ai.onCached,t)end end q-=1 if q==0 and not s then p()end end
)end end s=false if q==0 then p()end return r==0,r end function ai.avatar(m,n)if
type(m)~='number'then return''end if typeof(ae.isfile)~='function'then return''
end local o=h(m)if ae.isfile(o)then local p,q=pcall(getfenv().getcustomasset,o)
if p and type(q)=='string'then return q end end if l[m]then return''end local p=
k[m]if p then if n then table.insert(p,n)end return''end if n then k[m]={n}task.
spawn(function()local q,r=j(m),k[m]k[m]=nil if not q then l[m]=true return end
if r then for s,t in r do pcall(t,q)end end end)end return''end return ai end)()
end,[56]=function()local aa,ab,ac=a(56)local ad return(function(...)local ae,af=
{},64 local ag,ah,ai=af-1,38,3 ae.top={mode='top',topbarHeight=af,chromeHeight=
ag+ah+ai,tabStripTop=ag,tabStripHeight=ah,tabPageLeftInset=10,tabPageRightInset=
10,elementSectionInset=40,pageDirection=Enum.FillDirection.Horizontal,fadeSize=
UDim2.new(1,0,-9.3E-2,100),fadeTransparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.4414,0),
NumberSequenceKeypoint.new(0.7007,0.631),NumberSequenceKeypoint.new(1,1)}}ae.
sidebar={mode='sidebar',topbarHeight=af,chromeHeight=af,tabPageLeftInset=0,
tabPageRightInset=0,elementSectionInset=40,railWidth=178,railCollapsedWidth=64,
railCollapseBelow=500,rowHeight=38,rowCornerRadius=11,rowSpacing=6,railPadding=
14,rowInset=11,rowPadding=17,rowContentSpacing=7,rowIconSize=19,footerHeight=40,
avatarSize=30,pageDirection=Enum.FillDirection.Vertical,cardTransparency=0.98,
cardStrokeRotation=55,cardCorners={'TopLeftRadius','BottomRightRadius'},
cardStrokeTransparency=NumberSequence.new{NumberSequenceKeypoint.new(0,0.9),
NumberSequenceKeypoint.new(0.128,0.95),NumberSequenceKeypoint.new(0.414,0.985),
NumberSequenceKeypoint.new(1,1)},fadeSize=UDim2.new(1,0,0,55),fadeTransparency=
NumberSequence.new{NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(
0.377,0),NumberSequenceKeypoint.new(1,1)},fadeCorners={'BottomRightRadius'}}
function ae.get(aj)if aj=='sidebar'then return ae.sidebar elseif aj=='top'then
return ae.top end return nil end function ae.railWidthFor(aj,ak)if aj.mode~=
'sidebar'then return 0 end local al=(aj.railWidth)if ak<((aj.railCollapseBelow))
then return(aj.railCollapsedWidth)end return al end return ae end)()end,[57]=
function()local aa,ab,ac=a(57)local ad return(function(...)local ae,af,ag=ac(ab.
Parent.variables),ac(ab.Parent.log),{}ag.strings={}ag.current='en'ag.translator=
nil local ah={}local function ai(aj)return string.match(aj,'^(%a+)')or aj end
function ag.t(aj)if type(aj)~='string'or aj==''then return aj end return{[ah]=aj
}end function ag.isToken(aj)return type(aj)=='table'and type((aj)[ah])=='string'
end function ag.sourceOf(aj)return aj[ah]end function ag.resolve(aj)if type(aj)
~='string'then return aj end if ag.translator then local ak,al=pcall(ag.
translator,aj,ag.current)if ak and type(al)=='string'and al~=''then return al
end end local ak=ag.strings[ag.current]if ak and ak[aj]then return ak[aj]end
local al=ag.strings[ai(ag.current)]if al and al[aj]then return al[aj]end return
aj end function ag.register(aj)if type(aj)~='table'then return end for ak,al in
aj do if type(ak)=='string'and type(al)=='table'then ak=string.lower(ak)local am
=ag.strings[ak]if not am then am={}ag.strings[ak]=am end for b,c in al do if
type(b)=='string'and type(c)=='string'then am[b]=c else af.warn(`Rayfield: skipping a '{
ak}' translation, entries must be string to string.`)end end end end end
function ag.setActive(aj)ag.current=if type(aj)=='string'and aj~=''then string.
lower(aj)else'en'return ag.current end function ag.detect()local aj=ae.
localizationService.RobloxLocaleId if type(aj)=='string'and aj~=''then return
string.lower(aj)end return'en'end return ag end)()end,[58]=function()local aa,ab
,ac=a(58)local ad return(function(...)local function ae(af)local ag=af function
ag.Lock(ah,ai)ah.window:_setElementLocked(ah,true,ai)end function ag.Unlock(ah)
ah.window:_setElementLocked(ah,false)end function ag.IsLocked(ah)return ah.
locked==true end return af end return ae end)()end,[59]=function()local aa,ab,ac
=a(59)local ad return(function(...)local ae,af=ac(ab.Parent.runtime),{}
local function ag()return ae.secureMode end local ah,ai=ag function af.
setSecureModeSource(aj)ah=if type(aj)=='function'then aj else ag end function af
.setSuppressPredicate(aj)ai=if type(aj)=='function'then aj else nil end
local function aj()if ai and ai()then return true end return ah()end function af
.warn(...)if aj()then return end warn(...)end function af.print(...)if aj()then
return end print(...)end return af end)()end,[60]=function()local aa,ab,ac=a(60)
local ad return(function(...)local ae={}local function af(...)for ag=1,select(
'#',...)do if typeof((select(ag,...)))~='function'then return false end end
return true end local function ag(ah,ai)for aj,ak in ai do if ah[aj]then
continue end ah[aj]=ak end return ah end local ah={}do local ai='lucide-icons'ah
.Supported=af(isfile,isfolder,makefolder,readfile,writefile,getcustomasset)ah.
CanDelete=ah.Supported and af(listfiles,delfolder)function ah.Path(aj)return if
aj then`{ai}/{aj}`else ai end function ah.EnsureFolder(aj)local ak=''for al,am
in string.split(ah.Path(aj),'/')do ak=if ak==''then am else`{ak}/{am}`if not
isfolder(ak)then makefolder(ak)end end end function ah.IsFile(aj)local ak,al=
pcall(isfile,ah.Path(aj))return ak and al==true end function ah.IsFolder(aj)
local ak,al=pcall(isfolder,ah.Path(aj))return ak and al==true end function ah.
Read(aj)return if ah.IsFile(aj)then readfile(ah.Path(aj))else nil end function
ah.Write(aj,ak)writefile(ah.Path(aj),ak)end function ah.Download(aj,ak,al)if ah.
IsFile(aj)then return end local am=game:HttpGet(ak)assert(not al or al(am),`Invalid download for {
aj}`)ah.Write(aj,am)end function ah.ListNames()local aj={}for ak,al in
listfiles(ai)do local am=al:gsub('\\','/'):gsub('/$',''):match'([^/]+)$'if am
then table.insert(aj,am)end end return aj end function ah.DeleteFolder(aj)if ah.
CanDelete and ah.IsFolder(aj)then pcall(delfolder,ah.Path(aj))end end function
ah.GetAsset(aj)return getcustomasset(ah.Path(aj))end end local ai={'^'..string.
rep('%x',64)..'$','^font%-'..string.rep('%x',64)..'$',
'^sprites%-%d%d%d%d%-%d%d%-%d%dT%d+Z?$'}local function aj(ak)for al,am in ai do
if ak:match(am)then return true end end return false end local function ak(al)if
not ah.CanDelete then return end local am,b='cache.txt',ah.Path(al)local c=
string.split(ah.Read(am)or'','\n')local d=if c[1]==b then c[2]else c[1]for e,f
in ah.ListNames()do local g=ah.Path(f)if aj(f)and g~=b and g~=d and not ah.
IsFile(g)then ah.DeleteFolder(f)end end ah.Write(am,b..'\n'..(d or''))end local
al,am,b=
[[https://raw.githubusercontent.com/notpoiu/lucide-roblox-direct/d64d9e669ba2b9aad9491dbbf6a8443b3ffd173d/]]
,[[0d0438b2b95b5b535f5727460999f674aeab313d8a5114052ed96deb2f8b7acd]],false if
ah.Supported then b=pcall(function()ah.EnsureFolder(am)for c=1,2 do ah.Download(
`{am}/{c}.png`,`{al}spritesheets/{c}.png`,function(d)return d:sub(1,8)==
'\137PNG\r\n\26\n'end)end ah.GetAsset(`{am}/1.png`)end)if b then pcall(ak,am)end
end local c={{'align-vertical-distribute-center','chevron-down','list-restart',
'table-cells-split','gavel','dna-off','refresh-ccw-dot','venus','bean',
'circle-question-mark','folder-code','bolt','heater','feather',
'align-horizontal-distribute-center','grip-vertical','pill-bottle',
'person-standing','badge-swiss-franc','between-horizontal-end',
'file-braces-corner','rotate-cw','house-plus','bus-front','shield-ellipsis',
'between-vertical-end','globe-lock','tags','concierge-bell','bookmark-minus',
'plant-pot','file-down','picture-in-picture','messages-square','scissors',
'file-check-corner','phone-call','anchor','hand-helping','text-wrap','birdhouse'
,'wifi-off','cloud-alert','message-square','cloud-download','folder-plus',
'cctv-off','notebook-dot','mirror-round','user-round','pointer',
'between-horizontal-start','chevrons-up-down','brush','message-circle-more',
'parentheses','book-up-2','flame','chevrons-up','square-dashed',
'square-mouse-pointer','superscript','signal','wifi-cog','hexagon',
'navigation-2-off','eye-off','arrows-up-from-line','file-code-corner',
'square-centerline-dashed-horizontal','panels-right-bottom','scaling','hash',
'arrow-left-from-line','ship','ticket-percent','calendar-clock','x','non-binary'
,'voicemail','presentation','tree-palm','badge','captions-off',
'align-vertical-justify-center','download','mouse-right',
'text-align-justify-start','lens-convex','shrimp-off','focus','diamond-percent',
'arrow-big-up','volume-x','mouse-pointer-click','face-slightly-smiling-plus',
'hard-drive','grid-2x2-x','package-minus','cloud','pipette','corner-left-down',
'badge-cent','cloud-lightning','user-round-pen','arrow-left-to-line',
'book-open-text','monitor-cloud','parking-meter','cat','heart-handshake','dam',
'trees','ham','circle-pause','chess-king','bean-off','clef-alto',
'separator-horizontal','ambulance','globe-code','citrus','phone-missed',
'calendar-off','chart-column','battery-medium','square-minus','star-check',
'decimals-arrow-left','folder-output','menu','bangladeshi-taka','image-down',
'terminal','building-complex-plus','circle-dot-dashed','medal','cake-slice',
'git-graph','armchair','tickets','qr-code','copy','goal','book-bookmark',
'trending-down','creative-commons','layers-arrow-down','ev-charger','user-star',
'road','nfc','align-center-horizontal','text-align-justify-end','car',
'notebook-tabs','ear','videotape','sun-moon','chart-scatter','podium','toolbox',
'calendar','calendar-cog','gallery-horizontal','clipboard-x',
'list-sort-ascending','book-open','circle-pile','rectangle-ellipsis',
'badge-plus','badge-info','file-headphone','bow-arrow','clipboard-pen-line',
'user-round-key','folder-search','utensils-crossed','arrow-up',
'arrow-up-from-dot','align-vertical-justify-start','layers-minus','pause',
'shrub','flag','biceps-flexed','align-horizontal-distribute-end','donut',
'calendar-plus-2','move-vertical','file-pen-line','badge-russian-ruble','radius'
,'pilcrow','corner-left-up','georgian-lari','cable','book-user',
'square-arrow-down','circle-plus','view','cctv','circle-arrow-left','square-off'
,'octagon-alert','panel-bottom-dashed','book-a','align-end-vertical','thumbs-up'
,'globe','rabbit','layers-plus','door-stairwell','banknote-arrow-down',
'message-square-off','dice-4','message-circle-x','folder-x',
'message-circle-warning','map','move','zoom-out','zoom-in','arrow-up-left',
'award','zodiac-virgo','layout-panel-top','file-check','list-music',
'arrow-down-wide-narrow','unfold-horizontal','lens-concave','zodiac-pisces',
'stone','motorbike','music-4','wind-arrow-up','shield-x','file-volume','disc-3',
'file-signal','columns-4','archive-x','zodiac-libra','square-dashed-kanban',
'mouse-pointer-2','clock-arrow-up','clock-fading','pencil-sparkles','zodiac-leo'
,'vegan','star-plus','zodiac-gemini','clef-bass','message-circle-plus',
'popsicle','credit-card-plus','square-chevron-left','fast-forward','user-pen',
'chess-knight','wifi-pen','files','send-to-back','alarm-clock','zodiac-aries',
'zodiac-aquarius','receipt','wifi','shopping-basket','send','x-line-top',
'solar-panel','shelving-unit','worm','workflow','wine-off','germ-off',
'brush-cleaning','skip-back','wine','book-audio','wind-arrow-down','file-scan',
'cupcake','midi-port','message-square-dashed','tic-tac-toe','euro',
'chevrons-left','wifi-sync','umbrella','skip-forward','clipboard-copy',
'map-pin-off','arrow-up-from-line','circle-chevron-up','magnet','wifi-high',
'circle-small','align-vertical-space-between','lamp-desk','circle-arrow-up',
'zap','beaker','sun-dim','whistle','wheat-off','paintbrush','wheat','broccoli',
'weight-tilde','weight','chevron-up','send-horizontal','flask-conical-off',
'pen-tool','database-check','webcam-off','form','pencil-ruler','dna',
'arrow-big-down-dash','chart-area','bug-off','webcam','waypoints','card-sim',
'waves-vertical','waves-ladder','map-pin-search','waves-horizontal','eye-dashed'
,'save','ellipse','spell-check','waves-arrow-down','watch','popcorn','blocks',
'washing-machine','layer-arrow-up','microchip','heart','badge-minus','cloud-sun'
,'circle','shield-alert','wand-sparkles','utensils','map-minus','wallpaper',
'wallet-minimal','separator-vertical','wallet-cards','wallet','scan-square',
'ampersands','vote','user-search','volume-off','fence','rows-3',
'square-user-round','volume-1','volume','sunrise','strikethrough',
'calendar-days','folder-bookmark','volleyball','banknote-arrow-up',
'layout-arrow-right','clock-arrow-right','dollar-sign','message-square-quote',
'virus','tag','video','list-minus','cloud-hail','package-plus','eye-closed',
'app-window-mac','vibrate','ellipsis','copy-check','venus-and-mars','satellite',
'bookmark-plus','pentagon','folder-key','coffee','circle-power','logs',
'hourglass','tickets-plane','folder-git','vector-polygon','bomb','layers-2',
'battery-full','vault','line-dot-bottom-vertical','chart-gantt','folder-tree',
'command','badge-dollar-sign','align-start-vertical','briefcase-conveyor-belt',
'message-circle-question-mark','badge-x','bluetooth-off','van','square-square',
'cannabis','equal-approximately-not','book','grip-horizontal','circle-minus',
'audio-waveform','moon-star','arrow-down-narrow-wide','maximize-2',
'database-backup','wand','receipt-turkish-lira','users-round','calendar-minus-2'
,'copy-minus','users','folder-input','book-image','user-x','mouse-left',
'tag-plus','shirt','percent','server-off','move-up','user-round-x',
'user-round-search','plug-2','crosshair','chess-rook','brackets',
'calendar-heart','list-ordered','image-plus','star-x','mic-off',
'user-round-group','arrow-big-left','square-split-horizontal','user-round-cog',
'user-round-check','clover','sun-snow','sofa','user-round-arrow-left','computer'
,'funnel-x','user-minus','clock-2','calendar-fold','fish-off','baby',
'database-x','fold-vertical','user-lock','hop','face-angry','user-key',
'cigarette','calendar-chevrons-right','user-group','user-cog','diamond-plus',
'server-cog','file-chart-column','triangle-dashed','git-pull-request-closed',
'badge-check','user','usb-c-port','layers-arrow-up','plug-zap','heading-4',
'chess-queen','graduation-cap','grid-3x2','zodiac-sagittarius',
'square-dashed-x-corner','square-dashed-bottom-code','clock-7','ethernet-port',
'scan-text','upload','shower-head','equal-not','unplug','move-down',
'clock-arrow-down','ticket-slash','ruler','locate','unlink','circle-user-round',
'university','ungroup','list-filter','map-pin-check','egg-off','unfold-vertical'
,'cog','dog','ice-cream-bowl','swords','spotlight','panel-right-dashed','undo-2'
,'paper-bag','truck-electric','undo','check-line','underline','bubbles','bot',
'chart-bar-increasing','umbrella-off','playing-card','air-vent','type-outline',
'dot','flask-round','mouth','armenian-dram','clipboard-paste','chevron-last',
'book-heart','paperclip','circle-parking','globe-check','cloud-check',
'panel-left','circle-chevron-right','case-lower','fan','squares-unite',
'arrow-down-up','git-fork','forward','brain-circuit','between-vertical-start',
'database','panel-right','fingerprint-pattern','turntable','turkish-lira',
'log-out','git-branch-plus','clipboard-minus','file-text','tube-lotion','truck',
'trophy','table-rows-split','milk-off','tv-minimal','cloud-upload','banknote',
'triangles-centerline-dashed-horizontal','message-circle-dashed-check',
'drumstick','folder-closed','calendar-search','triangle-alert',
'line-dot-top-vertical','bell-ring','circle-chevron-left','triangle',
'arrow-down','arrow-up-down','folder-dot','tree-deciduous','trending-up',
'whole-word','monitor','disc-2','trending-up-down','square-asterisk',
'user-shield','transgender','tv-minimal-play','circle-stop',
'align-vertical-space-around','chess-bishop','train-front-tunnel','train-front',
'arrow-big-down','circle-parking-off','calendar-x-2','user-plus',
'move-diagonal-2','bandage','gallery-horizontal-end','panel-top-dashed',
'traffic-cone','tractor','tram-front','tower-control','plug','touchpad-off',
'audio-lines','touchpad','torus','tornado','toothbrush-sparkles','rocket',
'toothbrush','ear-off','tool-case','save-check','toilet','squares-exclude',
'printer','megaphone-off','toggle-left','arrow-big-right','section','file-clock'
,'timer-reset','toy-brick','square-chevron-down','dice-1','drill','app-window',
'robot-vacuum','hand-metal','timer','spell-check-2','timeline','ticket-x',
'list-plus','sport-shoe','rotate-ccw-key','ticket-minus','chart-pie','replace',
'message-circle-off','copy-slash','wind','move-down-left','layout-panel-left',
'thermometer-sun','circle-percent','thermometer-snowflake',
'circle-arrow-out-down-right','square-x','italic','chart-column-increasing',
'thermometer','step-forward','theater','a-arrow-down','broom-sparkles','sticker'
,'lock-keyhole-open','text-quote','newspaper','text-cursor-input','text-cursor',
'heart-pulse','import','badge-turkish-lira','square-terminal','file-music',
'text-align-justify-center','beef','faucet','file-user','text-align-justify',
'square-radical','text-align-end','image-upscale','book-type',
'text-align-center','signpost-big','test-tubes','cloudy','test-tube-diagonal',
'rugby-ball','brick-wall-fire','navigation-off','arrow-left','car-taxi-front',
'square-scissors','mouth-off','chevrons-right-left','tent','telescope',
'house-wifi','tangent','saudi-riyal','leaf','square-dimensions',
'face-slightly-smiling','align-end-horizontal','layer-arrow-down','equal',
'megaphone','calendar-x','tally-3','table-of-contents','egg','tally-1',
'rotate-cw-clock','ship-cargo','circle-pound-sterling','video-off',
'japanese-yen','tablets','tablet-smartphone','refresh-cw-off','library',
'file-terminal','circle-chevron-down','accessibility','table-properties',
'square-library','amphora','hourglass-cog','tally-2','table-columns-split',
'table-cells-merge','building-complex','table-2','sheet','circle-check-big',
'table','syringe','map-pinned','corner-down-left','circuit-board','power-off',
'switch-camera','swiss-franc','shield-lock','folder-open-dot','book-dashed',
'sunset','sun-medium','bluetooth','tree-pine','receipt-indian-rupee',
'rotate-ccw-clock','mic-audio-lines','subscript','stretch-vertical',
'stretch-horizontal','can-soda','flask-conical','hotel','funnel','square-star',
'folder-sync','monitor-pc','zodiac-ophiuchus','headset','sticky-note-x',
'arrow-up-narrow-wide','fishing-hook','chart-no-axes-column-increasing',
'equal-approximately','gap-horizontal','frame','calendar-arrow-down','clock-12',
'star-minus','sticky-note-check','sticky-note','images','lollipop','book-text',
'stethoscope','lamp-floor','file-plus-corner','image','step-back','badge-euro',
'bike','angle','star-off','refrigerator','star','stamp','squirrel',
'file-video-camera','option','banknote-check','scroll-text','server-plus',
'squircle','search-alert','repeat','toggle-right','square-user','ferris-wheel',
'camera-off','square-text','case-sensitive','square-stack',
'square-split-vertical','soap-dispenser-droplet','group','square-slash',
'battery','rewind','tent-tree','square-round-corner','rectangle-horizontal',
'iv-bag','square-plus','square-play','bitcoin','square-pilcrow','battery-plus',
'database-search','square-pi','file-diff','square-percent','message-square-lock'
,'square-pause','spline-pointer','ligature','axis-3d','square-parking','piano',
'binoculars','square-m','square-kanban','square-function','rose','land-plot',
'mail-minus','square-equal','square-dot','square-divide','nut-off',
'clipboard-pen','bottle-wine','alarm-clock-off','shield-question-mark','list',
'monitor-pause','square-arrow-right','dome','badge-pound-sterling',
'bookmark-check','sliders-horizontal','wrench-off','square-dashed-bottom',
'a-arrow-up','clock-check','square-code','square-chevron-up','vibrate-off',
'face-grinning','zodiac-cancer','ratio','file-code','sliders-vertical',
'carton-off','credit-card-reader','square-chart-gantt','cassette-tape',
'battery-low','square-centerline-dashed-vertical',
'square-bottom-dashed-scissors','signpost','square-bookmark','calendar-arrow-up'
,'landmark','fish-symbol','trash-off','loader','bold','dice-2','file-type',
'clipboard-clock','beer','lectern','square-arrow-up-right','router',
'phone-incoming','binary','move-diagonal','square-arrow-right-exit',
'door-closed','square-arrow-right-enter','layout-template',
'square-arrow-out-up-right','square-arrow-out-up-left','monitor-off',
'bookmark-off','hand-heart','square-arrow-out-down-left','scan-qr-code',
'message-square-check','search-x','square-arrow-down-right',
'gamepad-directional','brain','monitor-up','square','sprout','key','clock-11',
'spray-can','ticket-plus','arrow-up-0-1','bell-electric','shield-keyhole',
'heading','book-open-check','panel-top-close','lasso-select','screen-share-off',
'caravan','speech','speaker','bus','sparkles','audio-lines-x',
'chart-no-axes-gantt','file-spreadsheet','sparkle','clipboard-list','spade',
'contact-round','file-play','keyboard-off','soup','file-badge','battery-warning'
,'mail-question-mark','arrow-down-from-line','briefcase','biohazard',
'rectangle-circle','braces','scale-3d','panel-top-bottom-dashed','mail-x',
'square-dashed-mouse-pointer','square-sparkles','lock-open','snowflake','pizza',
'list-indent-decrease','arrow-up-wide-narrow','snail','clock-5','smartphone-nfc'
,'rotate-ccw','align-horizontal-justify-center','chevrons-down','antenna',
'memory-stick','scan-eye','smartphone','square-check','heart-plus',
'door-closed-cog','map-pin-minus-inside','git-merge','gallery-vertical-end',
'square-dashed-plus','hand-coins','zodiac-capricorn','wifi-low','skull','clock',
'file-pen','git-compare-arrows','cloud-sun-rain',
'align-horizontal-justify-start','siren','signature','signal-zero',
'calendar-plus','signal-medium','arrow-down-z-a','bath','signal-low','unlink-2',
'sigma','shopping-cart-minus','folder-check','shuffle','book-key','ribbon',
'microwave','shrink','gallery-vertical','shrimp','hard-drive-download',
'square-dashed-text','map-pin-pen','move-up-left','shopping-cart-plus',
'folder-heart','orbit','shopping-bag','ship-wheel','arrow-up-a-z','shield-user',
'square-dashed-top-solid','shield-plus','shield-off','git-pull-request-create',
'swatch-book','receipt-cent','spool','folder-archive','folder-symlink','can',
'ban','message-square-x','paint-roller','shield-half','archive',
'shield-cog-corner','shield-cog','shield-check','circle-slash-2','shield-ban',
'cake','cloud-rain','chart-bar','shield','wrench','shell','gamepad','share',
'flag-triangle-right','shapes','settings-2','bell','settings','server-crash',
'music-3','chart-bar-big','user-check','proportions','server','plane',
'webhook-off','carrot','square-arrow-left','file-cog','circle-dashed',
'search-slash','search-code','dices','germ','squares-subtract','search','scroll'
,'split','list-sort-descending','screen-share','forklift','lightbulb',
'alarm-clock-minus','heart-x','eraser','square-sigma','school',
'bluetooth-connected','rotate-ccw-square','chart-no-axes-column','cannabis-off',
'folder-kanban','scan-search','mars-stroke','phone-off','messages-circle',
'scan-face','file-box','scan-box','paint-bucket','glass-water','scan-barcode',
'glasses','piggy-bank','scan','cuboid','cloud-off','check-check','activity',
'axe','plane-takeoff','pin-off','cloud-rain-wind','save-plus','gem','copy-x',
'file-axis-3d','radical','chart-column-decreasing','save-off','bug-play',
'align-vertical-distribute-start','file-braces','waves-arrow-up','tally-5',
'satellite-dish','sandwich','salad','circle-divide','sailboat','rows-2',
'ruler-dimension-line','life-buoy','external-link','rows-4','volume-2',
'battery-charging','russian-ruble','square-arrow-up-left','brick-wall-shield',
'footprints','route-off','building','route','fire-extinguisher',
'rotate-cw-fading-clock','tag-x','book-alert','link-2','astroid','bell-minus',
'image-up','closed-caption','drum','arrow-up-z-a','sun','rotate-3d',
'roller-coaster','file-key','database-arrow-down','robot-arm',
'scissors-line-dashed','layers','reply','replace-all','ticket-check','combine',
'repeat-off','repeat-2','mountain','mars','picture-in-picture-2','radio-off',
'flower-2','repeat-1','squares-intersect','remove-formatting','regex',
'keyboard-music','star-half','playing-cards-fan','code-xml','pencil-line',
'mails','brain-cog','tablet','refresh-cw','pi','trash','book-down','hdmi-port',
'trailer','case-upper','circle-fading-arrow-up','pilcrow-left','croissant',
'redo','circle-arrow-right','barcode','rectangle-vertical','rectangle-goggles',
'bed','git-merge-conflict','divide','grape','receipt-swiss-franc','party-popper'
,'file-chart-pie','receipt-russian-ruble','list-indent-increase','dice-6',
'receipt-japanese-yen','blender','receipt-euro','zap-off','square-check-big',
'rat','rainbow','octagon-pause','laptop-minimal','radio-receiver','radio',
'map-pin-minus','radiation','chart-spline','message-square-more','radar',
'chart-candlestick','quote','arrow-down-a-z','pyramid','puzzle',
'move-horizontal','file-sliders','projector','square-exclamation-point',
'cup-soda','printer-check','map-pin-plus','sword','power','pound-sterling',
'earth','slice','dice-3','milk','mouse-pointer-ban','crown','circle-slash',
'circle-star','rotate-cw-square','atom','package-x','bed-double',
'layout-dashboard','circle-dot','file-exclamation-point','hand-fist',
'message-circle-code','folder-git-2','message-square-code','plus','towel-rack',
'playing-cards','arrow-big-left-dash','play-off','dumbbell','play',
'plane-landing','houses','scale','pin','flashlight','panel-top-open','pill',
'mailbox','notebook','redo-2','pickaxe','square-menu','chevrons-left-right',
'monitor-smartphone','laptop','scan-line','clock-4','square-arrow-up',
'book-minus','file-question-mark','phone-forwarded','phone','save-pen',
'arrow-down-to-line','phi','refresh-ccw','venetian-mask','calendar-check-2',
'pencil-off','spline','banknote-x','git-pull-request-create-arrow','pen-off',
'circle-check','pen-line','hand','pc-case','paw-print','bed-single','parasol',
'timer-off','arrow-big-right-dash','calendar-minus','panels-left-bottom',
'panel-top','backpack','panel-right-open','panel-right-close',
'panel-left-right-dashed','panel-left-open','mic-signal','arrow-down-right',
'panel-left-dashed','letters','wifi-zero','eject','panel-bottom-close',
'panel-bottom','layout-grid-circles','image-off','panda','move-right',
'paintbrush-vertical','package-search','square-chevron-right','mail-search',
'package-open','bone-fracture','crop','package-2','package','origami','lambda',
'ampersand','ad','shopping-cart','align-vertical-justify-end','omega',
'alarm-smoke','dock','file-input','clock-8','hand-grab','cloud-cog','blend','hd'
,'radio-tower','list-tree','droplet','octagon-minus','eye','cloud-sync',
'square-dashed-x','banana','gpu','nut','notepad-text-dashed','circle-equal',
'face-slightly-frowning','notepad-text','library-big',
'file-chart-column-increasing','text-initial','arrow-up-right','network',
'leafy-green','message-square-dot','file-chart-line','columns-3-cog',
'nepali-rupee','navigation-2','minimize-2','navigation','music-2','cone',
'engine','file-image','move-up-right','palette','barrel','gallery-thumbnails',
'move-left','cpu','move-down-right','thumbs-down','merge','hamburger','move-3d',
'hat-glasses','code','mail','mouse-pointer','mouse-off','list-clock','carton',
'circle-arrow-out-down-left','kanban','bone','apple','rocking-chair','bot-off',
'flower','mop','moon','circle-arrow-out-up-left','message-square-plus',
'cable-car','arrow-down-left','square-activity','monitor-stop','cigarette-off',
'monitor-speaker','message-circle','circle-arrow-out-up-right','car-battery',
'monitor-play','fold-horizontal','shovel','calendar-1','cloud-moon',
'square-arrow-out-down-right','lock-keyhole','clock-plus','circle-euro',
'cloud-snow','anvil','arrow-big-up-dash','monitor-dot','monitor-cog',
'monitor-check','link-2-off','minus','list-chevrons-up-down','chevrons-down-up',
'clipboard-plus','circle-x','list-end','milestone','microscope','chevrons-right'
,'audio-lines-off','message-square-reply','corner-down-right','mic-vocal',
'summary','lamp-wall-down','mic','layout-arrow-down','ellipsis-vertical',
'globe-off','square-stop','arrow-up-1-0','align-horizontal-justify-end',
'scan-heart','align-vertical-distribute-end','heart-crack','airplay',
'message-square-warning','message-square-text','message-square-share',
'monitor-x','bell-check','database-minus','square-pen','message-square-heart',
'message-square-diff','dice-5','octagon','ticket','message-circle-heart',
'message-circle-dashed','briefcase-plus','bookmark','message-circle-check',
'utility-pole','maximize','chart-bar-decreasing','database-plus','calendar-sync'
,'funnel-plus','store','circle-arrow-down','notebook-pen','egg-fried',
'map-pin-x-inside','map-pin-x','corner-right-up','hand-platter','printer-3d',
'user-round-plus','panel-left-close','map-pin','pilcrow-right',
'user-round-minus','bell-off','mail-pen','mail-plus','mail-clock','mail-check',
'mail-badge','mouse-pointer-2-off','drone','slash','credit-card-x','aperture',
'arrow-right-left','circle-alert','vector-square','circle-gauge','log-in',
'check','text-search','arrow-down-to-dot','monitor-down','lock','chef-hat',
'calculator','locate-fixed','file-archive','signal-high','inbox',
'loader-pinwheel','loader-circle','image-play','align-horizontal-space-between',
'corner-right-down','calendar-check','database-zap','droplets','list-video',
'broom','bird','layout-list','file-search','lamp-ceiling','alarm-clock-plus',
'circle-dollar-sign','usb','house','receipt-pound-sterling','house-plug',
'list-collapse','id-card','mouse','minimize','list-chevrons-down-up',
'list-checks','galaxy','list-check','book-x','mirror-rectangular','link',
'line-style','line-squiggle','headphone-off','asterisk',
'line-dot-right-horizontal','octagon-x','languages','lighthouse',
'alarm-clock-check','guitar','calendar-range','beer-off','scooter',
'square-parking-off','notebook-text','arrow-right-to-line','clef-treble',
'tally-4','zodiac-taurus','layout-grid','door-open','flag-triangle-left',
'grid-3x3','file','layout-freeform','pocket-knife','book-copy','castle',
'car-front','clock-alert','reply-all','cloud-moon-rain','clipboard-type','lasso'
,'list-todo','printer-x','lamp-wall-up','list-start','lamp','a-large-small',
'keyboard','key-square','map-plus','kazakh-tenge','kayak','joystick',
'database-arrow-up','arrow-right-from-line','flame-kindling','square-power',
'iteration-cw','bring-to-front','iteration-ccw','inspection-panel','bell-plus',
'info','infinity','indian-rupee','folders','mail-warning','image-minus',
'id-card-lanyard','ice-cream-cone','bridge','chart-line','file-lock','cast',
'circle-fading-plus','clock-10','undo-dot','target','list-filter-plus',
'house-heart','drama','compass','baseline','martini','contrast','hospital',
'candy-off','heart-minus','book-check','highlighter','book-lock','helicopter',
'briefcase-medical','calendars','text-align-start','heart-off','hop-off',
'warehouse','sticky-notes','drafting-compass','save-all','heading-6','heading-5'
,'heading-3','heading-2','heading-1','fishing-rod','book-headphones',
'credit-card','haze','hard-hat','hard-drive-upload','shredder',
'panel-bottom-open','door-closed-package','handbag','credit-card-check',
'balloon','map-pin-plus-inside','bookmark-x','badge-question-mark','pen',
'hammer','candy-cane','grip','file-symlink','gamepad-2','grid-2x2-check',
'grid-2x2','globe-x','git-pull-request-draft','shield-minus','circle-off',
'dessert','eclipse','church','columns-3','cylinder','badge-japanese-yen',
'file-x','receipt-text','git-compare','git-commit-vertical',
'git-commit-horizontal','circle-ellipsis','file-output','disc-album',
'git-branch','arrow-down-0-1','captions','gift','ghost','philippine-peso',
'badge-alert','gauge','folder-pen','cross','gap-vertical','chevron-right',
'sticky-note-minus','square-arrow-down-left','share-2','fullscreen','fuel',
'folder-up','folder-search-2','folder-root','folder-open','chess-pawn',
'folder-minus','briefcase-business','folder-lock','message-circle-reply',
'folder-cog','triangle-right','folder-clock','folder','mop-sparkles','type',
'webhook','flashlight-off','align-horizontal-distribute-start','flag-off','fish'
,'pointer-off','turtle','camera','film','file-x-corner','git-pull-request',
'bluetooth-searching','arrow-up-to-line','squircle-dashed','clock-3',
'badge-percent','face-expressionless','file-up','file-type-corner',
'grid-2x2-plus','file-stack','box','file-search-corner','clock-1','file-heart',
'house-cog','space','file-minus-corner','file-minus','file-digit',
'corner-up-left','clock-6','zodiac-scorpio','key-round','headphones','tv',
'factory','face-neutral','rss','expand','at-sign','map-pin-check-inside',
'sticky-note-off','music','handshake','earth-lock','circle-user','copy-plus',
'droplet-off','virus-off','line-dot-left-horizontal','disc','diff',
'search-check','clipboard-check','columns-2','diamond-minus','clipboard',
'align-center-vertical','diameter','delete','club','cloud-fog','mosque',
'currency','map-pin-house','package-check','chevron-first','pencil','boxes',
'list-x','copyright','copyleft','corner-up-right','cookie','clock-arrow-left',
'container','contact','badge-indian-rupee','construction','redo-dot','component'
,'align-start-horizontal','chart-column-stacked','file-plus',
'git-pull-request-arrow','coins','decimals-arrow-right','bell-dot','folder-down'
,'cloud-drizzle','cloud-backup','align-horizontal-space-around',
'door-closed-locked','clock-9','diamond','blinds','clapperboard','circle-play',
'book-search','git-branch-minus','circle-dashed-check','recycle','mountain-snow'
,'luggage','chevrons-left-right-ellipsis','bot-message-square','phone-outgoing',
'smartphone-charging','chevron-left','train-track','cherry','chart-bar-stacked',
'sticky-note-plus','chart-no-axes-column-decreasing','chart-network',
'chart-column-big','chart-no-axes-combined','metronome',
'triangles-centerline-dashed-vertical','arrow-down-1-0','credit-card-minus',
'candy','arrow-left-right','lightbulb-off','panels-top-left','beef-off',
'locate-off','bug','test-tube','brick-wall','cooking-pot','boom-box','book-up',
'book-plus','laptop-minimal-check','mail-open','park','baggage-claim','variable'
,'arrow-right','archive-restore'},{if b then ah.GetAsset(am..'/1.png')else
'rbxassetid://136111683851629',if b then ah.GetAsset(am..'/2.png')else
'rbxassetid://135883070486325'},{[48]={{1,{24,24},{175,0}},{1,{24,24},{625,25}},
{1,{24,24},{750,350}},{2,{24,24},{25,125}},{1,{24,24},{200,750}},{1,{24,24},{575
,250}},{1,{24,24},{475,900}},{2,{24,24},{25,425}},{1,{24,24},{25,375}},{1,{24,24
},{650,50}},{1,{24,24},{450,475}},{1,{24,24},{25,425}},{1,{24,24},{25,975}},{1,{
24,24},{775,100}},{1,{24,24},{50,75}},{1,{24,24},{125,850}},{1,{24,24},{950,375}
},{1,{24,24},{750,550}},{1,{24,24},{300,75}},{1,{24,24},{75,350}},{1,{24,24},{
600,275}},{1,{24,24},{850,575}},{1,{24,24},{675,350}},{1,{24,24},{400,150}},{1,{
24,24},{525,975}},{1,{24,24},{25,400}},{1,{24,24},{500,475}},{2,{24,24},{150,50}
},{1,{24,24},{0,750}},{1,{24,24},{275,225}},{1,{24,24},{725,600}},{1,{24,24},{
250,625}},{1,{24,24},{400,900}},{1,{24,24},{850,325}},{1,{24,24},{925,550}},{1,{
24,24},{450,425}},{1,{24,24},{675,625}},{1,{24,24},{100,100}},{1,{24,24},{850,
150}},{2,{24,24},{0,250}},{1,{24,24},{300,150}},{2,{24,24},{375,150}},{1,{24,24}
,{150,575}},{1,{24,24},{900,275}},{1,{24,24},{50,675}},{1,{24,24},{50,875}},{1,{
24,24},{200,400}},{1,{24,24},{425,800}},{1,{24,24},{400,775}},{2,{24,24},{25,400
}},{1,{24,24},{400,925}},{1,{24,24},{50,375}},{1,{24,24},{300,350}},{1,{24,24},{
25,500}},{1,{24,24},{675,475}},{1,{24,24},{500,775}},{1,{24,24},{425,75}},{1,{24
,24},{850,75}},{1,{24,24},{275,375}},{1,{24,24},{950,750}},{1,{24,24},{925,800}}
,{2,{24,24},{75,50}},{1,{24,24},{625,925}},{2,{24,24},{450,75}},{1,{24,24},{950,
75}},{1,{24,24},{650,575}},{1,{24,24},{200,650}},{1,{24,24},{225,100}},{1,{24,24
},{375,500}},{1,{24,24},{800,850}},{1,{24,24},{625,650}},{1,{24,24},{750,700}},{
1,{24,24},{600,400}},{1,{24,24},{75,200}},{1,{24,24},{675,850}},{2,{24,24},{50,
225}},{1,{24,24},{75,475}},{2,{24,24},{450,100}},{1,{24,24},{450,775}},{2,{24,24
},{300,175}},{1,{24,24},{900,450}},{2,{24,24},{200,150}},{1,{24,24},{225,150}},{
1,{24,24},{25,550}},{1,{24,24},{100,75}},{1,{24,24},{225,600}},{1,{24,24},{425,
775}},{2,{24,24},{200,50}},{1,{24,24},{675,400}},{1,{24,24},{875,675}},{1,{24,24
},{650,275}},{1,{24,24},{125,675}},{1,{24,24},{125,125}},{2,{24,24},{175,300}},{
1,{24,24},{475,725}},{1,{24,24},{25,825}},{1,{24,24},{650,350}},{1,{24,24},{250,
725}},{1,{24,24},{675,575}},{1,{24,24},{450,300}},{1,{24,24},{850,475}},{1,{24,
24},{325,450}},{1,{24,24},{225,125}},{1,{24,24},{725,25}},{2,{24,24},{125,300}},
{1,{24,24},{25,250}},{1,{24,24},{50,425}},{1,{24,24},{350,825}},{1,{24,24},{450,
825}},{1,{24,24},{225,375}},{1,{24,24},{200,800}},{1,{24,24},{550,250}},{2,{24,
24},{150,200}},{1,{24,24},{25,950}},{1,{24,24},{100,575}},{1,{24,24},{75,550}},{
1,{24,24},{50,350}},{1,{24,24},{325,375}},{1,{24,24},{525,950}},{1,{24,24},{200,
0}},{1,{24,24},{525,450}},{1,{24,24},{375,325}},{1,{24,24},{600,700}},{1,{24,24}
,{500,75}},{1,{24,24},{525,100}},{1,{24,24},{175,225}},{1,{24,24},{950,775}},{1,
{24,24},{975,875}},{1,{24,24},{275,525}},{1,{24,24},{100,825}},{1,{24,24},{850,
300}},{1,{24,24},{75,300}},{1,{24,24},{475,550}},{2,{24,24},{125,100}},{1,{24,24
},{475,75}},{1,{24,24},{400,275}},{1,{24,24},{950,200}},{1,{24,24},{300,250}},{1
,{24,24},{825,150}},{1,{24,24},{75,150}},{2,{24,24},{225,75}},{1,{24,24},{675,
675}},{1,{24,24},{450,325}},{1,{24,24},{400,575}},{1,{24,24},{350,125}},{2,{24,
24},{125,225}},{1,{24,24},{150,625}},{1,{24,24},{225,825}},{1,{24,24},{325,525}}
,{2,{24,24},{425,25}},{1,{24,24},{650,750}},{1,{24,24},{475,750}},{1,{24,24},{0,
100}},{2,{24,24},{225,25}},{1,{24,24},{525,75}},{1,{24,24},{375,850}},{1,{24,24}
,{800,50}},{2,{24,24},{400,75}},{2,{24,24},{50,50}},{1,{24,24},{275,350}},{1,{24
,24},{450,875}},{2,{24,24},{0,300}},{1,{24,24},{300,275}},{1,{24,24},{50,500}},{
1,{24,24},{450,500}},{1,{24,24},{0,700}},{1,{24,24},{725,375}},{1,{24,24},{25,
450}},{1,{24,24},{50,625}},{1,{24,24},{675,700}},{1,{24,24},{0,350}},{1,{24,24},
{100,250}},{1,{24,24},{200,675}},{1,{24,24},{25,475}},{1,{24,24},{100,600}},{2,{
24,24},{175,250}},{1,{24,24},{950,0}},{2,{24,24},{300,150}},{1,{24,24},{250,75}}
,{1,{24,24},{100,200}},{1,{24,24},{50,125}},{1,{24,24},{175,875}},{1,{24,24},{
400,875}},{1,{24,24},{800,750}},{1,{24,24},{900,25}},{1,{24,24},{450,0}},{1,{24,
24},{25,100}},{1,{24,24},{425,400}},{1,{24,24},{475,100}},{1,{24,24},{800,425}},
{1,{24,24},{875,25}},{1,{24,24},{325,50}},{1,{24,24},{425,925}},{1,{24,24},{975,
350}},{1,{24,24},{300,475}},{1,{24,24},{150,800}},{1,{24,24},{325,225}},{1,{24,
24},{375,125}},{1,{24,24},{825,800}},{1,{24,24},{0,675}},{2,{24,24},{375,100}},{
1,{24,24},{175,425}},{1,{24,24},{125,525}},{1,{24,24},{900,825}},{1,{24,24},{950
,300}},{1,{24,24},{350,900}},{1,{24,24},{425,50}},{1,{24,24},{75,50}},{2,{24,24}
,{150,125}},{1,{24,24},{425,550}},{1,{24,24},{625,725}},{1,{24,24},{150,900}},{1
,{24,24},{275,550}},{1,{24,24},{50,325}},{1,{24,24},{275,875}},{1,{24,24},{825,0
}},{1,{24,24},{525,625}},{1,{24,24},{825,125}},{1,{24,24},{550,600}},{1,{24,24},
{250,875}},{1,{24,24},{775,450}},{2,{24,24},{450,125}},{2,{24,24},{475,100}},{1,
{24,24},{50,250}},{1,{24,24},{0,325}},{2,{24,24},{75,475}},{1,{24,24},{825,250}}
,{1,{24,24},{425,450}},{1,{24,24},{825,275}},{1,{24,24},{150,125}},{2,{24,24},{
275,125}},{1,{24,24},{700,375}},{2,{24,24},{175,375}},{2,{24,24},{50,0}},{1,{24,
24},{675,525}},{1,{24,24},{700,525}},{2,{24,24},{225,300}},{1,{24,24},{775,750}}
,{1,{24,24},{350,550}},{1,{24,24},{675,150}},{1,{24,24},{650,250}},{1,{24,24},{
150,600}},{1,{24,24},{125,100}},{2,{24,24},{225,325}},{1,{24,24},{825,850}},{1,{
24,24},{525,675}},{1,{24,24},{300,425}},{1,{24,24},{250,475}},{1,{24,24},{850,
450}},{2,{24,24},{250,300}},{2,{24,24},{100,350}},{1,{24,24},{875,975}},{2,{24,
24},{275,275}},{1,{24,24},{300,400}},{1,{24,24},{625,525}},{1,{24,24},{350,975}}
,{1,{24,24},{75,700}},{1,{24,24},{975,700}},{1,{24,24},{825,50}},{2,{24,24},{325
,100}},{1,{24,24},{50,575}},{2,{24,24},{350,175}},{1,{24,24},{250,650}},{1,{24,
24},{575,900}},{1,{24,24},{50,50}},{2,{24,24},{350,200}},{2,{24,24},{375,175}},{
1,{24,24},{725,650}},{2,{24,24},{275,250}},{1,{24,24},{600,925}},{1,{24,24},{550
,925}},{2,{24,24},{475,75}},{1,{24,24},{975,625}},{1,{24,24},{675,825}},{2,{24,
24},{100,425}},{2,{24,24},{125,400}},{2,{24,24},{175,350}},{1,{24,24},{125,825}}
,{1,{24,24},{50,475}},{1,{24,24},{925,650}},{2,{24,24},{150,375}},{1,{24,24},{
375,100}},{2,{24,24},{250,275}},{1,{24,24},{725,175}},{1,{24,24},{625,175}},{1,{
24,24},{600,575}},{1,{24,24},{425,725}},{2,{24,24},{125,150}},{1,{24,24},{350,
500}},{1,{24,24},{375,275}},{2,{24,24},{325,200}},{2,{24,24},{400,0}},{1,{24,24}
,{900,675}},{1,{24,24},{200,500}},{1,{24,24},{500,625}},{1,{24,24},{75,225}},{1,
{24,24},{525,150}},{1,{24,24},{150,950}},{2,{24,24},{425,100}},{1,{24,24},{575,
125}},{1,{24,24},{0,175}},{1,{24,24},{625,425}},{1,{24,24},{675,0}},{2,{24,24},{
400,150}},{1,{24,24},{75,325}},{2,{24,24},{100,0}},{2,{24,24},{25,475}},{2,{24,
24},{75,425}},{1,{24,24},{450,800}},{2,{24,24},{50,450}},{1,{24,24},{125,400}},{
2,{24,24},{125,375}},{2,{24,24},{100,400}},{1,{24,24},{500,150}},{1,{24,24},{600
,875}},{1,{24,24},{775,150}},{1,{24,24},{975,325}},{1,{24,24},{450,350}},{2,{24,
24},{225,275}},{1,{24,24},{700,250}},{1,{24,24},{875,425}},{1,{24,24},{550,275}}
,{1,{24,24},{25,200}},{1,{24,24},{150,450}},{1,{24,24},{550,0}},{2,{24,24},{200,
300}},{2,{24,24},{250,250}},{1,{24,24},{475,125}},{2,{24,24},{275,225}},{2,{24,
24},{300,200}},{1,{24,24},{400,725}},{2,{24,24},{325,175}},{1,{24,24},{225,625}}
,{1,{24,24},{825,625}},{1,{24,24},{600,250}},{1,{24,24},{750,850}},{2,{24,24},{
375,125}},{2,{24,24},{400,100}},{1,{24,24},{375,950}},{1,{24,24},{175,275}},{2,{
24,24},{425,75}},{1,{24,24},{275,775}},{1,{24,24},{675,500}},{1,{24,24},{50,950}
},{1,{24,24},{50,300}},{1,{24,24},{525,225}},{1,{24,24},{425,275}},{1,{24,24},{
650,850}},{2,{24,24},{0,475}},{2,{24,24},{275,175}},{1,{24,24},{650,475}},{2,{24
,24},{25,450}},{2,{24,24},{75,400}},{1,{24,24},{500,975}},{2,{24,24},{100,375}},
{2,{24,24},{50,425}},{1,{24,24},{525,925}},{1,{24,24},{150,50}},{2,{24,24},{125,
350}},{2,{24,24},{0,425}},{2,{24,24},{200,275}},{1,{24,24},{750,125}},{1,{24,24}
,{725,700}},{1,{24,24},{950,850}},{2,{24,24},{250,225}},{2,{24,24},{150,325}},{2
,{24,24},{125,0}},{2,{24,24},{50,25}},{1,{24,24},{25,525}},{1,{24,24},{550,375}}
,{2,{24,24},{275,200}},{1,{24,24},{25,350}},{1,{24,24},{75,975}},{1,{24,24},{325
,400}},{1,{24,24},{475,350}},{1,{24,24},{225,925}},{2,{24,24},{325,150}},{2,{24,
24},{175,25}},{2,{24,24},{425,50}},{1,{24,24},{850,250}},{1,{24,24},{750,0}},{1,
{24,24},{625,625}},{1,{24,24},{250,600}},{1,{24,24},{225,0}},{2,{24,24},{475,0}}
,{1,{24,24},{550,300}},{1,{24,24},{575,200}},{2,{24,24},{50,400}},{1,{24,24},{
450,975}},{1,{24,24},{225,275}},{1,{24,24},{800,500}},{1,{24,24},{225,700}},{1,{
24,24},{300,450}},{1,{24,24},{675,25}},{1,{24,24},{225,875}},{1,{24,24},{775,250
}},{2,{24,24},{250,50}},{1,{24,24},{325,600}},{2,{24,24},{150,300}},{1,{24,24},{
0,450}},{1,{24,24},{250,800}},{1,{24,24},{225,175}},{2,{24,24},{175,275}},{1,{24
,24},{450,625}},{1,{24,24},{500,125}},{1,{24,24},{875,75}},{1,{24,24},{100,650}}
,{1,{24,24},{175,175}},{1,{24,24},{0,150}},{1,{24,24},{250,275}},{1,{24,24},{600
,550}},{1,{24,24},{250,125}},{1,{24,24},{125,325}},{2,{24,24},{225,225}},{1,{24,
24},{900,875}},{1,{24,24},{50,525}},{1,{24,24},{500,350}},{1,{24,24},{325,175}},
{1,{24,24},{150,825}},{1,{24,24},{200,475}},{1,{24,24},{25,300}},{1,{24,24},{800
,400}},{1,{24,24},{275,0}},{1,{24,24},{150,975}},{1,{24,24},{475,325}},{2,{24,24
},{475,25}},{1,{24,24},{750,625}},{2,{24,24},{350,100}},{1,{24,24},{550,25}},{1,
{24,24},{550,225}},{2,{24,24},{325,125}},{1,{24,24},{275,650}},{1,{24,24},{175,
300}},{2,{24,24},{400,50}},{1,{24,24},{600,600}},{2,{24,24},{0,175}},{1,{24,24},
{650,875}},{1,{24,24},{775,525}},{1,{24,24},{925,575}},{1,{24,24},{825,400}},{2,
{24,24},{50,375}},{2,{24,24},{75,350}},{1,{24,24},{575,750}},{1,{24,24},{725,75}
},{1,{24,24},{650,0}},{1,{24,24},{475,50}},{1,{24,24},{575,0}},{1,{24,24},{800,
300}},{1,{24,24},{375,650}},{1,{24,24},{975,900}},{1,{24,24},{775,400}},{2,{24,
24},{200,225}},{1,{24,24},{225,25}},{1,{24,24},{950,825}},{2,{24,24},{225,200}},
{2,{24,24},{250,175}},{1,{24,24},{400,350}},{2,{24,24},{25,75}},{1,{24,24},{600,
975}},{2,{24,24},{275,150}},{1,{24,24},{25,725}},{1,{24,24},{550,400}},{2,{24,24
},{350,75}},{1,{24,24},{600,125}},{1,{24,24},{0,550}},{1,{24,24},{150,750}},{1,{
24,24},{300,50}},{1,{24,24},{350,450}},{1,{24,24},{600,325}},{2,{24,24},{375,50}
},{1,{24,24},{875,150}},{1,{24,24},{150,700}},{2,{24,24},{400,25}},{1,{24,24},{
200,450}},{1,{24,24},{100,450}},{2,{24,24},{425,0}},{2,{24,24},{0,400}},{1,{24,
24},{100,700}},{1,{24,24},{975,525}},{1,{24,24},{525,350}},{2,{24,24},{25,325}},
{1,{24,24},{725,250}},{1,{24,24},{200,150}},{2,{24,24},{375,75}},{2,{24,24},{75,
325}},{1,{24,24},{200,850}},{1,{24,24},{550,775}},{1,{24,24},{400,600}},{1,{24,
24},{0,625}},{1,{24,24},{350,625}},{1,{24,24},{200,775}},{2,{24,24},{150,400}},{
1,{24,24},{700,975}},{1,{24,24},{875,800}},{1,{24,24},{475,250}},{1,{24,24},{375
,475}},{1,{24,24},{500,950}},{2,{24,24},{100,300}},{1,{24,24},{925,625}},{1,{24,
24},{450,400}},{2,{24,24},{125,275}},{1,{24,24},{975,250}},{1,{24,24},{375,350}}
,{2,{24,24},{0,275}},{1,{24,24},{600,825}},{1,{24,24},{400,700}},{2,{24,24},{150
,250}},{1,{24,24},{500,200}},{2,{24,24},{200,200}},{2,{24,24},{225,175}},{1,{24,
24},{925,175}},{1,{24,24},{600,525}},{1,{24,24},{675,175}},{2,{24,24},{250,150}}
,{1,{24,24},{275,475}},{1,{24,24},{500,325}},{1,{24,24},{575,450}},{2,{24,24},{
125,25}},{1,{24,24},{975,650}},{1,{24,24},{850,425}},{2,{24,24},{350,50}},{1,{24
,24},{575,700}},{2,{24,24},{275,100}},{2,{24,24},{300,100}},{1,{24,24},{200,425}
},{2,{24,24},{375,25}},{1,{24,24},{0,525}},{1,{24,24},{75,425}},{1,{24,24},{75,
525}},{2,{24,24},{0,375}},{1,{24,24},{650,675}},{1,{24,24},{75,0}},{2,{24,24},{
50,325}},{1,{24,24},{250,575}},{1,{24,24},{725,200}},{1,{24,24},{350,850}},{1,{
24,24},{50,175}},{1,{24,24},{125,575}},{1,{24,24},{575,75}},{1,{24,24},{200,275}
},{1,{24,24},{550,725}},{1,{24,24},{125,550}},{1,{24,24},{550,425}},{1,{24,24},{
100,625}},{1,{24,24},{900,375}},{1,{24,24},{550,125}},{1,{24,24},{375,225}},{1,{
24,24},{850,25}},{1,{24,24},{950,875}},{1,{24,24},{175,100}},{1,{24,24},{850,125
}},{1,{24,24},{675,275}},{1,{24,24},{450,75}},{1,{24,24},{0,425}},{1,{24,24},{
300,500}},{1,{24,24},{800,475}},{1,{24,24},{200,700}},{2,{24,24},{175,200}},{2,{
24,24},{200,175}},{1,{24,24},{250,850}},{1,{24,24},{0,950}},{1,{24,24},{150,550}
},{1,{24,24},{500,400}},{2,{24,24},{225,150}},{2,{24,24},{250,125}},{2,{24,24},{
300,75}},{2,{24,24},{125,50}},{1,{24,24},{550,625}},{2,{24,24},{100,275}},{1,{24
,24},{475,275}},{1,{24,24},{375,25}},{2,{24,24},{350,25}},{1,{24,24},{750,400}},
{1,{24,24},{0,825}},{1,{24,24},{475,450}},{1,{24,24},{400,175}},{2,{24,24},{50,
300}},{1,{24,24},{375,700}},{1,{24,24},{125,300}},{1,{24,24},{575,100}},{2,{24,
24},{375,0}},{1,{24,24},{100,175}},{1,{24,24},{125,175}},{1,{24,24},{400,525}},{
2,{24,24},{225,125}},{2,{24,24},{75,275}},{2,{24,24},{475,50}},{1,{24,24},{825,
375}},{1,{24,24},{700,125}},{2,{24,24},{100,250}},{1,{24,24},{875,775}},{2,{24,
24},{450,0}},{2,{24,24},{300,50}},{2,{24,24},{125,250}},{1,{24,24},{525,175}},{1
,{24,24},{25,150}},{1,{24,24},{100,525}},{2,{24,24},{25,300}},{2,{24,24},{0,325}
},{1,{24,24},{0,225}},{1,{24,24},{150,525}},{1,{24,24},{350,225}},{2,{24,24},{
300,125}},{1,{24,24},{300,900}},{1,{24,24},{100,275}},{1,{24,24},{475,475}},{1,{
24,24},{725,550}},{2,{24,24},{75,250}},{2,{24,24},{100,225}},{2,{24,24},{325,25}
},{2,{24,24},{150,175}},{1,{24,24},{525,800}},{2,{24,24},{225,100}},{1,{24,24},{
50,275}},{2,{24,24},{200,125}},{2,{24,24},{250,75}},{2,{24,24},{275,50}},{2,{24,
24},{325,0}},{1,{24,24},{575,825}},{2,{24,24},{300,25}},{1,{24,24},{825,25}},{2,
{24,24},{25,275}},{1,{24,24},{925,525}},{2,{24,24},{50,250}},{1,{24,24},{850,950
}},{1,{24,24},{800,550}},{1,{24,24},{925,225}},{2,{24,24},{100,200}},{1,{24,24},
{175,75}},{1,{24,24},{625,850}},{1,{24,24},{400,475}},{2,{24,24},{150,150}},{2,{
24,24},{125,200}},{1,{24,24},{675,975}},{1,{24,24},{50,750}},{1,{24,24},{150,675
}},{1,{24,24},{200,25}},{1,{24,24},{600,800}},{1,{24,24},{825,175}},{2,{24,24},{
125,175}},{1,{24,24},{775,825}},{2,{24,24},{200,100}},{2,{24,24},{300,0}},{1,{24
,24},{775,325}},{1,{24,24},{625,975}},{1,{24,24},{425,975}},{2,{24,24},{75,200}}
,{1,{24,24},{300,325}},{1,{24,24},{775,625}},{1,{24,24},{650,500}},{1,{24,24},{
500,275}},{2,{24,24},{200,325}},{1,{24,24},{250,950}},{1,{24,24},{850,225}},{2,{
24,24},{225,50}},{1,{24,24},{75,600}},{2,{24,24},{250,25}},{1,{24,24},{75,575}},
{1,{24,24},{900,900}},{1,{24,24},{100,925}},{1,{24,24},{575,50}},{2,{24,24},{200
,75}},{1,{24,24},{900,975}},{2,{24,24},{275,0}},{1,{24,24},{0,0}},{1,{24,24},{
100,425}},{1,{24,24},{950,950}},{1,{24,24},{375,725}},{2,{24,24},{50,200}},{1,{
24,24},{500,725}},{2,{24,24},{125,125}},{2,{24,24},{100,150}},{1,{24,24},{100,
900}},{1,{24,24},{250,775}},{1,{24,24},{275,100}},{1,{24,24},{800,975}},{1,{24,
24},{0,875}},{2,{24,24},{250,0}},{1,{24,24},{350,75}},{1,{24,24},{800,75}},{1,{
24,24},{400,500}},{2,{24,24},{175,75}},{1,{24,24},{875,875}},{2,{24,24},{0,225}}
,{1,{24,24},{325,700}},{1,{24,24},{450,50}},{2,{24,24},{25,200}},{1,{24,24},{575
,975}},{2,{24,24},{50,175}},{1,{24,24},{425,325}},{2,{24,24},{100,125}},{1,{24,
24},{650,775}},{1,{24,24},{375,150}},{1,{24,24},{600,625}},{1,{24,24},{0,275}},{
1,{24,24},{550,50}},{1,{24,24},{825,925}},{1,{24,24},{375,825}},{1,{24,24},{350,
300}},{2,{24,24},{150,75}},{2,{24,24},{200,25}},{1,{24,24},{650,375}},{2,{24,24}
,{0,200}},{1,{24,24},{975,475}},{1,{24,24},{775,300}},{1,{24,24},{925,775}},{1,{
24,24},{0,850}},{1,{24,24},{100,25}},{1,{24,24},{300,750}},{1,{24,24},{425,425}}
,{1,{24,24},{900,250}},{1,{24,24},{325,250}},{2,{24,24},{75,125}},{2,{24,24},{
175,0}},{1,{24,24},{650,200}},{2,{24,24},{125,75}},{1,{24,24},{925,500}},{1,{24,
24},{725,800}},{1,{24,24},{700,0}},{2,{24,24},{450,25}},{1,{24,24},{950,100}},{2
,{24,24},{25,150}},{2,{24,24},{75,100}},{1,{24,24},{425,950}},{1,{24,24},{600,
475}},{1,{24,24},{525,375}},{1,{24,24},{600,75}},{1,{24,24},{50,0}},{2,{24,24},{
150,25}},{1,{24,24},{750,950}},{1,{24,24},{125,75}},{1,{24,24},{800,225}},{2,{24
,24},{100,100}},{2,{24,24},{0,150}},{2,{24,24},{50,100}},{1,{24,24},{450,100}},{
2,{24,24},{75,75}},{1,{24,24},{725,775}},{1,{24,24},{650,25}},{2,{24,24},{100,75
}},{2,{24,24},{100,50}},{1,{24,24},{300,825}},{1,{24,24},{375,400}},{1,{24,24},{
400,300}},{1,{24,24},{950,400}},{2,{24,24},{0,125}},{2,{24,24},{25,100}},{1,{24,
24},{925,600}},{1,{24,24},{150,775}},{1,{24,24},{275,200}},{2,{24,24},{100,25}},
{2,{24,24},{75,25}},{1,{24,24},{75,375}},{2,{24,24},{175,175}},{1,{24,24},{900,
475}},{1,{24,24},{450,950}},{1,{24,24},{800,375}},{2,{24,24},{25,50}},{2,{24,24}
,{75,0}},{2,{24,24},{0,50}},{1,{24,24},{200,375}},{1,{24,24},{750,175}},{1,{24,
24},{825,200}},{1,{24,24},{525,425}},{1,{24,24},{850,925}},{1,{24,24},{900,50}},
{1,{24,24},{200,975}},{2,{24,24},{200,350}},{1,{24,24},{250,750}},{2,{24,24},{0,
0}},{1,{24,24},{25,275}},{1,{24,24},{75,825}},{1,{24,24},{400,225}},{1,{24,24},{
475,375}},{1,{24,24},{275,675}},{1,{24,24},{650,300}},{1,{24,24},{200,350}},{1,{
24,24},{625,100}},{1,{24,24},{925,925}},{1,{24,24},{925,975}},{2,{24,24},{25,0}}
,{1,{24,24},{275,750}},{1,{24,24},{200,900}},{1,{24,24},{475,25}},{1,{24,24},{
975,925}},{1,{24,24},{600,450}},{1,{24,24},{800,100}},{1,{24,24},{300,725}},{1,{
24,24},{925,950}},{1,{24,24},{150,200}},{1,{24,24},{425,25}},{1,{24,24},{75,125}
},{1,{24,24},{900,950}},{1,{24,24},{975,425}},{1,{24,24},{950,925}},{1,{24,24},{
850,975}},{1,{24,24},{875,950}},{1,{24,24},{375,525}},{1,{24,24},{800,450}},{1,{
24,24},{0,375}},{1,{24,24},{825,650}},{1,{24,24},{900,600}},{1,{24,24},{900,925}
},{1,{24,24},{775,700}},{1,{24,24},{825,575}},{2,{24,24},{75,225}},{1,{24,24},{
925,875}},{1,{24,24},{725,150}},{1,{24,24},{250,325}},{1,{24,24},{975,825}},{1,{
24,24},{350,250}},{1,{24,24},{875,900}},{1,{24,24},{925,850}},{1,{24,24},{625,
950}},{1,{24,24},{75,900}},{1,{24,24},{775,975}},{1,{24,24},{100,300}},{1,{24,24
},{700,700}},{2,{24,24},{175,50}},{1,{24,24},{850,900}},{1,{24,24},{625,750}},{1
,{24,24},{975,75}},{1,{24,24},{925,825}},{1,{24,24},{950,800}},{1,{24,24},{275,
175}},{1,{24,24},{975,775}},{1,{24,24},{150,250}},{1,{24,24},{375,425}},{1,{24,
24},{750,975}},{1,{24,24},{300,575}},{1,{24,24},{775,950}},{1,{24,24},{325,825}}
,{1,{24,24},{825,900}},{1,{24,24},{725,875}},{1,{24,24},{550,525}},{1,{24,24},{
325,25}},{1,{24,24},{850,875}},{1,{24,24},{475,825}},{1,{24,24},{375,75}},{1,{24
,24},{725,975}},{1,{24,24},{775,925}},{1,{24,24},{800,900}},{1,{24,24},{500,900}
},{1,{24,24},{500,550}},{1,{24,24},{925,200}},{1,{24,24},{850,850}},{1,{24,24},{
875,825}},{1,{24,24},{900,800}},{1,{24,24},{250,975}},{1,{24,24},{75,625}},{1,{
24,24},{50,450}},{1,{24,24},{100,0}},{1,{24,24},{825,700}},{1,{24,24},{550,550}}
,{1,{24,24},{225,950}},{1,{24,24},{975,675}},{1,{24,24},{450,375}},{1,{24,24},{
375,0}},{1,{24,24},{300,200}},{1,{24,24},{800,775}},{2,{24,24},{75,450}},{1,{24,
24},{850,825}},{1,{24,24},{25,0}},{1,{24,24},{275,450}},{1,{24,24},{900,775}},{1
,{24,24},{925,750}},{2,{24,24},{0,450}},{1,{24,24},{100,750}},{2,{24,24},{325,
225}},{1,{24,24},{975,400}},{1,{24,24},{350,525}},{1,{24,24},{775,800}},{1,{24,
24},{425,175}},{1,{24,24},{50,725}},{1,{24,24},{750,900}},{1,{24,24},{300,300}},
{1,{24,24},{200,200}},{1,{24,24},{775,875}},{1,{24,24},{825,825}},{1,{24,24},{
975,600}},{1,{24,24},{850,800}},{1,{24,24},{175,375}},{1,{24,24},{475,575}},{1,{
24,24},{125,775}},{2,{24,24},{275,75}},{1,{24,24},{475,625}},{1,{24,24},{50,400}
},{1,{24,24},{25,775}},{1,{24,24},{450,450}},{1,{24,24},{225,475}},{1,{24,24},{
300,125}},{1,{24,24},{725,350}},{1,{24,24},{925,725}},{1,{24,24},{775,650}},{1,{
24,24},{625,675}},{1,{24,24},{400,50}},{1,{24,24},{275,925}},{1,{24,24},{650,975
}},{1,{24,24},{325,500}},{1,{24,24},{675,950}},{1,{24,24},{800,275}},{1,{24,24},
{700,925}},{1,{24,24},{725,900}},{1,{24,24},{250,925}},{1,{24,24},{250,250}},{1,
{24,24},{875,125}},{1,{24,24},{775,850}},{1,{24,24},{575,875}},{1,{24,24},{475,
675}},{1,{24,24},{675,800}},{1,{24,24},{850,775}},{1,{24,24},{325,625}},{1,{24,
24},{400,125}},{1,{24,24},{875,325}},{1,{24,24},{875,925}},{1,{24,24},{925,700}}
,{1,{24,24},{775,275}},{1,{24,24},{650,75}},{1,{24,24},{950,675}},{2,{24,24},{25
,250}},{1,{24,24},{200,100}},{1,{24,24},{225,200}},{1,{24,24},{950,575}},{1,{24,
24},{325,675}},{1,{24,24},{75,400}},{1,{24,24},{750,525}},{1,{24,24},{350,700}},
{1,{24,24},{875,600}},{1,{24,24},{500,100}},{1,{24,24},{800,800}},{1,{24,24},{
825,775}},{1,{24,24},{375,175}},{1,{24,24},{850,750}},{1,{24,24},{75,250}},{1,{
24,24},{325,300}},{1,{24,24},{600,300}},{1,{24,24},{875,725}},{1,{24,24},{175,
525}},{1,{24,24},{900,700}},{1,{24,24},{725,50}},{1,{24,24},{825,75}},{1,{24,24}
,{725,325}},{1,{24,24},{950,650}},{1,{24,24},{650,225}},{1,{24,24},{125,275}},{1
,{24,24},{825,300}},{1,{24,24},{25,225}},{1,{24,24},{175,350}},{1,{24,24},{350,
100}},{1,{24,24},{700,675}},{1,{24,24},{500,25}},{1,{24,24},{800,650}},{1,{24,24
},{775,500}},{1,{24,24},{750,375}},{1,{24,24},{800,875}},{1,{24,24},{975,800}},{
1,{24,24},{325,775}},{1,{24,24},{650,925}},{1,{24,24},{825,500}},{1,{24,24},{900
,200}},{1,{24,24},{300,25}},{1,{24,24},{675,900}},{1,{24,24},{525,200}},{1,{24,
24},{725,850}},{1,{24,24},{950,475}},{1,{24,24},{150,0}},{1,{24,24},{450,200}},{
1,{24,24},{50,150}},{1,{24,24},{875,275}},{1,{24,24},{675,775}},{1,{24,24},{700,
875}},{1,{24,24},{700,950}},{1,{24,24},{125,875}},{1,{24,24},{400,425}},{1,{24,
24},{550,575}},{1,{24,24},{775,200}},{1,{24,24},{400,550}},{1,{24,24},{775,900}}
,{1,{24,24},{950,50}},{2,{24,24},{300,250}},{2,{24,24},{400,125}},{1,{24,24},{
875,700}},{1,{24,24},{200,525}},{1,{24,24},{850,50}},{1,{24,24},{900,75}},{1,{24
,24},{550,200}},{1,{24,24},{100,50}},{1,{24,24},{950,625}},{1,{24,24},{600,950}}
,{1,{24,24},{650,900}},{1,{24,24},{450,125}},{1,{24,24},{675,875}},{1,{24,24},{
125,150}},{1,{24,24},{275,125}},{1,{24,24},{700,850}},{2,{24,24},{175,225}},{1,{
24,24},{750,800}},{1,{24,24},{575,950}},{1,{24,24},{525,400}},{1,{24,24},{775,
775}},{1,{24,24},{150,325}},{1,{24,24},{675,725}},{1,{24,24},{625,550}},{1,{24,
24},{825,725}},{1,{24,24},{375,575}},{1,{24,24},{850,700}},{1,{24,24},{700,300}}
,{1,{24,24},{750,925}},{1,{24,24},{475,650}},{1,{24,24},{875,350}},{1,{24,24},{
550,975}},{1,{24,24},{300,625}},{1,{24,24},{775,475}},{1,{24,24},{625,900}},{1,{
24,24},{700,825}},{1,{24,24},{150,150}},{1,{24,24},{800,725}},{1,{24,24},{725,
950}},{1,{24,24},{850,675}},{1,{24,24},{875,650}},{1,{24,24},{675,300}},{2,{24,
24},{50,75}},{1,{24,24},{950,425}},{1,{24,24},{650,950}},{1,{24,24},{575,350}},{
1,{24,24},{925,25}},{1,{24,24},{175,400}},{1,{24,24},{150,225}},{1,{24,24},{925,
250}},{1,{24,24},{500,750}},{1,{24,24},{975,550}},{1,{24,24},{100,125}},{1,{24,
24},{575,925}},{1,{24,24},{550,950}},{1,{24,24},{600,900}},{1,{24,24},{625,75}},
{1,{24,24},{625,875}},{1,{24,24},{275,275}},{1,{24,24},{600,150}},{1,{24,24},{25
,575}},{1,{24,24},{750,775}},{2,{24,24},{50,475}},{1,{24,24},{700,800}},{1,{24,
24},{300,650}},{1,{24,24},{750,750}},{1,{24,24},{925,0}},{1,{24,24},{800,700}},{
1,{24,24},{850,650}},{1,{24,24},{100,325}},{1,{24,24},{825,675}},{1,{24,24},{950
,550}},{1,{24,24},{725,500}},{1,{24,24},{125,475}},{2,{24,24},{25,375}},{1,{24,
24},{750,600}},{1,{24,24},{875,625}},{1,{24,24},{750,575}},{2,{24,24},{175,325}}
,{1,{24,24},{450,150}},{1,{24,24},{800,825}},{1,{24,24},{325,550}},{1,{24,24},{
475,200}},{1,{24,24},{700,775}},{1,{24,24},{725,750}},{1,{24,24},{750,75}},{1,{
24,24},{100,850}},{1,{24,24},{975,850}},{1,{24,24},{650,825}},{1,{24,24},{800,
675}},{1,{24,24},{675,925}},{1,{24,24},{700,400}},{1,{24,24},{850,625}},{1,{24,
24},{725,225}},{1,{24,24},{500,575}},{1,{24,24},{0,75}},{1,{24,24},{75,925}},{1,
{24,24},{400,450}},{1,{24,24},{800,950}},{1,{24,24},{975,500}},{1,{24,24},{150,
300}},{1,{24,24},{975,450}},{1,{24,24},{375,250}},{1,{24,24},{75,500}},{1,{24,24
},{250,675}},{1,{24,24},{550,900}},{1,{24,24},{225,900}},{1,{24,24},{575,725}},{
1,{24,24},{875,300}},{1,{24,24},{650,800}},{1,{24,24},{625,250}},{1,{24,24},{700
,750}},{1,{24,24},{525,725}},{1,{24,24},{600,375}},{1,{24,24},{725,725}},{1,{24,
24},{575,400}},{1,{24,24},{375,925}},{1,{24,24},{475,975}},{1,{24,24},{675,125}}
,{1,{24,24},{650,100}},{1,{24,24},{225,400}},{1,{24,24},{25,25}},{1,{24,24},{350
,0}},{1,{24,24},{775,550}},{1,{24,24},{900,425}},{1,{24,24},{625,125}},{1,{24,24
},{850,600}},{1,{24,24},{175,775}},{1,{24,24},{475,300}},{1,{24,24},{675,200}},{
1,{24,24},{550,800}},{1,{24,24},{600,25}},{1,{24,24},{900,550}},{1,{24,24},{525,
25}},{1,{24,24},{125,50}},{1,{24,24},{575,300}},{2,{24,24},{350,150}},{2,{24,24}
,{25,175}},{1,{24,24},{475,950}},{1,{24,24},{500,925}},{1,{24,24},{525,900}},{1,
{24,24},{450,225}},{1,{24,24},{550,875}},{1,{24,24},{750,675}},{1,{24,24},{625,
800}},{1,{24,24},{575,500}},{1,{24,24},{275,575}},{1,{24,24},{700,725}},{2,{24,
24},{225,250}},{1,{24,24},{250,150}},{1,{24,24},{575,850}},{1,{24,24},{950,700}}
,{1,{24,24},{350,175}},{1,{24,24},{750,200}},{1,{24,24},{825,600}},{1,{24,24},{
425,125}},{1,{24,24},{800,625}},{1,{24,24},{175,725}},{1,{24,24},{900,525}},{2,{
24,24},{200,0}},{1,{24,24},{400,75}},{1,{24,24},{275,800}},{1,{24,24},{175,150}}
,{1,{24,24},{200,225}},{1,{24,24},{350,675}},{1,{24,24},{175,550}},{1,{24,24},{
25,800}},{1,{24,24},{275,50}},{2,{24,24},{0,100}},{1,{24,24},{475,925}},{1,{24,
24},{525,875}},{1,{24,24},{100,775}},{1,{24,24},{525,275}},{1,{24,24},{625,775}}
,{1,{24,24},{950,525}},{1,{24,24},{125,925}},{1,{24,24},{725,675}},{1,{24,24},{
800,600}},{2,{24,24},{100,175}},{1,{24,24},{125,625}},{1,{24,24},{850,550}},{1,{
24,24},{875,525}},{1,{24,24},{625,575}},{1,{24,24},{200,925}},{1,{24,24},{425,
875}},{1,{24,24},{525,825}},{1,{24,24},{700,225}},{1,{24,24},{900,500}},{1,{24,
24},{825,975}},{1,{24,24},{925,475}},{1,{24,24},{950,450}},{1,{24,24},{750,300}}
,{1,{24,24},{950,900}},{1,{24,24},{625,700}},{1,{24,24},{350,400}},{1,{24,24},{
925,375}},{1,{24,24},{675,450}},{1,{24,24},{425,100}},{2,{24,24},{50,125}},{1,{
24,24},{400,975}},{1,{24,24},{500,800}},{2,{24,24},{250,100}},{1,{24,24},{250,
225}},{1,{24,24},{500,500}},{2,{24,24},{50,275}},{1,{24,24},{325,275}},{1,{24,24
},{275,400}},{1,{24,24},{350,950}},{1,{24,24},{800,0}},{1,{24,24},{500,875}},{1,
{24,24},{0,650}},{1,{24,24},{350,50}},{1,{24,24},{600,775}},{1,{24,24},{650,725}
},{1,{24,24},{400,25}},{1,{24,24},{800,175}},{1,{24,24},{600,225}},{1,{24,24},{
325,650}},{1,{24,24},{800,575}},{1,{24,24},{425,850}},{1,{24,24},{475,400}},{1,{
24,24},{825,550}},{1,{24,24},{875,225}},{1,{24,24},{775,50}},{1,{24,24},{875,500
}},{1,{24,24},{225,225}},{1,{24,24},{925,450}},{2,{24,24},{425,125}},{1,{24,24},
{725,925}},{1,{24,24},{375,975}},{1,{24,24},{400,950}},{1,{24,24},{900,350}},{1,
{24,24},{400,650}},{1,{24,24},{500,850}},{1,{24,24},{450,900}},{1,{24,24},{525,
600}},{1,{24,24},{575,775}},{1,{24,24},{250,375}},{1,{24,24},{300,850}},{1,{24,
24},{600,750}},{1,{24,24},{0,600}},{1,{24,24},{650,700}},{1,{24,24},{50,200}},{1
,{24,24},{700,650}},{1,{24,24},{725,625}},{1,{24,24},{950,275}},{1,{24,24},{625,
275}},{1,{24,24},{775,575}},{1,{24,24},{825,875}},{1,{24,24},{650,150}},{1,{24,
24},{850,500}},{1,{24,24},{425,700}},{2,{24,24},{150,0}},{1,{24,24},{925,425}},{
1,{24,24},{975,375}},{1,{24,24},{750,100}},{1,{24,24},{825,750}},{1,{24,24},{0,
800}},{1,{24,24},{525,650}},{1,{24,24},{500,700}},{1,{24,24},{700,100}},{1,{24,
24},{600,100}},{1,{24,24},{550,150}},{1,{24,24},{875,550}},{1,{24,24},{125,200}}
,{1,{24,24},{575,675}},{1,{24,24},{0,400}},{1,{24,24},{975,100}},{1,{24,24},{375
,300}},{1,{24,24},{225,650}},{1,{24,24},{925,75}},{1,{24,24},{775,375}},{1,{24,
24},{350,575}},{1,{24,24},{450,700}},{1,{24,24},{500,825}},{2,{24,24},{175,150}}
,{1,{24,24},{600,725}},{1,{24,24},{250,0}},{1,{24,24},{700,625}},{1,{24,24},{850
,0}},{1,{24,24},{675,650}},{1,{24,24},{800,525}},{1,{24,24},{600,425}},{1,{24,24
},{775,675}},{1,{24,24},{875,450}},{1,{24,24},{800,125}},{1,{24,24},{700,575}},{
1,{24,24},{925,400}},{1,{24,24},{700,425}},{1,{24,24},{325,900}},{1,{24,24},{550
,825}},{1,{24,24},{450,850}},{1,{24,24},{975,750}},{1,{24,24},{400,250}},{1,{24,
24},{950,250}},{1,{24,24},{375,675}},{1,{24,24},{600,850}},{1,{24,24},{550,175}}
,{1,{24,24},{900,750}},{1,{24,24},{100,375}},{1,{24,24},{750,150}},{1,{24,24},{
650,650}},{1,{24,24},{525,775}},{1,{24,24},{875,575}},{1,{24,24},{200,75}},{1,{
24,24},{725,575}},{1,{24,24},{450,925}},{2,{24,24},{75,375}},{1,{24,24},{150,400
}},{1,{24,24},{900,400}},{1,{24,24},{700,900}},{1,{24,24},{400,0}},{1,{24,24},{
700,275}},{1,{24,24},{300,975}},{1,{24,24},{625,50}},{1,{24,24},{325,950}},{1,{
24,24},{775,225}},{1,{24,24},{350,925}},{1,{24,24},{375,900}},{1,{24,24},{425,0}
},{1,{24,24},{525,750}},{2,{24,24},{175,125}},{1,{24,24},{200,50}},{1,{24,24},{
525,50}},{1,{24,24},{650,625}},{1,{24,24},{675,600}},{1,{24,24},{275,75}},{1,{24
,24},{825,450}},{1,{24,24},{875,400}},{1,{24,24},{925,350}},{1,{24,24},{950,325}
},{1,{24,24},{750,425}},{1,{24,24},{250,25}},{1,{24,24},{975,300}},{1,{24,24},{
650,425}},{2,{24,24},{300,225}},{1,{24,24},{625,225}},{1,{24,24},{375,875}},{1,{
24,24},{300,950}},{1,{24,24},{925,150}},{1,{24,24},{425,600}},{1,{24,24},{400,
850}},{1,{24,24},{900,325}},{1,{24,24},{475,775}},{1,{24,24},{600,650}},{1,{24,
24},{950,725}},{1,{24,24},{800,325}},{1,{24,24},{650,600}},{1,{24,24},{475,0}},{
1,{24,24},{775,25}},{1,{24,24},{725,525}},{1,{24,24},{550,700}},{1,{24,24},{750,
500}},{1,{24,24},{675,375}},{1,{24,24},{175,25}},{1,{24,24},{0,50}},{1,{24,24},{
975,575}},{1,{24,24},{75,100}},{1,{24,24},{825,425}},{1,{24,24},{25,75}},{1,{24,
24},{525,300}},{1,{24,24},{125,750}},{1,{24,24},{450,275}},{1,{24,24},{900,100}}
,{1,{24,24},{75,650}},{1,{24,24},{250,200}},{1,{24,24},{525,475}},{1,{24,24},{
475,875}},{1,{24,24},{625,475}},{1,{24,24},{75,750}},{1,{24,24},{925,325}},{1,{
24,24},{175,675}},{1,{24,24},{500,250}},{1,{24,24},{975,725}},{1,{24,24},{125,
250}},{1,{24,24},{375,600}},{1,{24,24},{975,275}},{1,{24,24},{300,925}},{1,{24,
24},{325,350}},{1,{24,24},{50,800}},{1,{24,24},{275,950}},{1,{24,24},{625,450}},
{1,{24,24},{550,325}},{2,{24,24},{75,175}},{1,{24,24},{0,300}},{1,{24,24},{525,
700}},{1,{24,24},{750,325}},{1,{24,24},{375,775}},{1,{24,24},{500,375}},{1,{24,
24},{200,550}},{1,{24,24},{550,675}},{1,{24,24},{625,600}},{1,{24,24},{500,675}}
,{1,{24,24},{575,650}},{1,{24,24},{750,475}},{1,{24,24},{775,0}},{1,{24,24},{525
,325}},{1,{24,24},{150,725}},{1,{24,24},{850,375}},{1,{24,24},{425,825}},{1,{24,
24},{325,75}},{1,{24,24},{425,525}},{1,{24,24},{925,300}},{1,{24,24},{175,600}},
{1,{24,24},{225,975}},{2,{24,24},{175,100}},{1,{24,24},{825,325}},{1,{24,24},{0,
975}},{1,{24,24},{325,875}},{1,{24,24},{575,425}},{1,{24,24},{325,425}},{1,{24,
24},{725,400}},{1,{24,24},{450,750}},{1,{24,24},{575,625}},{1,{24,24},{125,950}}
,{1,{24,24},{400,200}},{1,{24,24},{100,550}},{1,{24,24},{900,150}},{1,{24,24},{
450,25}},{1,{24,24},{175,50}},{1,{24,24},{550,850}},{1,{24,24},{100,400}},{1,{24
,24},{675,250}},{1,{24,24},{725,475}},{1,{24,24},{775,425}},{1,{24,24},{50,600}}
,{1,{24,24},{250,900}},{1,{24,24},{350,200}},{1,{24,24},{0,250}},{1,{24,24},{900
,725}},{1,{24,24},{900,300}},{1,{24,24},{225,425}},{1,{24,24},{925,275}},{1,{24,
24},{500,650}},{1,{24,24},{25,625}},{1,{24,24},{600,0}},{1,{24,24},{975,225}},{1
,{24,24},{625,300}},{1,{24,24},{950,600}},{1,{24,24},{225,325}},{1,{24,24},{675,
75}},{1,{24,24},{750,875}},{1,{24,24},{350,750}},{1,{24,24},{225,500}},{1,{24,24
},{300,375}},{1,{24,24},{575,175}},{1,{24,24},{25,175}},{1,{24,24},{150,100}},{1
,{24,24},{300,875}},{1,{24,24},{325,850}},{1,{24,24},{375,800}},{1,{24,24},{300,
775}},{1,{24,24},{450,725}},{1,{24,24},{150,925}},{1,{24,24},{475,175}},{1,{24,
24},{50,650}},{1,{24,24},{450,250}},{1,{24,24},{975,125}},{1,{24,24},{575,600}},
{1,{24,24},{650,525}},{1,{24,24},{325,325}},{1,{24,24},{100,225}},{1,{24,24},{
200,950}},{1,{24,24},{350,425}},{1,{24,24},{725,450}},{2,{24,24},{0,75}},{1,{24,
24},{575,475}},{1,{24,24},{700,475}},{1,{24,24},{100,950}},{1,{24,24},{575,275}}
,{1,{24,24},{475,500}},{1,{24,24},{825,950}},{1,{24,24},{175,125}},{1,{24,24},{
125,25}},{1,{24,24},{625,825}},{1,{24,24},{150,25}},{1,{24,24},{225,775}},{1,{24
,24},{50,25}},{1,{24,24},{950,225}},{1,{24,24},{975,200}},{1,{24,24},{175,975}},
{1,{24,24},{850,350}},{1,{24,24},{275,150}},{1,{24,24},{425,375}},{1,{24,24},{
800,925}},{1,{24,24},{350,800}},{1,{24,24},{400,750}},{1,{24,24},{800,25}},{1,{
24,24},{850,400}},{2,{24,24},{275,25}},{1,{24,24},{700,450}},{1,{24,24},{725,425
}},{1,{24,24},{200,325}},{1,{24,24},{175,325}},{1,{24,24},{800,350}},{2,{24,24},
{250,200}},{1,{24,24},{975,175}},{1,{24,24},{100,500}},{1,{24,24},{400,400}},{1,
{24,24},{375,200}},{1,{24,24},{575,375}},{2,{24,24},{25,25}},{1,{24,24},{150,500
}},{1,{24,24},{400,825}},{1,{24,24},{700,150}},{1,{24,24},{375,750}},{1,{24,24},
{350,775}},{1,{24,24},{250,525}},{1,{24,24},{800,200}},{1,{24,24},{875,475}},{2,
{24,24},{100,325}},{1,{24,24},{275,975}},{1,{24,24},{325,800}},{1,{24,24},{325,
975}},{2,{24,24},{150,275}},{1,{24,24},{175,250}},{1,{24,24},{875,250}},{1,{24,
24},{850,275}},{1,{24,24},{950,175}},{1,{24,24},{975,150}},{1,{24,24},{125,975}}
,{1,{24,24},{550,650}},{1,{24,24},{125,700}},{1,{24,24},{850,725}},{1,{24,24},{
25,750}},{1,{24,24},{0,200}},{1,{24,24},{275,25}},{1,{24,24},{175,475}},{2,{24,
24},{125,325}},{1,{24,24},{225,450}},{1,{24,24},{275,825}},{1,{24,24},{175,450}}
,{2,{24,24},{25,225}},{1,{24,24},{225,50}},{1,{24,24},{275,900}},{1,{24,24},{300
,800}},{1,{24,24},{150,475}},{1,{24,24},{250,300}},{1,{24,24},{450,650}},{1,{24,
24},{700,175}},{1,{24,24},{725,825}},{1,{24,24},{225,800}},{1,{24,24},{500,600}}
,{1,{24,24},{525,575}},{1,{24,24},{400,625}},{1,{24,24},{50,100}},{1,{24,24},{
275,500}},{1,{24,24},{125,425}},{1,{24,24},{325,475}},{1,{24,24},{50,775}},{1,{
24,24},{600,500}},{1,{24,24},{75,450}},{1,{24,24},{325,125}},{1,{24,24},{875,200
}},{1,{24,24},{675,225}},{1,{24,24},{650,400}},{1,{24,24},{75,25}},{1,{24,24},{
425,250}},{2,{24,24},{50,350}},{1,{24,24},{625,400}},{1,{24,24},{850,525}},{1,{
24,24},{700,325}},{1,{24,24},{100,975}},{1,{24,24},{500,525}},{1,{24,24},{400,
800}},{1,{24,24},{475,700}},{1,{24,24},{175,900}},{1,{24,24},{200,875}},{1,{24,
24},{500,450}},{1,{24,24},{225,850}},{1,{24,24},{350,150}},{1,{24,24},{425,750}}
,{1,{24,24},{250,825}},{1,{24,24},{325,750}},{1,{24,24},{350,725}},{1,{24,24},{
300,700}},{1,{24,24},{200,125}},{1,{24,24},{400,675}},{1,{24,24},{875,375}},{1,{
24,24},{450,600}},{1,{24,24},{475,600}},{1,{24,24},{25,50}},{1,{24,24},{50,925}}
,{1,{24,24},{425,150}},{1,{24,24},{325,100}},{1,{24,24},{900,575}},{1,{24,24},{
875,850}},{1,{24,24},{350,875}},{1,{24,24},{250,50}},{1,{24,24},{275,425}},{2,{
24,24},{50,150}},{2,{24,24},{100,450}},{1,{24,24},{900,175}},{1,{24,24},{300,525
}},{1,{24,24},{0,900}},{1,{24,24},{175,800}},{1,{24,24},{275,625}},{1,{24,24},{
950,125}},{1,{24,24},{475,850}},{1,{24,24},{300,175}},{1,{24,24},{250,350}},{1,{
24,24},{575,25}},{1,{24,24},{400,325}},{1,{24,24},{750,650}},{1,{24,24},{700,50}
},{1,{24,24},{25,675}},{1,{24,24},{325,725}},{1,{24,24},{650,450}},{1,{24,24},{
825,525}},{1,{24,24},{550,500}},{1,{24,24},{675,425}},{1,{24,24},{525,525}},{1,{
24,24},{0,25}},{1,{24,24},{700,350}},{1,{24,24},{800,250}},{1,{24,24},{275,850}}
,{1,{24,24},{850,200}},{1,{24,24},{875,175}},{1,{24,24},{925,125}},{1,{24,24},{
500,300}},{1,{24,24},{300,0}},{1,{24,24},{875,50}},{1,{24,24},{900,850}},{1,{24,
24},{50,975}},{1,{24,24},{150,375}},{1,{24,24},{75,950}},{1,{24,24},{125,900}},{
1,{24,24},{150,275}},{1,{24,24},{150,875}},{1,{24,24},{175,850}},{1,{24,24},{200
,825}},{1,{24,24},{775,175}},{1,{24,24},{775,350}},{1,{24,24},{450,575}},{1,{24,
24},{525,500}},{1,{24,24},{550,475}},{1,{24,24},{300,225}},{1,{24,24},{475,150}}
,{1,{24,24},{75,800}},{1,{24,24},{275,325}},{1,{24,24},{250,425}},{1,{24,24},{
675,50}},{2,{24,24},{325,75}},{2,{24,24},{225,0}},{1,{24,24},{950,150}},{1,{24,
24},{725,300}},{1,{24,24},{175,650}},{1,{24,24},{75,675}},{1,{24,24},{300,100}},
{1,{24,24},{175,950}},{1,{24,24},{650,125}},{1,{24,24},{850,175}},{1,{24,24},{
125,450}},{1,{24,24},{175,825}},{1,{24,24},{325,150}},{1,{24,24},{925,100}},{1,{
24,24},{125,350}},{1,{24,24},{975,50}},{1,{24,24},{225,300}},{1,{24,24},{275,300
}},{2,{24,24},{150,100}},{1,{24,24},{150,850}},{1,{24,24},{900,125}},{2,{24,24},
{450,50}},{2,{24,24},{0,25}},{1,{24,24},{200,625}},{1,{24,24},{950,500}},{1,{24,
24},{350,650}},{1,{24,24},{375,625}},{1,{24,24},{425,575}},{1,{24,24},{450,550}}
,{1,{24,24},{475,525}},{1,{24,24},{50,850}},{1,{24,24},{225,250}},{1,{24,24},{0,
775}},{1,{24,24},{550,450}},{1,{24,24},{625,375}},{1,{24,24},{675,325}},{1,{24,
24},{900,650}},{1,{24,24},{325,925}},{1,{24,24},{350,475}},{1,{24,24},{750,250}}
,{1,{24,24},{125,650}},{1,{24,24},{175,200}},{1,{24,24},{450,675}},{1,{24,24},{
200,300}},{1,{24,24},{350,25}},{1,{24,24},{950,350}},{1,{24,24},{975,25}},{1,{24
,24},{150,425}},{1,{24,24},{100,875}},{1,{24,24},{550,350}},{1,{24,24},{350,600}
},{1,{24,24},{300,675}},{1,{24,24},{225,750}},{1,{24,24},{450,525}},{1,{24,24},{
650,325}},{1,{24,24},{900,625}},{1,{24,24},{175,500}},{1,{24,24},{200,600}},{1,{
24,24},{725,125}},{1,{24,24},{250,400}},{1,{24,24},{175,575}},{1,{24,24},{575,
225}},{1,{24,24},{75,275}},{1,{24,24},{300,600}},{1,{24,24},{775,600}},{1,{24,24
},{875,100}},{1,{24,24},{925,50}},{1,{24,24},{950,25}},{1,{24,24},{350,325}},{1,
{24,24},{900,0}},{1,{24,24},{650,175}},{1,{24,24},{975,0}},{1,{24,24},{100,150}}
,{1,{24,24},{0,575}},{1,{24,24},{50,900}},{1,{24,24},{75,875}},{1,{24,24},{700,
600}},{1,{24,24},{250,100}},{1,{24,24},{225,725}},{1,{24,24},{75,850}},{1,{24,24
},{750,50}},{1,{24,24},{250,700}},{1,{24,24},{525,125}},{1,{24,24},{975,950}},{1
,{24,24},{875,750}},{1,{24,24},{775,725}},{1,{24,24},{600,350}},{1,{24,24},{625,
325}},{1,{24,24},{850,100}},{1,{24,24},{0,925}},{1,{24,24},{25,900}},{1,{24,24},
{125,800}},{1,{24,24},{25,600}},{1,{24,24},{175,750}},{1,{24,24},{275,250}},{1,{
24,24},{200,725}},{1,{24,24},{575,575}},{1,{24,24},{425,500}},{2,{24,24},{0,350}
},{1,{24,24},{500,425}},{1,{24,24},{800,150}},{1,{24,24},{750,450}},{2,{24,24},{
25,350}},{2,{24,24},{150,350}},{1,{24,24},{825,100}},{1,{24,24},{0,125}},{1,{24,
24},{25,875}},{1,{24,24},{100,800}},{1,{24,24},{425,900}},{2,{24,24},{150,225}},
{1,{24,24},{225,350}},{1,{24,24},{225,675}},{1,{24,24},{325,575}},{1,{24,24},{
625,350}},{1,{24,24},{100,350}},{1,{24,24},{325,0}},{1,{24,24},{925,900}},{1,{24
,24},{575,150}},{1,{24,24},{25,325}},{1,{24,24},{125,725}},{1,{24,24},{425,475}}
,{1,{24,24},{475,425}},{1,{24,24},{275,700}},{1,{24,24},{575,325}},{1,{24,24},{0
,500}},{1,{24,24},{700,200}},{1,{24,24},{700,25}},{1,{24,24},{175,700}},{1,{24,
24},{750,275}},{1,{24,24},{925,675}},{1,{24,24},{50,825}},{1,{24,24},{25,850}},{
1,{24,24},{275,600}},{1,{24,24},{225,550}},{1,{24,24},{500,225}},{2,{24,24},{125
,425}},{1,{24,24},{825,225}},{1,{24,24},{275,725}},{2,{24,24},{75,300}},{1,{24,
24},{875,0}},{1,{24,24},{75,775}},{1,{24,24},{675,750}},{1,{24,24},{300,550}},{1
,{24,24},{150,175}},{1,{24,24},{625,500}},{1,{24,24},{950,975}},{1,{24,24},{675,
550}},{1,{24,24},{725,275}},{1,{24,24},{775,75}},{1,{24,24},{475,225}},{1,{24,24
},{525,250}},{1,{24,24},{100,725}},{2,{24,24},{350,125}},{1,{24,24},{425,650}},{
1,{24,24},{625,200}},{1,{24,24},{725,100}},{1,{24,24},{750,725}},{1,{24,24},{250
,450}},{1,{24,24},{225,525}},{1,{24,24},{150,650}},{1,{24,24},{725,0}},{1,{24,24
},{125,0}},{1,{24,24},{175,625}},{1,{24,24},{225,575}},{1,{24,24},{375,375}},{1,
{24,24},{0,725}},{1,{24,24},{700,500}},{1,{24,24},{600,200}},{1,{24,24},{575,550
}},{1,{24,24},{700,550}},{1,{24,24},{600,50}},{1,{24,24},{825,475}},{1,{24,24},{
525,0}},{1,{24,24},{575,525}},{1,{24,24},{400,375}},{1,{24,24},{425,350}},{1,{24
,24},{200,575}},{1,{24,24},{625,150}},{1,{24,24},{350,375}},{1,{24,24},{675,100}
},{1,{24,24},{700,75}},{1,{24,24},{125,225}},{1,{24,24},{750,25}},{1,{24,24},{
525,850}},{1,{24,24},{50,700}},{1,{24,24},{25,125}},{1,{24,24},{550,75}},{1,{24,
24},{775,125}},{1,{24,24},{750,225}},{1,{24,24},{250,500}},{1,{24,24},{250,550}}
,{1,{24,24},{250,175}},{1,{24,24},{375,550}},{1,{24,24},{25,700}},{1,{24,24},{
125,600}},{1,{24,24},{75,75}},{1,{24,24},{375,450}},{1,{24,24},{425,300}},{1,{24
,24},{75,725}},{1,{24,24},{200,250}},{1,{24,24},{350,350}},{1,{24,24},{25,650}},
{1,{24,24},{500,0}},{1,{24,24},{25,925}},{1,{24,24},{500,175}},{1,{24,24},{575,
800}},{1,{24,24},{650,550}},{1,{24,24},{175,925}},{1,{24,24},{425,225}},{1,{24,
24},{125,375}},{1,{24,24},{550,750}},{1,{24,24},{750,825}},{1,{24,24},{550,100}}
,{2,{24,24},{350,0}},{1,{24,24},{125,500}},{1,{24,24},{50,550}},{1,{24,24},{975,
975}},{1,{24,24},{425,200}},{1,{24,24},{450,175}},{1,{24,24},{625,0}},{1,{24,24}
,{350,275}},{1,{24,24},{825,350}},{2,{24,24},{325,50}},{1,{24,24},{75,175}},{1,{
24,24},{100,675}},{1,{24,24},{100,475}},{1,{24,24},{50,225}},{1,{24,24},{525,550
}},{1,{24,24},{600,675}},{1,{24,24},{375,50}},{1,{24,24},{425,675}},{1,{24,24},{
500,50}},{2,{24,24},{75,150}},{1,{24,24},{325,200}},{1,{24,24},{600,175}},{1,{24
,24},{150,350}},{1,{24,24},{400,100}},{1,{24,24},{0,475}},{1,{24,24},{425,625}},
{1,{24,24},{900,225}},{1,{24,24},{475,800}},{1,{24,24},{200,175}},{2,{24,24},{
200,250}},{1,{24,24},{225,75}},{1,{24,24},{150,75}}}}}local d,e,f,g,h=c[1],c[2],
c[3],{['align-vertical-distribute-center']=57372,['chevron-down']=57695,[
'list-restart']=58320,['table-cells-split']=58966,gavel=58113,['dna-off']=57915,
['refresh-ccw-dot']=58661,venus=59123,bean=57493,['circle-question-mark']=57752,
['folder-code']=58065,bolt=57531,heater=58200,feather=57976,[
'align-horizontal-distribute-center']=57362,['grip-vertical']=58157,[
'pill-bottle']=58591,['person-standing']=58571,['badge-swiss-franc']=57467,[
'between-horizontal-end']=57510,['file-braces-corner']=57985,['rotate-cw']=58689
,['house-plus']=58214,['bus-front']=57603,['shield-ellipsis']=58768,[
'between-vertical-end']=57512,['globe-lock']=58142,tags=58977,['concierge-bell']
=57838,['bookmark-minus']=57563,['plant-pot']=58599,['file-down']=57998,[
'picture-in-picture']=58584,['messages-square']=58417,scissors=58730,[
'file-check-corner']=57991,['phone-call']=58575,anchor=57384,['hand-helping']=
58168,['text-wrap']=59001,birdhouse=57520,['wifi-off']=59170,['cloud-alert']=
57802,['message-square']=58399,['cloud-download']=57806,['folder-plus']=58081,[
'cctv-off']=57660,['notebook-dot']=58498,['mirror-round']=58435,['user-round']=
59096,pointer=58611,['between-horizontal-start']=57511,['chevrons-up-down']=
57709,brush=57593,['message-circle-more']=58392,parentheses=58553,['book-up-2']=
57558,flame=58047,['chevrons-up']=57708,['square-dashed']=58866,[
'square-mouse-pointer']=58887,superscript=58956,signal=58796,['wifi-cog']=59167,
hexagon=58202,['navigation-2-off']=58490,['eye-off']=57964,[
'arrows-up-from-line']=57438,['file-code-corner']=57994,[
'square-centerline-dashed-horizontal']=58856,['panels-right-bottom']=58548,
scaling=58717,hash=58177,['arrow-left-from-line']=57418,ship=58778,[
'ticket-percent']=59012,['calendar-clock']=57616,x=59182,['non-binary']=58496,
voicemail=59133,presentation=58618,['tree-palm']=59047,badge=57452,[
'captions-off']=57642,['align-vertical-justify-center']=57375,download=57927,[
'mouse-right']=58467,['text-align-justify-start']=59208,['lens-convex']=58286,[
'shrimp-off']=58791,focus=58056,['diamond-percent']=57899,['arrow-big-up']=57402
,['volume-x']=59139,['mouse-pointer-click']=58466,['face-slightly-smiling-plus']
=57971,['hard-drive']=58173,['grid-2x2-x']=58152,['package-minus']=58518,cloud=
57801,pipette=58594,['corner-left-down']=57857,['badge-cent']=57454,[
'cloud-lightning']=57810,['user-round-pen']=59103,['arrow-left-to-line']=57420,[
'book-open-text']=57552,['monitor-cloud']=58438,['parking-meter']=58555,cat=
57658,['heart-handshake']=58194,dam=57881,trees=59049,ham=58160,['circle-pause']
=57745,['chess-king']=57690,['bean-off']=57494,['clef-alto']=57764,[
'separator-horizontal']=58747,ambulance=57380,['globe-code']=58141,citrus=57762,
['phone-missed']=58578,['calendar-off']=57623,['chart-column']=57668,[
'battery-medium']=57489,['square-minus']=58886,['star-check']=58925,[
'decimals-arrow-left']=57892,['folder-output']=58079,menu=58384,[
'bangladeshi-taka']=57475,['image-down']=58222,terminal=58988,[
'building-complex-plus']=57601,['circle-dot-dashed']=57734,medal=58380,[
'cake-slice']=57607,['git-graph']=58128,armchair=57395,tickets=59016,['qr-code']
=58627,copy=57847,goal=58145,['book-bookmark']=57539,['trending-down']=59050,[
'creative-commons']=57864,['layers-arrow-down']=58269,['ev-charger']=57958,[
'user-star']=59109,road=58677,nfc=58495,['align-center-horizontal']=57358,[
'text-align-justify-end']=59207,car=57643,['notebook-tabs']=58500,ear=57938,
videotape=59129,['sun-moon']=58952,['chart-scatter']=57682,podium=58610,toolbox=
59026,calendar=57609,['calendar-cog']=57617,['gallery-horizontal']=58102,[
'clipboard-x']=57778,['list-sort-ascending']=58321,['book-open']=57550,[
'circle-pile']=57747,['rectangle-ellipsis']=58652,['badge-plus']=57463,[
'badge-info']=57459,['file-headphone']=58000,['bow-arrow']=57572,[
'clipboard-pen-line']=57775,['user-round-key']=59101,['folder-search']=58083,[
'utensils-crossed']=59114,['arrow-up']=57425,['arrow-up-from-dot']=57430,[
'align-vertical-justify-start']=57377,['layers-minus']=58271,pause=58557,shrub=
58793,flag=58043,['biceps-flexed']=57514,['align-horizontal-distribute-end']=
57363,donut=57920,['calendar-plus-2']=57625,['move-vertical']=58483,[
'file-pen-line']=58011,['badge-russian-ruble']=57466,radius=58637,pilcrow=58587,
['corner-left-up']=57858,['georgian-lari']=58115,cable=57604,['book-user']=57559
,['square-arrow-down']=58839,['circle-plus']=57749,view=59130,cctv=57659,[
'circle-arrow-left']=57716,['square-off']=58888,['octagon-alert']=58507,[
'panel-bottom-dashed']=58531,['book-a']=57536,['align-end-vertical']=57361,[
'thumbs-up']=59007,globe=58139,rabbit=58629,['layers-plus']=58272,[
'door-stairwell']=57925,['banknote-arrow-down']=57477,['message-square-off']=
58408,['dice-4']=57904,['message-circle-x']=58398,['folder-x']=58089,[
'message-circle-warning']=58397,map=58358,move=58470,['zoom-out']=59200,[
'zoom-in']=59199,['arrow-up-left']=57432,award=57447,['zodiac-virgo']=59198,[
'layout-panel-top']=58280,['file-check']=57990,['list-music']=58317,[
'arrow-down-wide-narrow']=57415,['unfold-horizontal']=59077,['lens-concave']=
58285,['zodiac-pisces']=59194,stone=58942,motorbike=58456,['music-4']=58487,[
'wind-arrow-up']=59209,['shield-x']=58777,['file-volume']=58031,['disc-3']=57911
,['file-signal']=58019,['columns-4']=57832,['archive-x']=57394,['zodiac-libra']=
59192,['square-dashed-kanban']=58869,['mouse-pointer-2']=58463,['clock-arrow-up'
]=57796,['clock-fading']=57798,['pencil-sparkles']=58568,['zodiac-leo']=59191,
vegan=59121,['star-plus']=58929,['zodiac-gemini']=59190,['clef-bass']=57765,[
'message-circle-plus']=58394,popsicle=58614,['credit-card-plus']=57868,[
'square-chevron-left']=58862,['fast-forward']=57974,['user-pen']=59094,[
'chess-knight']=57691,['wifi-pen']=59171,files=58034,['send-to-back']=58746,[
'alarm-clock']=57352,['zodiac-aries']=59187,['zodiac-aquarius']=59186,receipt=
58641,wifi=59166,['shopping-basket']=58783,send=58744,['x-line-top']=59183,[
'solar-panel']=58819,['shelving-unit']=58761,worm=59179,workflow=59178,[
'wine-off']=59177,['germ-off']=58117,['brush-cleaning']=57594,['skip-back']=
58805,wine=59176,['book-audio']=57538,['wind-arrow-down']=59175,['file-scan']=
58016,cupcake=57878,['midi-port']=58427,['message-square-dashed']=58402,[
'tic-tac-toe']=59008,euro=57957,['chevrons-left']=57703,['wifi-sync']=59172,
umbrella=59071,['skip-forward']=58806,['clipboard-copy']=57770,['map-pin-off']=
58366,['arrow-up-from-line']=57431,['circle-chevron-up']=57728,magnet=58343,[
'wifi-high']=59168,['circle-small']=57755,['align-vertical-space-between']=57379
,['lamp-desk']=58253,['circle-arrow-up']=57722,zap=59184,beaker=57492,['sun-dim'
]=58950,whistle=59164,['wheat-off']=59163,paintbrush=58525,wheat=59162,broccoli=
57590,['weight-tilde']=59161,weight=59160,['chevron-up']=57700,[
'send-horizontal']=58745,['flask-conical-off']=58052,['pen-tool']=58563,[
'database-check']=57886,['webcam-off']=59157,form=58093,['pencil-ruler']=58567,
dna=57914,['arrow-big-down-dash']=57397,['chart-area']=57661,['bug-off']=57597,
webcam=59156,waypoints=59155,['card-sim']=57648,['waves-vertical']=59154,[
'waves-ladder']=59153,['map-pin-search']=58370,['waves-horizontal']=59152,[
'eye-dashed']=57963,save=58709,ellipse=57947,['spell-check']=58827,[
'waves-arrow-down']=59150,watch=59149,popcorn=58613,blocks=57525,[
'washing-machine']=59148,['layer-arrow-up']=58266,microchip=58424,heart=58192,[
'badge-minus']=57461,['cloud-sun']=57817,circle=57713,['shield-alert']=58763,[
'wand-sparkles']=59146,utensils=59113,['map-minus']=58359,wallpaper=59144,[
'wallet-minimal']=59143,['separator-vertical']=58748,['wallet-cards']=59142,
wallet=59141,['scan-square']=58727,ampersands=57382,vote=59140,['user-search']=
59107,['volume-off']=59138,fence=57977,['rows-3']=58697,['square-user-round']=
58914,['volume-1']=59136,volume=59135,sunrise=58954,strikethrough=58946,[
'calendar-days']=57618,['folder-bookmark']=58061,volleyball=59134,[
'banknote-arrow-up']=57478,['layout-arrow-right']=58274,['clock-arrow-right']=
57795,['dollar-sign']=57918,['message-square-quote']=58410,virus=59131,tag=58974
,video=59127,['list-minus']=58316,['cloud-hail']=57809,['package-plus']=58520,[
'eye-closed']=57962,['app-window-mac']=57390,vibrate=59125,ellipsis=57948,[
'copy-check']=57848,['venus-and-mars']=59124,satellite=58706,['bookmark-plus']=
57565,pentagon=58569,['folder-key']=58074,coffee=57826,['circle-power']=57751,
logs=58340,hourglass=58208,['tickets-plane']=59017,['folder-git']=58069,[
'vector-polygon']=59119,bomb=57532,['layers-2']=58268,['battery-full']=57487,
vault=59118,['line-dot-bottom-vertical']=58295,['chart-gantt']=57673,[
'folder-tree']=58087,command=57834,['badge-dollar-sign']=57456,[
'align-start-vertical']=57371,['briefcase-conveyor-belt']=57586,[
'message-circle-question-mark']=58395,['badge-x']=57469,['bluetooth-off']=57528,
van=59116,['square-square']=58907,cannabis=57639,['equal-approximately-not']=
57953,book=57535,['grip-horizontal']=58156,['circle-minus']=57741,[
'audio-waveform']=57446,['moon-star']=58452,['arrow-down-narrow-wide']=57410,[
'maximize-2']=58379,['database-backup']=57885,wand=59145,['receipt-turkish-lira'
]=58650,['users-round']=59112,['calendar-minus-2']=57622,['copy-minus']=57849,
users=59111,['folder-input']=58072,['book-image']=57546,['user-x']=59110,[
'mouse-left']=58460,['tag-plus']=58975,shirt=58781,percent=58570,['server-off']=
58752,['move-up']=58480,['user-round-x']=59106,['user-round-search']=59105,[
'plug-2']=58606,crosshair=57874,['chess-rook']=57694,brackets=57576,[
'calendar-heart']=57620,['list-ordered']=58318,['image-plus']=58226,['star-x']=
58930,['mic-off']=58421,['user-round-group']=59100,['arrow-big-left']=57398,[
'square-split-horizontal']=58905,['user-round-cog']=59099,['user-round-check']=
59098,clover=57822,['sun-snow']=58953,sofa=58818,['user-round-arrow-left']=59097
,computer=57837,['funnel-x']=58100,['user-minus']=59093,['clock-2']=57784,[
'calendar-fold']=57619,['fish-off']=58039,baby=57450,['database-x']=57890,[
'fold-vertical']=58058,['user-lock']=59092,hop=58204,['face-angry']=57965,[
'user-key']=59091,cigarette=57711,['calendar-chevrons-right']=57615,[
'user-group']=59090,['user-cog']=59089,['diamond-plus']=57900,['server-cog']=
58750,['file-chart-column']=57986,['triangle-dashed']=59055,[
'git-pull-request-closed']=58133,['badge-check']=57455,user=59087,['usb-c-port']
=59086,['layers-arrow-up']=58270,['plug-zap']=58607,['heading-4']=58186,[
'chess-queen']=57693,['graduation-cap']=58147,['grid-3x2']=58153,[
'zodiac-sagittarius']=59195,['square-dashed-x-corner']=58875,[
'square-dashed-bottom-code']=58868,['clock-7']=57789,['ethernet-port']=57956,[
'scan-text']=58728,upload=59084,['shower-head']=58788,['equal-not']=57954,unplug
=59083,['move-down']=58474,['clock-arrow-down']=57793,['ticket-slash']=59014,
ruler=58700,locate=58331,unlink=59081,['circle-user-round']=57759,university=
59080,ungroup=59079,['list-filter']=58312,['map-pin-check']=58361,['egg-off']=
57945,['unfold-vertical']=59078,cog=57827,dog=57917,['ice-cream-bowl']=58217,
swords=58961,spotlight=58834,['panel-right-dashed']=58540,['undo-2']=59075,[
'paper-bag']=58550,['truck-electric']=59061,undo=59074,['check-line']=57686,
underline=59073,bubbles=57595,bot=57568,['chart-bar-increasing']=57665,[
'umbrella-off']=59072,['playing-card']=58602,['air-vent']=57350,['type-outline']
=59070,dot=57926,['flask-round']=58053,mouth=58468,['armenian-dram']=59201,[
'clipboard-paste']=57773,['chevron-last']=57697,['book-heart']=57545,paperclip=
58551,['circle-parking']=57743,['globe-check']=58140,['cloud-check']=57804,[
'panel-left']=58533,['circle-chevron-right']=57727,['case-lower']=57652,fan=
57973,['squares-unite']=58919,['arrow-down-up']=57414,['git-fork']=58127,forward
=58094,['brain-circuit']=57578,['between-vertical-start']=57513,database=57882,[
'panel-right']=58538,['fingerprint-pattern']=58036,turntable=59064,[
'turkish-lira']=59063,['log-out']=58339,['git-branch-plus']=58122,[
'clipboard-minus']=57772,['file-text']=58025,['tube-lotion']=59062,truck=59060,
trophy=59059,['table-rows-split']=58970,['milk-off']=58430,['tv-minimal']=59067,
['cloud-upload']=57820,banknote=57476,['triangles-centerline-dashed-horizontal']
=59057,['message-circle-dashed-check']=58390,drumstick=57936,['folder-closed']=
58064,['calendar-search']=57627,['triangle-alert']=59054,[
'line-dot-top-vertical']=58298,['bell-ring']=57509,['circle-chevron-left']=57726
,triangle=59053,['arrow-down']=57404,['arrow-up-down']=57429,['folder-dot']=
58067,['tree-deciduous']=59046,['trending-up']=59051,['whole-word']=59165,
monitor=58436,['disc-2']=57910,['trending-up-down']=59052,['square-asterisk']=
58853,['user-shield']=59108,transgender=59043,['tv-minimal-play']=59068,[
'circle-stop']=57757,['align-vertical-space-around']=57378,['chess-bishop']=
57689,['train-front-tunnel']=59040,['train-front']=59039,['arrow-big-down']=
57396,['circle-parking-off']=57744,['calendar-x-2']=57630,['user-plus']=59095,[
'move-diagonal-2']=58473,bandage=57474,['gallery-horizontal-end']=58103,[
'panel-top-dashed']=58545,['traffic-cone']=59037,tractor=59036,['tram-front']=
59042,['tower-control']=59034,plug=58605,['touchpad-off']=59032,['audio-lines']=
57443,touchpad=59031,torus=59030,tornado=59029,['toothbrush-sparkles']=59028,
rocket=58680,toothbrush=59027,['ear-off']=57939,['tool-case']=59025,[
'save-check']=58711,toilet=59024,['squares-exclude']=58916,printer=58619,[
'megaphone-off']=58382,['toggle-left']=59022,['arrow-big-right']=57400,section=
58743,['file-clock']=57992,['timer-reset']=59021,['toy-brick']=59035,[
'square-chevron-down']=58861,['dice-1']=57901,drill=57930,['app-window']=57389,[
'robot-vacuum']=58679,['hand-metal']=58169,timer=59019,['spell-check-2']=58828,
timeline=59018,['ticket-x']=59015,['list-plus']=58319,['sport-shoe']=58833,[
'rotate-ccw-key']=58687,['ticket-minus']=59011,['chart-pie']=57681,replace=58671
,['message-circle-off']=58393,['copy-slash']=57851,wind=59174,['move-down-left']
=58475,['layout-panel-left']=58279,['thermometer-sun']=59005,['circle-percent']=
57746,['thermometer-snowflake']=59004,['circle-arrow-out-down-right']=57718,[
'square-x']=58915,italic=58236,['chart-column-increasing']=57671,thermometer=
59003,['step-forward']=58932,theater=59002,['a-arrow-down']=57344,[
'broom-sparkles']=57592,sticker=58934,['lock-keyhole-open']=58336,['text-quote']
=58999,newspaper=58494,['text-cursor-input']=58997,['text-cursor']=58996,[
'heart-pulse']=58198,import=58230,['badge-turkish-lira']=57468,[
'square-terminal']=58911,['file-music']=58008,['text-align-justify-center']=
59206,beef=57498,faucet=57975,['file-user']=58029,['text-align-justify']=58994,[
'square-radical']=58899,['text-align-end']=58993,['image-upscale']=58228,[
'book-type']=57556,['text-align-center']=58992,['signpost-big']=58803,[
'test-tubes']=58991,cloudy=57821,['test-tube-diagonal']=58990,['rugby-ball']=
59205,['brick-wall-fire']=57581,['navigation-off']=58491,['arrow-left']=57417,[
'car-taxi-front']=57646,['square-scissors']=58901,['mouth-off']=58469,[
'chevrons-right-left']=57707,tent=58986,telescope=58985,['house-wifi']=58215,
tangent=58983,['saudi-riyal']=58708,leaf=58282,['square-dimensions']=58876,[
'face-slightly-smiling']=57970,['align-end-horizontal']=57360,[
'layer-arrow-down']=58265,equal=57951,megaphone=58381,['calendar-x']=57629,[
'tally-3']=58980,['table-of-contents']=58968,egg=57943,['tally-1']=58978,[
'rotate-cw-clock']=58690,['ship-cargo']=58779,['circle-pound-sterling']=57750,[
'video-off']=59128,['japanese-yen']=58240,tablets=58973,['tablet-smartphone']=
58972,['refresh-cw-off']=58663,library=58288,['file-terminal']=58024,[
'circle-chevron-down']=57725,accessibility=57347,['table-properties']=58969,[
'square-library']=58883,amphora=57383,['hourglass-cog']=58209,['tally-2']=58979,
['table-columns-split']=58967,['table-cells-merge']=58965,['building-complex']=
57600,['table-2']=58964,sheet=58759,['circle-check-big']=57724,table=58963,
syringe=58962,['map-pinned']=58373,['corner-down-left']=57855,['circuit-board']=
57761,['power-off']=58617,['switch-camera']=58959,['swiss-franc']=58958,[
'shield-lock']=58771,['folder-open-dot']=58078,['book-dashed']=57542,sunset=
58955,['sun-medium']=58951,bluetooth=57526,['tree-pine']=59048,[
'receipt-indian-rupee']=58644,['rotate-ccw-clock']=58686,['mic-audio-lines']=
58420,subscript=58947,['stretch-vertical']=58945,['stretch-horizontal']=58944,[
'can-soda']=57635,['flask-conical']=58051,hotel=58207,funnel=58098,[
'square-star']=58909,['folder-sync']=58086,['monitor-pc']=58444,[
'zodiac-ophiuchus']=59193,headset=58191,['sticky-note-x']=58940,[
'arrow-up-narrow-wide']=57433,['fishing-hook']=58041,[
'chart-no-axes-column-increasing']=57678,['equal-approximately']=57952,[
'gap-horizontal']=58110,frame=58095,['calendar-arrow-down']=57611,['clock-12']=
57783,['star-minus']=58927,['sticky-note-check']=58936,['sticky-note']=58935,
images=58229,lollipop=58341,['book-text']=57555,stethoscope=58933,['lamp-floor']
=58254,['file-plus-corner']=58014,image=58221,['step-back']=58931,['badge-euro']
=57457,bike=57515,angle=57385,['star-off']=58928,refrigerator=58664,star=58924,
stamp=58923,squirrel=58922,['file-video-camera']=58030,option=58512,[
'banknote-check']=57479,['scroll-text']=58736,['server-plus']=58753,squircle=
58920,['search-alert']=58738,['repeat']=58667,['toggle-right']=59023,[
'square-user']=58913,['ferris-wheel']=57978,['camera-off']=57633,['square-text']
=58912,['case-sensitive']=57653,['square-stack']=58908,['square-split-vertical']
=58906,['soap-dispenser-droplet']=58817,group=58158,['square-slash']=58903,
battery=57485,rewind=58675,['tent-tree']=58987,['square-round-corner']=58900,[
'rectangle-horizontal']=58654,['iv-bag']=58239,['square-plus']=58897,[
'square-play']=58896,bitcoin=57521,['square-pilcrow']=58895,['battery-plus']=
57490,['database-search']=57889,['square-pi']=58894,['file-diff']=57996,[
'square-percent']=58893,['message-square-lock']=58406,['square-pause']=58891,[
'spline-pointer']=58830,ligature=58291,['axis-3d']=57449,['square-parking']=
58889,piano=58582,binoculars=57517,['square-m']=58884,['square-kanban']=58882,[
'square-function']=58881,rose=58683,['land-plot']=58257,['mail-minus']=58348,[
'square-equal']=58879,['square-dot']=58878,['square-divide']=58877,['nut-off']=
58505,['clipboard-pen']=57774,['bottle-wine']=57571,['alarm-clock-off']=57355,[
'shield-question-mark']=58775,list=58304,['monitor-pause']=58443,[
'square-arrow-right']=58847,dome=57919,['badge-pound-sterling']=57464,[
'bookmark-check']=57562,['sliders-horizontal']=58810,['wrench-off']=59181,[
'square-dashed-bottom']=58867,['a-arrow-up']=57345,['clock-check']=57797,[
'square-code']=58865,['square-chevron-up']=58864,['vibrate-off']=59126,[
'face-grinning']=57967,['zodiac-cancer']=59188,ratio=58640,['file-code']=57993,[
'sliders-vertical']=58811,['carton-off']=57651,['credit-card-reader']=57869,[
'square-chart-gantt']=58858,['cassette-tape']=57655,['battery-low']=57488,[
'square-centerline-dashed-vertical']=58857,['square-bottom-dashed-scissors']=
58855,signpost=58802,['square-bookmark']=58854,['calendar-arrow-up']=57612,
landmark=58258,['fish-symbol']=58040,['trash-off']=59045,loader=58328,bold=57530
,['dice-2']=57902,['file-type']=58026,['clipboard-clock']=57769,beer=57500,
lectern=58284,['square-arrow-up-right']=58852,router=58695,['phone-incoming']=
58577,binary=57516,['move-diagonal']=58472,['square-arrow-right-exit']=58849,[
'door-closed']=57921,['square-arrow-right-enter']=58848,['layout-template']=
58281,['square-arrow-out-up-right']=58846,['square-arrow-out-up-left']=58845,[
'monitor-off']=58442,['bookmark-off']=57564,['hand-heart']=58167,[
'square-arrow-out-down-left']=58843,['scan-qr-code']=58725,[
'message-square-check']=58400,['search-x']=58742,['square-arrow-down-right']=
58841,['gamepad-directional']=58109,brain=57577,['monitor-up']=58449,square=
58837,sprout=58836,key=58244,['clock-11']=57782,['spray-can']=58835,[
'ticket-plus']=59013,['arrow-up-0-1']=57426,['bell-electric']=57505,[
'shield-keyhole']=58770,heading=58182,['book-open-check']=57551,[
'panel-top-close']=58544,['lasso-select']=58264,['screen-share-off']=58734,
caravan=57647,speech=58826,speaker=58825,bus=57602,sparkles=58824,[
'audio-lines-x']=57445,['chart-no-axes-gantt']=57680,['file-spreadsheet']=58021,
sparkle=58823,['clipboard-list']=57771,spade=58822,['contact-round']=57842,[
'file-play']=58012,['keyboard-off']=58249,soup=58820,['file-badge']=57982,[
'battery-warning']=57491,['mail-question-mark']=58352,['arrow-down-from-line']=
57408,briefcase=57584,biohazard=57518,['rectangle-circle']=58651,braces=57575,[
'scale-3d']=58716,['panel-top-bottom-dashed']=58543,['mail-x']=58355,[
'square-dashed-mouse-pointer']=58870,['square-sparkles']=58904,['lock-open']=
58337,snowflake=58816,pizza=58595,['list-indent-decrease']=58314,[
'arrow-up-wide-narrow']=57436,snail=58815,['clock-5']=57787,['smartphone-nfc']=
58814,['rotate-ccw']=58685,['align-horizontal-justify-center']=57365,[
'chevrons-down']=57701,antenna=57386,['memory-stick']=58383,['scan-eye']=58721,
smartphone=58812,['square-check']=58859,['heart-plus']=58197,['door-closed-cog']
=59202,['map-pin-minus-inside']=58365,['git-merge']=58129,[
'gallery-vertical-end']=58106,['square-dashed-plus']=58871,['hand-coins']=58164,
['zodiac-capricorn']=59189,['wifi-low']=59169,skull=58807,clock=57779,[
'file-pen']=58010,['git-compare-arrows']=58126,['cloud-sun-rain']=57818,[
'align-horizontal-justify-start']=57367,siren=58804,signature=58801,[
'signal-zero']=58800,['calendar-plus']=57624,['signal-medium']=58799,[
'arrow-down-z-a']=57416,bath=57484,['signal-low']=58798,['unlink-2']=59082,sigma
=58795,['shopping-cart-minus']=58785,['folder-check']=58062,shuffle=58794,[
'book-key']=57547,ribbon=58676,microwave=58426,shrink=58792,['gallery-vertical']
=58105,shrimp=58790,['hard-drive-download']=58174,['square-dashed-text']=58872,[
'map-pin-pen']=58367,['move-up-left']=58481,['shopping-cart-plus']=58786,[
'folder-heart']=58071,orbit=58513,['shopping-bag']=58782,['ship-wheel']=58780,[
'arrow-up-a-z']=57428,['shield-user']=58776,['square-dashed-top-solid']=58873,[
'shield-plus']=58774,['shield-off']=58773,['git-pull-request-create']=58134,[
'swatch-book']=58957,['receipt-cent']=58642,spool=58832,['folder-archive']=58060
,['folder-symlink']=58085,can=57634,ban=57472,['message-square-x']=58415,[
'paint-roller']=58524,['shield-half']=58769,archive=57392,['shield-cog-corner']=
58767,['shield-cog']=58766,['shield-check']=58765,['circle-slash-2']=57754,[
'shield-ban']=58764,cake=57606,['cloud-rain']=57814,['chart-bar']=57662,shield=
58762,wrench=59180,shell=58760,gamepad=58107,share=58757,['flag-triangle-right']
=58046,shapes=58756,['settings-2']=58755,bell=57502,settings=58754,[
'server-crash']=58751,['music-3']=58486,['chart-bar-big']=57663,['user-check']=
59088,proportions=58624,server=58749,plane=58596,['webhook-off']=59159,carrot=
57649,['square-arrow-left']=58842,['file-cog']=57995,['circle-dashed']=57729,[
'search-slash']=58741,['search-code']=58740,dices=57907,germ=58116,[
'squares-subtract']=58918,search=58737,scroll=58735,split=58831,[
'list-sort-descending']=58322,['screen-share']=58733,forklift=58092,lightbulb=
58292,['alarm-clock-minus']=57354,['heart-x']=58199,eraser=57955,['square-sigma'
]=58902,school=58729,['bluetooth-connected']=57527,['rotate-ccw-square']=58688,[
'chart-no-axes-column']=57676,['cannabis-off']=57640,['folder-kanban']=58073,[
'scan-search']=58726,['mars-stroke']=58376,['phone-off']=58579,[
'messages-circle']=58416,['scan-face']=58722,['file-box']=57983,['scan-box']=
58720,['paint-bucket']=58523,['glass-water']=58137,['scan-barcode']=58719,
glasses=58138,['piggy-bank']=58586,scan=58718,cuboid=57876,['cloud-off']=57813,[
'check-check']=57685,activity=57348,axe=57448,['plane-takeoff']=58598,['pin-off'
]=58593,['cloud-rain-wind']=57815,['save-plus']=58714,gem=58114,['copy-x']=57852
,['file-axis-3d']=57981,radical=58632,['chart-column-decreasing']=57670,[
'save-off']=58712,['bug-play']=57598,['align-vertical-distribute-start']=57374,[
'file-braces']=57984,['waves-arrow-up']=59151,['tally-5']=58982,[
'satellite-dish']=58707,sandwich=58705,salad=58704,['circle-divide']=57731,
sailboat=58703,['rows-2']=58696,['ruler-dimension-line']=58701,['life-buoy']=
58290,['external-link']=57960,['rows-4']=58698,['volume-2']=59137,[
'battery-charging']=57486,['russian-ruble']=58702,['square-arrow-up-left']=58851
,['brick-wall-shield']=57582,footprints=58091,['route-off']=58694,building=57599
,route=58693,['fire-extinguisher']=58037,['rotate-cw-fading-clock']=58691,[
'tag-x']=58976,['book-alert']=57537,['link-2']=58302,astroid=57440,['bell-minus'
]=57506,['image-up']=58227,['closed-caption']=57800,drum=57935,['arrow-up-z-a']=
57437,sun=58949,['rotate-3d']=58684,['roller-coaster']=58682,['file-key']=58004,
['database-arrow-down']=57883,['robot-arm']=58678,['scissors-line-dashed']=58731
,layers=58267,reply=58673,['replace-all']=58672,['ticket-check']=59010,combine=
57833,['repeat-off']=58670,['repeat-2']=58669,mountain=58457,mars=58375,[
'picture-in-picture-2']=58585,['radio-off']=58634,['flower-2']=58055,['repeat-1'
]=58668,['squares-intersect']=58917,['remove-formatting']=58666,regex=58665,[
'keyboard-music']=58248,['star-half']=58926,['playing-cards-fan']=58604,[
'code-xml']=57825,['pencil-line']=58565,mails=58357,['brain-cog']=57579,tablet=
58971,['refresh-cw']=58662,pi=58581,trash=59044,['book-down']=57543,['hdmi-port'
]=58181,trailer=59038,['case-upper']=57654,['circle-fading-arrow-up']=57738,[
'pilcrow-left']=58588,croissant=57871,redo=58657,['circle-arrow-right']=57721,
barcode=57481,['rectangle-vertical']=58655,['rectangle-goggles']=58653,bed=57495
,['git-merge-conflict']=58130,divide=57913,grape=58148,['receipt-swiss-franc']=
58648,['party-popper']=58556,['file-chart-pie']=57989,['receipt-russian-ruble']=
58647,['list-indent-increase']=58315,['dice-6']=57906,['receipt-japanese-yen']=
58645,blender=57523,['receipt-euro']=58643,['zap-off']=59185,['square-check-big'
]=58860,rat=58639,rainbow=58638,['octagon-pause']=58509,['laptop-minimal']=58261
,['radio-receiver']=58635,radio=58633,['map-pin-minus']=58364,radiation=58631,[
'chart-spline']=57683,['message-square-more']=58407,radar=58630,[
'chart-candlestick']=57667,quote=58628,['arrow-down-a-z']=57407,pyramid=58626,
puzzle=58625,['move-horizontal']=58477,['file-sliders']=58020,projector=58623,[
'square-exclamation-point']=58880,['cup-soda']=57877,['printer-check']=58621,[
'map-pin-plus']=58368,sword=58960,power=58616,['pound-sterling']=58615,earth=
57940,slice=58809,['dice-3']=57903,milk=58429,['mouse-pointer-ban']=58465,crown=
57875,['circle-slash']=57753,['circle-star']=57756,['rotate-cw-square']=58692,
atom=57442,['package-x']=58522,['bed-double']=57496,['layout-dashboard']=58275,[
'circle-dot']=57733,['file-exclamation-point']=57999,['hand-fist']=58165,[
'message-circle-code']=58388,['folder-git-2']=58070,['message-square-code']=
58401,plus=58608,['towel-rack']=59033,['playing-cards']=58603,[
'arrow-big-left-dash']=57399,['play-off']=58601,dumbbell=57937,play=58600,[
'plane-landing']=58597,houses=58216,scale=58715,pin=58592,flashlight=58049,[
'panel-top-open']=58546,pill=58590,mailbox=58356,notebook=58497,['redo-2']=58658
,pickaxe=58583,['square-menu']=58885,['chevrons-left-right']=57704,[
'monitor-smartphone']=58446,laptop=58260,['scan-line']=58724,['clock-4']=57786,[
'square-arrow-up']=58850,['book-minus']=57549,['file-question-mark']=58015,[
'phone-forwarded']=58576,phone=58574,['save-pen']=58713,['arrow-down-to-line']=
57413,phi=58572,['refresh-ccw']=58660,['venetian-mask']=59122,[
'calendar-check-2']=57614,['pencil-off']=58566,spline=58829,['banknote-x']=57480
,['git-pull-request-create-arrow']=58135,['pen-off']=58562,['circle-check']=
57723,['pen-line']=58561,hand=58163,['pc-case']=58559,['paw-print']=58558,[
'bed-single']=57497,parasol=58552,['timer-off']=59020,['arrow-big-right-dash']=
57401,['calendar-minus']=57621,['panels-left-bottom']=58547,['panel-top']=58542,
backpack=57451,['panel-right-open']=58541,['panel-right-close']=58539,[
'panel-left-right-dashed']=58537,['panel-left-open']=58536,['mic-signal']=58422,
['arrow-down-right']=57411,['panel-left-dashed']=58535,letters=58287,[
'wifi-zero']=59173,eject=57946,['panel-bottom-close']=58530,['panel-bottom']=
58529,['layout-grid-circles']=59204,['image-off']=58224,panda=58528,[
'move-right']=58479,['paintbrush-vertical']=58526,['package-search']=58521,[
'square-chevron-right']=58863,['mail-search']=58353,['package-open']=58519,[
'bone-fracture']=57534,crop=57872,['package-2']=58516,package=58515,origami=
58514,lambda=58250,ampersand=57381,ad=57349,['shopping-cart']=58784,[
'align-vertical-justify-end']=57376,omega=58511,['alarm-smoke']=57357,dock=57916
,['file-input']=58003,['clock-8']=57790,['hand-grab']=58166,['cloud-cog']=57805,
blend=57522,hd=58180,['radio-tower']=58636,['list-tree']=58325,droplet=57932,[
'octagon-minus']=58508,eye=57961,['cloud-sync']=57819,['square-dashed-x']=58874,
banana=57473,gpu=58146,nut=58504,['notepad-text-dashed']=58503,['circle-equal']=
57736,['face-slightly-frowning']=57969,['notepad-text']=58502,['library-big']=
58289,['file-chart-column-increasing']=57987,['text-initial']=58998,[
'arrow-up-right']=57434,network=58493,['leafy-green']=58283,[
'message-square-dot']=58404,['file-chart-line']=57988,['columns-3-cog']=57831,[
'nepali-rupee']=58492,['navigation-2']=58489,['minimize-2']=58432,navigation=
58488,['music-2']=58485,cone=57839,engine=57950,['file-image']=58002,[
'move-up-right']=58482,palette=58527,barrel=57482,['gallery-thumbnails']=58104,[
'move-left']=58478,cpu=57863,['move-down-right']=58476,['thumbs-down']=59006,
merge=58385,hamburger=58161,['move-3d']=58471,['hat-glasses']=58178,code=57824,
mail=58344,['mouse-pointer']=58462,['mouse-off']=58461,['list-clock']=58309,
carton=57650,['circle-arrow-out-down-left']=57717,kanban=58242,bone=57533,apple=
57391,['rocking-chair']=58681,['bot-off']=57570,flower=58054,mop=58453,moon=
58451,['circle-arrow-out-up-left']=57719,['message-square-plus']=58409,[
'cable-car']=57605,['arrow-down-left']=57409,['square-activity']=58838,[
'monitor-stop']=58448,['cigarette-off']=57712,['monitor-speaker']=58447,[
'message-circle']=58386,['circle-arrow-out-up-right']=57720,['car-battery']=
57644,['monitor-play']=58445,['fold-horizontal']=58057,shovel=58787,[
'calendar-1']=57610,['cloud-moon']=57811,['square-arrow-out-down-right']=58844,[
'lock-keyhole']=58335,['clock-plus']=57799,['circle-euro']=57737,['cloud-snow']=
57816,anvil=57387,['arrow-big-up-dash']=57403,['monitor-dot']=58440,[
'monitor-cog']=58439,['monitor-check']=58437,['link-2-off']=58303,minus=58433,[
'list-chevrons-up-down']=58308,['chevrons-down-up']=57702,['clipboard-plus']=
57776,['circle-x']=57760,['list-end']=58311,milestone=58428,microscope=58425,[
'chevrons-right']=57706,['audio-lines-off']=57444,['message-square-reply']=58411
,['corner-down-right']=57856,['mic-vocal']=58423,summary=58948,['lamp-wall-down'
]=58255,mic=58419,['layout-arrow-down']=58273,['ellipsis-vertical']=57949,[
'globe-off']=58143,['square-stop']=58910,['arrow-up-1-0']=57427,[
'align-horizontal-justify-end']=57366,['scan-heart']=58723,[
'align-vertical-distribute-end']=57373,['heart-crack']=58193,airplay=57351,[
'message-square-warning']=58414,['message-square-text']=58413,[
'message-square-share']=58412,['monitor-x']=58450,['bell-check']=57503,[
'database-minus']=57887,['square-pen']=58892,['message-square-heart']=58405,[
'message-square-diff']=58403,['dice-5']=57905,octagon=58506,ticket=59009,[
'message-circle-heart']=58391,['message-circle-dashed']=58389,['briefcase-plus']
=57588,bookmark=57561,['message-circle-check']=58387,['utility-pole']=59115,
maximize=58378,['chart-bar-decreasing']=57664,['database-plus']=57888,[
'calendar-sync']=57628,['funnel-plus']=58099,store=58943,['circle-arrow-down']=
57715,['notebook-pen']=58499,['egg-fried']=57944,['map-pin-x-inside']=58372,[
'map-pin-x']=58371,['corner-right-up']=57860,['hand-platter']=58170,[
'printer-3d']=58620,['user-round-plus']=59104,['panel-left-close']=58534,[
'map-pin']=58360,['pilcrow-right']=58589,['user-round-minus']=59102,['bell-off']
=57507,['mail-pen']=58350,['mail-plus']=58351,['mail-clock']=58347,['mail-check'
]=58346,['mail-badge']=58345,['mouse-pointer-2-off']=58464,drone=57931,slash=
58808,['credit-card-x']=57870,aperture=57388,['arrow-right-left']=57423,[
'circle-alert']=57714,['vector-square']=59120,['circle-gauge']=57740,['log-in']=
58338,check=57684,['text-search']=59000,['arrow-down-to-dot']=57412,[
'monitor-down']=58441,lock=58334,['chef-hat']=57687,calculator=57608,[
'locate-fixed']=58332,['file-archive']=57980,['signal-high']=58797,inbox=58231,[
'loader-pinwheel']=58330,['loader-circle']=58329,['image-play']=58225,[
'align-horizontal-space-between']=57369,['corner-right-down']=57859,[
'calendar-check']=57613,['database-zap']=57891,droplets=57934,['list-video']=
58326,broom=57591,bird=57519,['layout-list']=58278,['file-search']=58017,[
'lamp-ceiling']=58252,['alarm-clock-plus']=57356,['circle-dollar-sign']=57732,
usb=59085,house=58210,['receipt-pound-sterling']=58646,['house-plug']=58213,[
'list-collapse']=58310,['id-card']=58219,mouse=58459,minimize=58431,[
'list-chevrons-down-up']=58307,['list-checks']=58306,galaxy=58101,['list-check']
=58305,['book-x']=57560,['mirror-rectangular']=58434,link=58301,['line-style']=
58300,['line-squiggle']=58299,['headphone-off']=58189,asterisk=57439,[
'line-dot-right-horizontal']=58297,['octagon-x']=58510,languages=58259,
lighthouse=58294,['alarm-clock-check']=57353,guitar=58159,['calendar-range']=
57626,['beer-off']=57501,scooter=58732,['square-parking-off']=58890,[
'notebook-text']=58501,['arrow-right-to-line']=57424,['clef-treble']=57766,[
'tally-4']=58981,['zodiac-taurus']=59197,['layout-grid']=58277,['door-open']=
57924,['flag-triangle-left']=58045,['grid-3x3']=58154,file=57979,[
'layout-freeform']=58276,['pocket-knife']=58609,['book-copy']=57541,castle=57657
,['car-front']=57645,['clock-alert']=57792,['reply-all']=58674,[
'cloud-moon-rain']=57812,['clipboard-type']=57777,lasso=58263,['list-todo']=
58324,['printer-x']=58622,['lamp-wall-up']=58256,['list-start']=58323,lamp=58251
,['a-large-small']=57346,keyboard=58247,['key-square']=58246,['map-plus']=58374,
['kazakh-tenge']=59203,kayak=58243,joystick=58241,['database-arrow-up']=57884,[
'arrow-right-from-line']=57422,['flame-kindling']=58048,['square-power']=58898,[
'iteration-cw']=58238,['bring-to-front']=57589,['iteration-ccw']=58237,[
'inspection-panel']=58235,['bell-plus']=57508,info=58234,infinity=58233,[
'indian-rupee']=58232,folders=58090,['mail-warning']=58354,['image-minus']=58223
,['id-card-lanyard']=58220,['ice-cream-cone']=58218,bridge=57583,['chart-line']=
57674,['file-lock']=58005,cast=57656,['circle-fading-plus']=57739,['clock-10']=
57781,['undo-dot']=59076,target=58984,['list-filter-plus']=58313,['house-heart']
=58212,drama=57929,compass=57835,baseline=57483,martini=58377,contrast=57844,
hospital=58206,['candy-off']=57638,['heart-minus']=58195,['book-check']=57540,
highlighter=58203,['book-lock']=57548,helicopter=58201,['briefcase-medical']=
57587,calendars=57631,['text-align-start']=58995,['heart-off']=58196,['hop-off']
=58205,warehouse=59147,['sticky-notes']=58941,['drafting-compass']=57928,[
'save-all']=58710,['heading-6']=58188,['heading-5']=58187,['heading-3']=58185,[
'heading-2']=58184,['heading-1']=58183,['fishing-rod']=58042,['book-headphones']
=57544,['credit-card']=57865,haze=58179,['hard-hat']=58176,['hard-drive-upload']
=58175,shredder=58789,['panel-bottom-open']=58532,['door-closed-package']=57923,
handbag=58171,['credit-card-check']=57866,balloon=57471,['map-pin-plus-inside']=
58369,['bookmark-x']=57566,['badge-question-mark']=57465,pen=58560,hammer=58162,
['candy-cane']=57637,grip=58155,['file-symlink']=58023,['gamepad-2']=58108,[
'grid-2x2-check']=58150,['grid-2x2']=58149,['globe-x']=58144,[
'git-pull-request-draft']=58136,['shield-minus']=58772,['circle-off']=57742,
dessert=57895,eclipse=57942,church=57710,['columns-3']=57830,cylinder=57880,[
'badge-japanese-yen']=57460,['file-x']=58032,['receipt-text']=58649,[
'git-compare']=58125,['git-commit-vertical']=58124,['git-commit-horizontal']=
58123,['circle-ellipsis']=57735,['file-output']=58009,['disc-album']=57912,[
'git-branch']=58120,['arrow-down-0-1']=57405,captions=57641,gift=58119,ghost=
58118,['philippine-peso']=58573,['badge-alert']=57453,gauge=58112,['folder-pen']
=58080,cross=57873,['gap-vertical']=58111,['chevron-right']=57699,[
'sticky-note-minus']=58937,['square-arrow-down-left']=58840,['share-2']=58758,
fullscreen=58097,fuel=58096,['folder-up']=58088,['folder-search-2']=58084,[
'folder-root']=58082,['folder-open']=58077,['chess-pawn']=57692,['folder-minus']
=58076,['briefcase-business']=57585,['folder-lock']=58075,[
'message-circle-reply']=58396,['folder-cog']=58066,['triangle-right']=59056,[
'folder-clock']=58063,folder=58059,['mop-sparkles']=58454,type=59069,webhook=
59158,['flashlight-off']=58050,['align-horizontal-distribute-start']=57364,[
'flag-off']=58044,fish=58038,['pointer-off']=58612,turtle=59065,camera=57632,
film=58035,['file-x-corner']=58033,['git-pull-request']=58131,[
'bluetooth-searching']=57529,['arrow-up-to-line']=57435,['squircle-dashed']=
58921,['clock-3']=57785,['badge-percent']=57462,['face-expressionless']=57966,[
'file-up']=58028,['file-type-corner']=58027,['grid-2x2-plus']=58151,[
'file-stack']=58022,box=57573,['file-search-corner']=58018,['clock-1']=57780,[
'file-heart']=58001,['house-cog']=58211,space=58821,['file-minus-corner']=58007,
['file-minus']=58006,['file-digit']=57997,['corner-up-left']=57861,['clock-6']=
57788,['zodiac-scorpio']=59196,['key-round']=58245,headphones=58190,tv=59066,
factory=57972,['face-neutral']=57968,rss=58699,expand=57959,['at-sign']=57441,[
'map-pin-check-inside']=58362,['sticky-note-off']=58938,music=58484,handshake=
58172,['earth-lock']=57941,['circle-user']=57758,['copy-plus']=57850,[
'droplet-off']=57933,['virus-off']=59132,['line-dot-left-horizontal']=58296,disc
=57909,diff=57908,['search-check']=58739,['clipboard-check']=57768,['columns-2']
=57829,['diamond-minus']=57898,clipboard=57767,['align-center-vertical']=57359,
diameter=57896,delete=57894,club=57823,['cloud-fog']=57808,mosque=58455,currency
=57879,['map-pin-house']=58363,['package-check']=58517,['chevron-first']=57696,
pencil=58564,boxes=57574,['list-x']=58327,copyright=57854,copyleft=57853,[
'corner-up-right']=57862,cookie=57845,['clock-arrow-left']=57794,container=57843
,contact=57841,['badge-indian-rupee']=57458,construction=57840,['redo-dot']=
58659,component=57836,['align-start-horizontal']=57370,['chart-column-stacked']=
57672,['file-plus']=58013,['git-pull-request-arrow']=58132,coins=57828,[
'decimals-arrow-right']=57893,['bell-dot']=57504,['folder-down']=58068,[
'cloud-drizzle']=57807,['cloud-backup']=57803,['align-horizontal-space-around']=
57368,['door-closed-locked']=57922,['clock-9']=57791,diamond=57897,blinds=57524,
clapperboard=57763,['circle-play']=57748,['book-search']=57554,[
'git-branch-minus']=58121,['circle-dashed-check']=57730,recycle=58656,[
'mountain-snow']=58458,luggage=58342,['chevrons-left-right-ellipsis']=57705,[
'bot-message-square']=57569,['phone-outgoing']=58580,['smartphone-charging']=
58813,['chevron-left']=57698,['train-track']=59041,cherry=57688,[
'chart-bar-stacked']=57666,['sticky-note-plus']=58939,[
'chart-no-axes-column-decreasing']=57677,['chart-network']=57675,[
'chart-column-big']=57669,['chart-no-axes-combined']=57679,metronome=58418,[
'triangles-centerline-dashed-vertical']=59058,['arrow-down-1-0']=57406,[
'credit-card-minus']=57867,candy=57636,['arrow-left-right']=57419,[
'lightbulb-off']=58293,['panels-top-left']=58549,['beef-off']=57499,[
'locate-off']=58333,bug=57596,['test-tube']=58989,['brick-wall']=57580,[
'cooking-pot']=57846,['boom-box']=57567,['book-up']=57557,['book-plus']=57553,[
'laptop-minimal-check']=58262,['mail-open']=58349,park=58554,['baggage-claim']=
57470,variable=59117,['arrow-right']=57421,['archive-restore']=57393}do pcall(
function()if not ah.Supported then return end local i,j=`{am}/lucide.ttf`,`{am}/lucide.font`
ah.EnsureFolder(am)ah.Download(i,`{al}fonts/lucide.ttf`,function(k)return k:sub(
1,4)=='\0\1\0\0'end)ah.Write(j,game:GetService'HttpService':JSONEncode{name=
'Lucide',loadStrategy='sameFamilyOnly',faces={{name='Regular',weight=400,style=
'normal',assetId=ah.GetAsset(i)}}})h=Font.new(ah.GetAsset(j))end)end ae.Icons=d
function ae.GetAsset(i)local j,k=48,table.find(d,i)if not k then return nil end
local l,m=math.huge,j for n,o in f do local p=math.abs(j-n)if p<l then l=p m=n
end end local n,o=(f[m][k])if n then o=o or{}ag(o,{IconName=i,Url=e[n[1] ],
ImageRectSize=Vector2.new(n[2][1],n[2][2]),ImageRectOffset=Vector2.new(n[3][1],n
[3][2])})end local p=g[i]if p and h then o=o or{}ag(o,{FontFace=h,Text=i})end
return o end if h then ae.GetFontAsset=ae.GetAsset end return ae end)()end,[61]=
function()local aa,ab,ac=a(61)local ad return(function(...)local function ae(af)
local ag=af function ag.MoveTo(ah,ai)ah.tab:_moveElement(ah,ai)end function ag.
MoveToTop(ah)ah.tab:_moveElement(ah,1)end function ag.MoveToBottom(ah)ah.tab:
_moveElement(ah,#ah.tab.elements)end function ag.MoveUp(ah)local ai=table.find(
ah.tab.elements,ah)if ai then ah.tab:_moveElement(ah,ai-1)end end function ag.
MoveDown(ah)local ai=table.find(ah.tab.elements,ah)if ai then ah.tab:
_moveElement(ah,ai+1)end end return af end return ae end)()end,[62]=function()
local aa,ab,ac=a(62)local ad return(function(...)local ae={}ae.__index=ae
function ae.getRequestFn(af)af=af or getfenv()return af.request or af.
http_request or(af.http and af.http.request)or(af.syn and af.syn.request)or(af.
fluxus and af.fluxus.request)end return ae end)()end,[63]=function()local aa,ab,
ac=a(63)local ad return(function(...)local ae=ac(ab.Parent.variables)local af,ag
=ae.textService,{}ag.__index=ag local ah=20 local function ai(aj,ak,al)local am=
Instance.new'GetTextBoundsParams'am.Text=al am.Font=aj am.Size=ak am.Width=math.
huge local b,c=pcall(af.GetTextBoundsAsync,af,am)return if b then c else Vector2
.new(ak*0.6,ak)end local aj={}local function ak(al,am)local b=tostring(al.Family
)..'|'..tostring(al.Weight)..'|'..tostring(al.Style)..'|'..tostring(am)local c=
aj[b]if c then return c end local d,e={},0 for f=0,9 do local g=math.ceil(ai(al,
am,tostring(f)).X)d[f]=g if g>e then e=g end end c={advance=d,maxWidth=e}aj[b]=c
return c end function ag.new(al,am,b)b=b or{}local c=setmetatable({window=al,
container=am,textSize=b.textSize or 16,transparency=b.transparency or 1,duration
=b.duration or 0.55,slots={},length=0},ag)c.roll=TweenInfo.new(c.duration,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out)c.zIndex=math.max(am.ZIndex+1,6)c.
height=math.ceil(c.textSize)local d=ak(al.theme.Font,c.textSize)c.advance=d.
advance c.maxWidth=d.maxWidth al:Create('UIListLayout',{FillDirection=Enum.
FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=b.alignment or Enum.HorizontalAlignment.Left,SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,0),Parent=am})return c end function ag.
_reel(al,am)local b=al.slots[am]if b.reel then return b.reel end local c=al.
window:Create('Frame',{Name='Reel',Size=UDim2.fromOffset(al.maxWidth,al.height),
BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true,ZIndex=al.
zIndex,Parent=al.container})local d=al.window:Create('Frame',{Size=UDim2.
fromOffset(al.maxWidth,al.height),AnchorPoint=Vector2.new(0.5,0),Position=UDim2.
new(0.5,0,0,0),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=al.zIndex,
Parent=c})for e=0,ah-1 do al.window:Create('TextLabel',{Text=tostring(e%10),
Position=UDim2.fromOffset(0,e*al.height),Size=UDim2.fromOffset(al.maxWidth,al.
height),BackgroundTransparency=1,BorderSizePixel=0,TextSize=al.textSize,
TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.
Center,TextTransparency=al.transparency,ZIndex=al.zIndex,Parent=d},{TextColor3=
'ContentColor',FontFace='Font'})end local e={cell=c,strip=d,digit=0,target=0,
stripTween=nil,sizeTween=nil}b.reel=e return e end function ag._static(al,am)
local b=al.slots[am]if b.static then return b.static end local c=al.window:
Create('TextLabel',{Name='Static',Size=UDim2.fromOffset(0,al.height),
AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,BorderSizePixel=0,
TextSize=al.textSize,TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=
Enum.TextYAlignment.Center,TextTransparency=al.transparency,ZIndex=al.zIndex,
Parent=al.container},{TextColor3='ContentColor',FontFace='Font'})b.static=c
return c end local function al(am)if am.stripTween then am.stripTween:Cancel()am
.stripTween=nil end if am.sizeTween then am.sizeTween:Cancel()am.sizeTween=nil
end end function ag._reelSnap(am,b,c)al(b)b.cell.Size=UDim2.fromOffset(am.
advance[c],am.height)b.strip.Position=UDim2.new(0.5,0,0,-c*am.height)b.digit=c b
.target=c end function ag._reelRoll(am,b,c,d)if b.stripTween or b.sizeTween then
am:_reelSnap(b,b.target)end local e=b.digit if e==c then return end local f,g if
d then f=e g=e+(c-e)%10 else f=e+10 g=f-(e-c)%10 end b.strip.Position=UDim2.new(
0.5,0,0,-f*am.height)b.target=c local h,i=ae.tweenService:Create(b.strip,am.roll
,{Position=UDim2.new(0.5,0,0,-g*am.height)}),ae.tweenService:Create(b.cell,am.
roll,{Size=UDim2.fromOffset(am.advance[c],am.height)})b.stripTween=h b.sizeTween
=i h.Completed:Connect(function(j)if j==Enum.PlaybackState.Completed and b.
stripTween==h then am:_reelSnap(b,c)end end)h:Play()i:Play()b.digit=c end
function ag._putDigit(am,b,c,d,e)local f=am:_reel(b)local g=not f.cell.Visible f
.cell.Visible=true f.cell.LayoutOrder=-b if am.slots[b].static then am.slots[b].
static.Visible=false end if e and not g then am:_reelRoll(f,c,d)else am:
_reelSnap(f,c)end end function ag._putStatic(am,b,c)local d=am:_static(b)if not
d.Visible then d.TextTransparency=am.transparency end d.Text=c d.Visible=true d.
LayoutOrder=-b if am.slots[b].reel then am.slots[b].reel.cell.Visible=false end
end function ag._hide(am,b)local c=am.slots[b]if not c then return end if c.reel
then c.reel.cell.Visible=false end if c.static then c.static.Visible=false end
end function ag._render(am,b,c,d)b=tostring(b)if b==am._lastText then return end
am._lastText=b local e={}for f,g in utf8.codes(b)do table.insert(e,utf8.char(g))
end local f=#e for g=0,math.max(f,am.length)-1 do am.slots[g]=am.slots[g]or{}if
g<f then local h=e[f-g]if h:match'%d'then am:_putDigit(g,tonumber(h),d,c)else am
:_putStatic(g,h)end else am:_hide(g)end end am.length=f end function ag.to(am,b,
c)am:_render(b,true,c)end function ag.snap(am,b)am:_render(b,false,true)end
function ag.reveal(am,b,c,d)am.transparency=b for e,f in am.slots do if f.static
and f.static.Visible then am.window:_reveal(f.static,{TextTransparency=b},c,d)
end if f.reel then for g,h in f.reel.strip:GetChildren()do if h:IsA'TextLabel'
then am.window:_reveal(h,{TextTransparency=b},c,d)end end end end end return ag
end)()end,[64]=function()local aa,ab,ac=a(64)local ad return(function(...)
local function ae(af,ag)af.main.LayoutOrder=ag if af.descriptor then af.
descriptor.main.LayoutOrder=ag+1 end end return ae end)()end,[65]=function()
local aa,ab,ac=a(65)local ad return(function(...)local ae={}local function af(ag
)while ag and ag.__type=='Group'do ag=ag.tab end return ag end local function ag
(ah)return string.lower((tostring(ah or''):match'^%s*(.-)%s*$'))end function ae.
matches(ah,ai)local aj=af(ah)if not aj or not aj.window or aj.window.layout.mode
~='sidebar'then return false end local ak=ag(if aj.pageTitle then aj.pageTitle.
Text else aj.name)if ak==''then return false end if ai.title and ag(ai.title.
Text)==ak then return ai.__type=='Section'or ai.__type=='Text'end local al,am=
ag(ai.name),ag(ai.text)if ai.__type=='Section'then return al==ak elseif ai.
__type=='Text'then return(al==ak and(am==''or am==ak))or(al==''and am==ak)end
return false end function ae.collapse(ah,ai)if not ae.matches(ah,ai)then return
false end ai._isTabHeading=true if ai.main then ai.main.Visible=false local aj=
ai.main.Size ai.main.Size=UDim2.new(aj.X.Scale,aj.X.Offset,0,0)ai.main.
AutomaticSize=Enum.AutomaticSize.None end return true end return ae end)()end,[
66]=function()local aa,ab,ac=a(66)local ad return(function(...)local ae={}
function ae.join(af,ag)if not ag or ag==''then return af end return af..'/'..ag
end local function af(ag)local ah repeat ah=ag ag=ag:gsub('%.%.','')until ag==ah
return ag end function ae.sanitizeFolder(ag)local ah=tostring(ag):gsub('\\','/')
:gsub('[:<>"|?*%c]','')ah=af(ah):gsub('/+','/')return(ah:gsub('^/+',''))end
function ae.sanitizeFile(ag)local ah=tostring(ag):gsub('[/\\]',''):gsub(
'[:<>"|?*%c]','')return af(ah)end function ae.basename(ag)return tostring(ag):
match'[^/\\]+$'or tostring(ag)end function ae.stripExtension(ag,ah)if ah and ah
~=''then local ai=tostring(ag)if ai:sub(-#ah)==ah then return ai:sub(1,-#ah-1)
end return ai end local ai=tostring(ag):match'^(.+)%.%w+$'return ai or tostring(
ag)end return ae end)()end,[67]=function()local aa,ab,ac=a(67)local ad return(
function(...)local ae,af,ag={},ac(ab.Parent.persistenceConfig),ac(ab.Parent.
persistenceSettings)ae.getPath=af.getPath ae.save=af.save ae.load=af.load ae.
applyTo=af.applyTo ae.list=af.list ae.delete=af.delete ae.getSettingsPath=ag.
getSettingsPath ae.saveSettings=ag.saveSettings ae.loadSettings=ag.loadSettings
return ae end)()end,[68]=function()local aa,ab,ac=a(68)local ad return(function(
...)local ae,af,ag,ah,ai,aj,ak=ac(ab.Parent.variables),ac(ab.Parent.filesystem),
ac(ab.Parent.log),ac(ab.Parent.path),ac(ab.Parent.persistencePaths),ac(ab.Parent
.persistenceWrite),{}function ak.getPath(al,am)return ai.getConfigPath(al,am)end
function ak.save(al,am)local b,c=ak.getPath(al,am)if not b or not c then ag.
warn("Rayfield: configuration name '"..tostring(am)..
"' has no usable characters")return false end if typeof(af.writefile)~=
'function'then return false end local d={}for e,f in al.controls do local g,h=
pcall(function()local g=f._serialize if g then return g(f)end return f.value end
)if g then d[e]=h else ag.warn("Rayfield: Failed to serialize flag '"..tostring(
e).."' - "..tostring(h))end end local e=al._loadedConfig if e and al.
_loadedConfigPath==c then for f,g in e do if al.controls[f]==nil then d[f]=g end
end end local f,g=pcall(ae.httpService.JSONEncode,ae.httpService,d)if not f then
ag.warn('Rayfield: Failed to encode configuration - '..tostring(g))return false
end local h,i=pcall(function()aj.write(b,c,g)end)if not h then ag.warn(
'Rayfield: Failed to save configuration - '..tostring(i))return false end if al.
_loadedConfigPath==nil or al._loadedConfigPath==c then al._loadedConfig=d al.
_loadedConfigPath=c end return true end local function al(am)if not af.isfile(am
)then return nil,nil end local b,c=pcall(af.readfile,am)if not b or type(c)~=
'string'then ag.warn'Rayfield: Failed to read configuration file'return nil,nil
end local d,e=pcall(ae.httpService.JSONDecode,ae.httpService,c)if not d or type(
e)~='table'then return nil,c end return e,c end local function am(b)local c=ah.
stripExtension(b,'.rfld')local d,e=c..' (Incorrect Format).rfld',2 while e<=100
and af.isfile(d)do d=c..' (Incorrect Format '..e..').rfld'e+=1 end return d end
function ak.load(b,c)local d,e=ak.getPath(b,c)if not d or not e then ag.warn(
"Rayfield: configuration name '"..tostring(c).."' has no usable characters")
return false end if typeof(af.isfile)~='function'then return false end local f,g
=al(e)if not f and af.isfile(e)then local h,i=al(aj.tempPathFor(e))if h and i
then f=h pcall(aj.write,d,e,i)end end if not f then if g then ag.warn
[[Rayfield: Configuration file has an invalid format, backing up and resetting]]
local h=am(e)pcall(function()af.ensureDir(d)af.writefile(h,g)af.delfile(e)end)
end return false end local h,i=f,b._loading b._loading=true local j,k=pcall(
function()for j,k in b.controls do ak.applyTo(k,h[j])end end)b._loading=i if not
j then ag.warn('Rayfield: Failed to apply configuration - '..tostring(k))end b.
_loadedConfig=h b._loadedConfigPath=e return true end function ak.applyTo(b,c)if
c==nil and not b._canBeNil then return end local d,e=pcall(function()local d=b.
_deserialize if d then d(b,c)else b:Set(c)end end)if not d then ag.warn(
"Rayfield: Failed to restore flag '"..tostring(b.flag).."' - "..tostring(e))end
end function ak.list(b)local c,d=ak.getPath(b),{}if not c then return d end
local e,f=pcall(af.listfiles,c)if not e or type(f)~='table'then return d end for
g,h in f do local i=ah.basename(h)if i:sub(-5)=='.rfld'then local j=ah.
stripExtension(i,'.rfld')if j and j~=''and not j:find
' %(Incorrect Format[^%)]*%)$'then table.insert(d,j)end end end table.sort(d)
return d end function ak.delete(b,c)if type(c)~='string'or c==''then return
false end local d,e=ak.getPath(b,c)if not e then return false end if typeof(af.
isfile)~='function'or not af.isfile(e)then return false end pcall(af.delfile,aj.
tempPathFor(e))return(pcall(af.delfile,e))end return ak end)()end,[69]=function(
)local aa,ab,ac=a(69)local ad return(function(...)local ae,af,ag=ac(ab.Parent.
variables),ac(ab.Parent.path),{}function ag.getConfigPath(ah,ai)local aj=ae.
fileSystemManager:getPath'Configurations'if ah.configuration.customFolder then
aj=af.join(aj,af.sanitizeFolder(ah.configuration.customFolder))end if ai~=nil
then local ak=af.sanitizeFile(ai)if ak==''then return nil,nil end return aj,af.
join(aj,ak..'.rfld')end local ak=af.sanitizeFile(ah.configuration.fileName or ah
.name)if ak==''then ak=af.sanitizeFile(ah.name)end if ak==''then ak=
'Configuration'end return aj,af.join(aj,ak..'.rfld')end function ag.
getSettingsPath()local ah=ae.fileSystemManager:getPath'Settings'return ah,af.
join(ah,'rayfield.rfld')end return ag end)()end,[70]=function()local aa,ab,ac=a(
70)local ad return(function(...)local ae,af,ag,ah,ai,aj=ac(ab.Parent.variables),
ac(ab.Parent.filesystem),ac(ab.Parent.persistencePaths),ac(ab.Parent.
persistenceWrite),ac(ab.Parent.enums),{}function aj.getSettingsPath()return ag.
getSettingsPath()end function aj.saveSettings(ak)local al,am=aj.getSettingsPath(
)local b={toggleKeybind={tostring(ak.settings.toggleKeybind.EnumType),ak.
settings.toggleKeybind.Value},mouseOverride=ak.settings.mouseOverride,
keepOnScreen=ak.settings.keepOnScreen,welcomeToast=ak.settings.welcomeToast,
haptics=ak.settings.haptics,showProfile=ak.settings.showProfile,usageAnalytics=
ak.settings.usageAnalytics,appearance=ak.settings.appearance,sidebarStyle=if ak.
layout.mode=='sidebar'then'apollo-reference-v1'else nil}local c,d=pcall(ae.
httpService.JSONEncode,ae.httpService,b)if not c then return false end local e=
pcall(ah.write,al,am,d)if not e then return false end return true end
local function ak(al)local am=false pcall(function()am=af.isfile(al)end)if not
am then return nil,nil end local b,c=pcall(af.readfile,al)if not b or type(c)~=
'string'then return nil,nil end local d,e=pcall(ae.httpService.JSONDecode,ae.
httpService,c)if not d or type(e)~='table'then return nil,c end return e,c end
function aj.loadSettings(al)local am,b=aj.getSettingsPath()local c=ak(b)if not c
then local d,e=ak(ah.tempPathFor(b))if d and e then c=d pcall(ah.write,am,b,e)
end end if not c then return false end if c.toggleKeybind then pcall(function()
local d=tostring(c.toggleKeybind[1]):gsub('^Enum%.','')local e=(Enum)[d]if e
then local f=ai.itemFromValue(e,c.toggleKeybind[2])if f then al.settings.
toggleKeybind=f end end end)end if type(c.mouseOverride)=='boolean'then al.
settings.mouseOverride=c.mouseOverride end if type(c.keepOnScreen)=='boolean'
then al.settings.keepOnScreen=c.keepOnScreen end if type(c.welcomeToast)==
'boolean'then al.settings.welcomeToast=c.welcomeToast end if type(c.haptics)==
'boolean'then al.settings.haptics=c.haptics end if type(c.showProfile)==
'boolean'then al.settings.showProfile=c.showProfile end if al.layout.mode==
'sidebar'and c.sidebarStyle~='apollo-reference-v1'then al.settings.showProfile=
false end if type(c.usageAnalytics)=='boolean'then al.settings.usageAnalytics=c.
usageAnalytics end if type(c.appearance)=='table'then al.settings.appearance=c.
appearance end return true end return aj end)()end,[71]=function()local aa,ab,ac
=a(71)local ad return(function(...)local ae,af,ag=ac(ab.Parent.filesystem),{},
'.saving'function af.tempPathFor(ah)return ah..ag end function af.write(ah,ai,aj
)local ak=af.tempPathFor(ai)ae.ensureDir(ah)ae.writefile(ak,aj)if ae.readfile(ak
)~=aj then error'parked copy did not write cleanly'end ae.writefile(ai,aj)pcall(
ae.delfile,ak)end return af end)()end,[72]=function()local aa,ab,ac=a(72)local
ad return(function(...)local ae=ac(ab.Parent.services)local af={}af.secureMode=(
function()if typeof(getgenv)~='function'then return false end local ag,ah=pcall(
function()return getgenv().RAYFIELD_SECURE end)return ag and ah==true end)()af.
coreGui=(ae.getService'CoreGui')af.workspace=(ae.getService'Workspace')af.
runService=(ae.getService'RunService')af.userInputService=(ae.getService
'UserInputService')af.guiService=(ae.getService'GuiService')af.localPlayer=((ae.
getService'Players')).LocalPlayer af.tweenService=(ae.getService'TweenService')
af.httpService=(ae.getService'HttpService')af.textService=(ae.getService
'TextService')af.replicatedStorage=(ae.getService'ReplicatedStorage')af.
localizationService=(ae.getService'LocalizationService')af.guiContainer=(
function()if af.runService:IsStudio()then local ag=af.localPlayer if ag then
return ag.PlayerGui end return af.coreGui end if typeof(gethui)=='function'then
local ag,ah=pcall(gethui)if ag and ah then return ah end end return af.coreGui
end)()return af end)()end,[73]=function()local aa,ab,ac=a(73)local ad return(
function(...)local ae={}function ae.getService(af)local ag=game:GetService(af)
return if cloneref then cloneref(ag)else ag end return ae end)()end,[74]=
function()local aa,ab,ac=a(74)local ad return(function(...)local ae,af,ag=
'https://sia.sirius.menu',1,50 local function ah(ai)local aj=game:GetService(ai)
return if cloneref then cloneref(aj)else aj end local ai,aj,ak,al,am,b=ah
'Players',ah'UserInputService',ah'GuiService',ah'HttpService',ah'RunService',ah
'Workspace'local function c(d)return if cloneref and d then cloneref(d)else d
end local function d()return c(ai.LocalPlayer)end local function e(f,g)return f:
Connect(function(...)pcall(g,...)end)end local f=(syn and syn.request)or(fluxus
and fluxus.request)or(http and http.request)or http_request or request
local function g(h,i)local j=i or 0x811c9dc5 for k=1,#h do j=bit32.bxor(j,string
.byte(h,k))j=(j*0x1000193)%0x100000000 end return j end local function h(i)
return string.format('%08x%08x',g(i),g(i,0x50c5d1f))end local function i(j)local
k,l,m=g(j),'','0123456789abcdefghijklmnopqrstuvwxyz'repeat local n=k%36 l=string
.sub(m,n+1,n+1)..l k=(k-n)/36 until k==0 return l end local j={{'silentaim',{
'silent aim','silentaim'}},{'aimbot',{'aimbot','aim bot','aimlock','aim lock',
'lock on','lockon','triggerbot'}},{'esp',{'esp','chams','tracer','highlight',
'wallhack','box esp','name esp'}},{'killaura',{'kill aura','killaura','kill all'
,'auto kill','autokill'}},{'autofarm',{'auto farm','autofarm','farm',
'auto collect','autocollect','auto grind','auto quest','auto level'}},{'autobuy'
,{'auto buy','autobuy','auto purchase','auto hatch','auto roll','auto spin'}},{
'autosell',{'auto sell','autosell','sell all'}},{'autoequip',{'auto equip',
'equip best','autoequip'}},{'fly',{'fly','flight'}},{'speed',{'speed',
'walkspeed','walk speed','jump power','jumppower'}},{'noclip',{'noclip',
'no clip'}},{'teleport',{'teleport','tp to',' tp','goto','go to'}},{'godmode',{
'god mode','godmode','invincib','no damage','infinite health'}},{'infinitejump',
{'infinite jump','inf jump','infjump'}},{'dupe',{'dupe','duplicate'}},{'trade',{
'trade','freeze trade'}},{'visual',{'fov','fullbright','full bright','no fog',
'nofog','xray','x-ray'}},{'settings',{'setting','config','keybind','save','load'
,'theme','destroy ui','unload','menu'}}}local function k(l)local m=' '..string.
lower(tostring(l or''))..' 'for n,o in j do for p,q in o[2]do if string.find(m,q
,1,true)then return o[1]end end end return'misc'end local function l()local m,n=
'computer','keyboard'pcall(function()if ak:IsTenFootInterface()then m,n=
'console','gamepad'elseif aj.VREnabled then m,n='vr','vr'elseif aj.TouchEnabled
and not aj.KeyboardEnabled then local o=c(b.CurrentCamera).ViewportSize m=if
math.min(o.X,o.Y)>=600 then'tablet'else'phone'n='touch'end end)local o,p,q,r=
'unknown',0,'unknown',0 pcall(function()local s=c(b.CurrentCamera).ViewportSize
local t=math.max(s.X,s.Y)o=if t<900 then's'elseif t<1400 then'm'elseif t<2000
then'l'else'xl'end)pcall(function()p=c(UserSettings():GetService
'UserGameSettings').SavedQualityLevel.Value end)pcall(function()q=string.sub(
tostring(d().LocaleId),1,16)end)pcall(function()local s=os.time()local t,u=os.
date('!*t',s),os.date('*t',s)r=math.floor((os.time(u)-os.time(t))/60+0.5)end)
return{m,n,o,p,q,r}end local function m(n)pcall(function()local o={}for p,q in
ai:GetPlayers()do table.insert(o,q.Name)table.insert(o,q.DisplayName)end table.
sort(o,function(p,q)return#p>#q end)for p,q in o do if#q>=3 then n=string.gsub(n
,string.gsub(q,'%p','%%%0'),'<player>')end end end)return n end local function n
(o,p)local q=string.gsub(tostring(o or''),'<[^>]*>','')q=m(q)q=string.gsub(q,
'%d+','#')q=string.gsub(q,'%s+',' ')q=string.match(q,'^%s*(.-)%s*$')or''return
string.sub(q,1,p or 60)end local function o(p)local q=m(tostring(p or''))q=
string.gsub(q,'%d+','#')q=string.gsub(q,'%s+',' ')q=string.sub(q,1,160)local r,s
=string.lower(q),'game'if string.find(r,'ban')then s='ban'elseif string.find(r,
'exploit')or string.find(r,'cheat')or string.find(r,'hack')or string.find(r,
'detect')or string.find(r,'suspicious')or string.find(r,'unusual')or string.
find(r,'anti')then s='anticheat'elseif string.find(r,'idle')or string.find(r,
'afk')or string.find(r,'inactiv')then s='idle'elseif string.find(r,'shut')or
string.find(r,'restart')or string.find(r,'server')or string.find(r,'update')then
s='server'end return q,s,h(r)end local p={}p.__index=p local function q(r)local
s={}for t=1,r do s[t]=string.format('%x',math.random(0,15))end return table.
concat(s)end function p.new(r)local s=setmetatable({},p)s._token=r.token s._lib=
{tostring(r.lib or'other'),tostring(r.libVersion or'')}s._theme=if r.theme~=nil
then string.sub(tostring(r.theme),1,32)else nil s._tabs={}s._sections={}s.
_subtitle=if r.subtitle~=nil then r.subtitle else nil s._script=r.script or{}s.
_run=q(16)s._seq=0 s._start=os.clock()s._elements={}s._order={}s._ordered={}s.
_session={inView=0,viewSince=os.clock(),minimised=0,reopened=0,closed=false,idle
=0}s._lastInput=os.clock()s._lastUsed=nil s._lastUsedAt=0 s._errors=0 s._events=
{}s._key={0,0,0,0,0}s._keyAwaySince=nil s._request=r.request or f s._disabled=s.
_request==nil s._config=nil s._detail=false s._fps=0 pcall(function()s._device=
l()end)if r.config then s:_apply(r.config)end if not s._disabled and not r.
manual then task.spawn(function()s:_start_()end)end return s end function p.
_apply(r,s)if type(s)~='table'or s.on==false then r._disabled=true return false
end r._config=s r._detail=math.random()<(tonumber(s.detail)or 0.1)return true
end function p._start_(r)if not r._config then local s pcall(function()local t=r
._request{Url=ae..'/v1/config?k='..r._token,Method='GET'}s=al:JSONDecode(t.Body)
end)if not r:_apply(s)then return end end local s=r._config if not r:_inSample()
then r:_startBatch()r._disabled=true return end pcall(function()e(aj.InputBegan,
function()local t=os.clock()if t-r._lastInput>60 then r._session.idle+=t-r.
_lastInput end r._lastInput=t end)e(aj.WindowFocusReleased,function()r:
_viewStop()if r._keyAwaySince==nil and r._key[2]==1 and r._key[5]==0 then r.
_keyAwaySince=os.clock()end end)e(aj.WindowFocused,function()r._session.
viewSince=os.clock()if r._keyAwaySince then r._key[3]+=os.clock()-r.
_keyAwaySince r._keyAwaySince=nil end end)end)pcall(function()e(d().OnTeleport,
function(t)if t==Enum.TeleportState.Started then r:_flush(true)end end)end)r:
_watchKicks()r:_startBatch()r:_waitFor(tonumber(s.firstBatch)or 60)while not r.
_disabled and not r._session.closed do r:_sampleFrames()r:_flush(false)r:
_waitFor(tonumber(s.every)or 300)end end function p._inSample(r)local s=
tonumber(r._config and r._config.sample)or 1 r._countOnly=math.random()>=s if r.
_countOnly then r._detail=false end return not r._countOnly end function p.
_startBatch(r)if r._config and r._config.start~=false then r:_flush(false)end
end function p._waitFor(r,s)local t=s while t>0 and not r._disabled and not r.
_session.closed do local u=math.min(t,5)task.wait(u)t-=u end end function p.
_viewStop(r)if r._session.viewSince then r._session.inView+=os.clock()-r.
_session.viewSince r._session.viewSince=nil end end function p._sampleFrames(r)
pcall(function()local s,t=0,0 local u=e(am.RenderStepped,function(u)s+=1 t+=u
end)task.wait(5)u:Disconnect()if t>0 then r._fps=math.floor(s/t+0.5)end end)end
function p.section(r,s,t)pcall(function()r._sections[tonumber(s)or 0]=t end)end
function p.describe(r,s,t)pcall(function()local u=r._elements[s]if u and t and t
~=''and u.description~=t then u.description=t u.labelSent=false end end)end
function p.element(r,s,t,u)local v,w=pcall(function()local v=tostring(s)..'|'..
tostring(t)..'|'..tostring(u or 0)local w=i(v)if not r._elements[w]then r.
_elements[w]={type=tostring(s),tab=tonumber(u)or 0,category=k(t),label=t,
labelSent=false,section=r._sections[tonumber(u)or 0],uses=0,onSince=nil,
onSeconds=0,value=0,seen=false,rage=0,presses={}}table.insert(r._order,w)end
return w end)return if v then w else nil end function p.used(r,s,t,u)pcall(
function()local v=s and r._elements[s]if not v then return end local w=os.clock(
)v.uses+=1 v.seen=true if u~=nil then r:state(s,u)end table.insert(v.presses,w)
if#v.presses>3 then table.remove(v.presses,1)end if#v.presses==3 and v.presses[3
]-v.presses[1]<=1 then v.rage+=1 v.presses={}end r._lastUsed,r._lastUsedAt=s,w
if r._detail and#r._ordered<ag then table.insert(r._ordered,{math.floor(w-r.
_start),s,tostring(t or'use')})end end)end function p.state(r,s,t)pcall(function
()local u=s and r._elements[s]if not u then return end local v=math.clamp(
tonumber(t)or 0,0,1)if u.type=='toggle'then if v>=1 and not u.onSince then u.
onSince=os.clock()elseif v<1 and u.onSince then u.onSeconds+=os.clock()-u.
onSince u.onSince=nil end end u.value=v end)end function p.tabName(r,s,t)pcall(
function()local u=tonumber(s)if u and not r._tabs[u]then r._tabs[u]={name=t,sent
=false}end end)end function p.tab(r,s)pcall(function()for t,u in r._elements do
if u.tab==s then u.seen=true end end end)end function p.window(r,s)pcall(
function()local t=r._session if s=='minimise'then t.minimised+=1 r:_viewStop()
elseif s=='restore'or s=='open'then if s=='restore'then t.reopened+=1 end t.
viewSince=t.viewSince or os.clock()elseif s=='close'then r:_viewStop()t.closed=
true task.spawn(function()r:_flush(true)end)end end)end function p.keyScreen(r,s
)pcall(function()local t=r._key if s=='shown'then t[1]=1 elseif s=='copied'then
t[2]=1 elseif s=='attempt'then t[4]+=1 elseif s=='accepted'then t[5]=1 end end)
end function p.error(r,s)r._errors+=1 end function p.track(r,s)pcall(function()
local t=string.lower(string.sub(tostring(s),1,32))t=string.gsub(t,'[^%w_.-]','_'
)r._events[t]=(r._events[t]or 0)+1 end)end function p.disable(r)r._disabled=true
end function p._watchKicks(r)task.spawn(function()local s=ah'CoreGui'for t=1,
7200 do task.wait(1)if r._disabled then return end local u pcall(function()u=s.
RobloxPromptGui.promptOverlay:FindFirstChild'ErrorPrompt'end)if u then local v=
''pcall(function()v=u.MessageArea.ErrorFrame.ErrorMessage.Text end)local w,x,y,z
=tonumber(string.match(v,'(%d%d%d+)%)?%s*$'))or tonumber(string.match(v,
'[Cc]ode%s*:?%s*(%d+)'))or 0,o(v)local A={}for B,C in r._elements do if C.
onSince then table.insert(A,B)end end r._kick={c=w,k=y,h=z,w=x,l=r._lastUsed,a=
if r._lastUsed then math.floor(os.clock()-r._lastUsedAt)else 0,n=A,s=math.floor(
os.clock()-r._start)}r:_flush(true)return end end end)end function p._title(r)
return m(tostring(r._script.name or''))end function p._fingerprint(r)local s=
table.clone(r._order)table.sort(s)return h(r:_title()..'|'..table.concat(s,','))
end function p._flush(r,s)if r._disabled or not r._config then return end pcall(
function()local t,u=os.clock(),r._session local v,w,x,y=u.inView+(if u.viewSince
then t-u.viewSince else 0),t-r._lastInput,{},{}for z,A in r._elements do local B
=A.onSeconds+(if A.onSince then t-A.onSince else 0)if A.uses>0 or A.seen or r.
_seq==0 or not A.labelSent then table.insert(x,{z,A.type,A.tab,A.category,A.uses
,math.floor(B),A.value,if A.seen then 1 else 0,A.rage})end if s and r._detail
then table.insert(y,{z,A.value})end A.uses,A.rage,A.onSeconds=0,0,0 if A.onSince
then A.onSince=t end end local z,A,B={},{},{}for C,D in r._elements do if not D.
labelSent and#z<300 then D.labelSent=true table.insert(z,{C,n(D.label)})if D.
section or D.description then table.insert(B,{C,if D.section then n(D.section)
else'',if D.description then n(D.description,140)else''})end end end for C,D in
r._tabs do if not D.sent then D.sent=true table.insert(A,{C,n(D.name)})end end
local C={}for D,E in r._events do table.insert(C,{D,E})end r._events={}local D={
game.PlaceId,game.GameId,0}pcall(function()D[3]=game.PlaceVersion end)local E=0
pcall(function()E=d().UserId end)local F,G='unknown',''pcall(function()local H,I
=identifyexecutor()F,G=tostring(H or'unknown'),tostring(I or'')end)local H={v=af
,k=r._token,s=r._run,q=r._seq,u=if E>0 then E else nil,g=D,x={F,G},l=r._lib,c={i
=r._script.id,t=r._script.token,f=r:_fingerprint(),n=r:_title()},d=r._device,f=
if r._detail then 1 else 0,co=if r._countOnly then 1 else nil,e={math.floor(t-r.
_start),math.floor(v),u.minimised,u.reopened,if u.closed then 1 else 0,math.
floor(u.idle+(if w>60 then w else 0)),if w>7200 then 1 else 0},t=x,o=if r.
_detail then r._ordered else nil,z=if#y>0 then y else nil,kk=r._kick,ks=if r.
_key[1]==1 then r._key else nil,h={r._errors,r._fps or 0},ev=if#C>0 then C else
nil,lb=if#z>0 then z else nil,tn=if#A>0 then A else nil,th=if r._seq==0 then r.
_theme else nil,sb=if r._seq==0 and r._subtitle then n(r._subtitle)else nil,ex=
if#B>0 then B else nil}r._seq+=1 r._ordered={}r._errors=0 r._kick=nil local I=al
:JSONEncode(H)task.spawn(function()pcall(function()local J=r._request{Url=ae..
'/v1/batch',Method='POST',Headers={['Content-Type']='application/json'},Body=I}
if J and J.StatusCode==403 then r._disabled=true end end)end)end)end p.
_kickTemplate=o p._categoryOf=k return p end)()end,[75]=function()local aa,ab,ac
=a(75)local ad return(function(...)local ae,af,ag,ah,ai=ac(ab.Parent.variables),
{},setmetatable({},{__mode='k'}),setmetatable({},{__mode='k'}),TweenInfo.new(
0.42,Enum.EasingStyle.Back,Enum.EasingDirection.Out)function af.play(aj,ak,al)if
not aj or not ak or aj==ak or not aj.Parent or not ak.Parent then return end
local am=ag[aj]if not am then am=aj.Position ag[aj]=am end if ah[aj]then ah[aj]:
Cancel()end local b=aj.Parent local c=b.AbsoluteSize local d=b.AbsolutePosition+
Vector2.new(am.X.Scale*c.X+am.X.Offset,am.Y.Scale*c.Y+am.Y.Offset)local e,f=d+(
Vector2.new(0.5,0.5)-aj.AnchorPoint)*aj.AbsoluteSize,ak.AbsolutePosition+ak.
AbsoluteSize/2 local g=if al then f.Y-e.Y else f.X-e.X if al then g=math.clamp(g
,-55,55)end aj.Position=if al then UDim2.new(am.X.Scale,am.X.Offset,am.Y.Scale,
am.Y.Offset+g)else UDim2.new(am.X.Scale,am.X.Offset+g,am.Y.Scale,am.Y.Offset)aj.
Rotation=-math.sign(g)*(if al then 12 else 8)local h=ae.tweenService:Create(aj,
ai,{Position=am,Rotation=0})ah[aj]=h h:Play()end return af end)()end,[76]=
function()local aa,ab,ac=a(76)local ad return(function(...)local ae=ac(ab.Parent
.variables)local af,ag,ah,ai,aj=ae.textService,{},{},0,1024 local function ak(al
)local am,b=pcall(function()return af:GetTextBoundsAsync(al)end)return if am
then b else nil end local function al(am,b)if typeof(am)=='Vector2'then return
if b=='X'then am.X else am.Y end if type(am)=='table'and type((am)[b])=='number'
then return(am)[b]end return nil end function ag.textWidth(am,b,c)c=tostring(c)
local d=tostring(am.Family)..'|'..tostring(am.Weight)..'|'..tostring(am.Style)..
'|'..tostring(b)..'|'..c local e=ah[d]if e then return e end local f=Instance.
new'GetTextBoundsParams'f.Text=c f.Font=am f.Size=b f.Width=math.huge local g=
al(ak(f),'X')if not g then local h=utf8.len(c)or#c return math.ceil(b*0.55*h)end
local h=math.ceil(g)if ai>=aj then ah={}ai=0 end ah[d]=h ai+=1 return h end
function ag.textHeight(am,b,c,d)local e=Instance.new'GetTextBoundsParams'e.Text=
tostring(c)e.Font=am e.Size=b e.Width=d local f=al(ak(e),'Y')return if f then
math.ceil(f)else b end return ag end)()end,[77]=function()local aa,ab,ac=a(77)
local ad return(function(...)local ae,af,ag,ah,ai,aj=ac(ab.Parent.runtime),ac(ab
.Parent.constants),ac(ab.Parent.log),ac(ab.Parent.filesystemManager),ac(ab.
Parent.assetResolver),ac(ab.Parent.fontManager)local ak=(table.clone(ae))ag.
setSecureModeSource(function()return ak.secureMode end)ak.fallbackFont=Font.
fromEnum(Enum.Font.BuilderSans)ak.fileSystemManager=ah.new()ak.assetResolver=(ai
.new(true,ai.Enum.AssetDownloadUrl.RoProxyDownloadUrl))ak.fontManager=(aj.new(ak
.fileSystemManager:getAssetsFolder'fonts',false,true,ai.Enum.AssetDownloadUrl.
RoProxyDownloadUrl,{saveToDisk=true,skipCache=false,fallbackFont=ak.fallbackFont
}))function ak.setFallbackFont(al)if typeof(al)=='EnumItem'then al=Font.
fromEnum(al)end if typeof(al)=='Font'then ak.fallbackFont=al ak.fontManager.
defaultOptions.fallbackFont=al end end function ak.brandFont(al)if ak.secureMode
then return Font.new(ak.fallbackFont.Family,al)end return Font.new(af.fontAsset,
al)end return ak end)()end,[78]=function()local aa,ab,ac=a(78)local ad return(
function(...)local ae,af=ac(ab.Parent.layouts),{}local ag,ah=200,{top={
defaultSize=Vector2.new(475,500),minSize=Vector2.new(300,285),maxOccupancyX=0.86
,topbarClearance=36,marginFloorX=24,marginFloorY=28,maxAspectRatio=2.3,
widthCompensation=130,chromeHeight=ae.top.chromeHeight},sidebar={defaultSize=
Vector2.new(620,480),minSize=Vector2.new(560,350),maxOccupancyX=0.92,
maxOccupancyY=0.8,marginFloorX=24,marginFloorY=28,maxAspectRatio=2.6,
minAspectRatio=1.2,chromeHeight=ae.sidebar.chromeHeight}}function af.profile(ai)
if ai=='sidebar'then return ah.sidebar end return ah.top end function af.
pageHeight(ai,aj)local ak=af.profile(aj)local al=if ai and ai>0 then ai else ak.
minSize.Y return math.max(al-ak.chromeHeight,0)end local function ai(aj,ak)local
al=ak-aj.marginFloorY if aj.topbarClearance then al=math.min(al,ak-aj.
topbarClearance*2)end if aj.maxOccupancyY then al=math.min(al,ak*aj.
maxOccupancyY)end return al end local function aj(ak,al,am)return math.clamp((al
-ak)/(al-am),0,1)end local function ak(al,am,b)local c=math.floor(math.min(math.
clamp(b,al.minSize.Y,al.defaultSize.Y),b))local d=aj(c,al.defaultSize.Y,al.
minSize.Y)local e=math.max(al.defaultSize.X+((al.widthCompensation))*d,al.
minSize.X)return UDim2.fromOffset(math.floor(math.min(e,am,c*al.maxAspectRatio))
,c)end local function al(am,b,c)local d,e=math.min(math.clamp(b,am.minSize.X,am.
defaultSize.X),b),math.min(math.clamp(c,am.minSize.Y,am.defaultSize.Y),c)e=math.
floor(math.min(e,d/((am.minAspectRatio))))d=math.floor(math.min(d,e*am.
maxAspectRatio))return UDim2.fromOffset(d,e)end function af.fit(am,b,c)local d=
af.profile(b)if c and c.X>0 and c.Y>0 then d=table.clone(d)d.defaultSize=c d.
minSize=Vector2.new(math.min(d.minSize.X,c.X),math.min(d.minSize.Y,c.Y))if d.
minAspectRatio then d.minAspectRatio=math.min(d.minAspectRatio,c.X/c.Y)end end
if not am or am.X<ag or am.Y<ag then return UDim2.fromOffset(d.defaultSize.X,d.
defaultSize.Y)end local e,f=math.min(am.X*d.maxOccupancyX,am.X-d.marginFloorX),
ai(d,am.Y)if d.minAspectRatio then return al(d,e,f)end return ak(d,e,f)end
return af end)()end},{{1,2,{'Rayfield'},{{3,1,{'components'},{{20,2,{'section'}}
,{24,2,{'stat'}},{15,2,{'keybind'}},{12,2,{'dropdown'}},{18,2,{'progress'}},{11,
2,{'drag'}},{23,2,{'slider'}},{31,2,{'toggle'}},{5,2,{'button'}},{4,2,{'action'}
},{25,2,{'tab'}},{7,2,{'colorpicker'}},{22,2,{'sidebar'}},{32,2,{'window'}},{30,
2,{'toast'}},{19,2,{'search'}},{29,2,{'text'}},{6,2,{'chrome'}},{28,2,{'tag'}},{
27,2,{'tabSelector'}},{17,2,{'popup'}},{9,2,{'descriptor'}},{26,2,{'tabSection'}
},{10,2,{'divider'}},{13,2,{'group'}},{16,2,{'notification'}},{14,2,{'input'}},{
8,2,{'console'}},{21,2,{'settingsUI'}}}},{40,2,{'types'}},{33,1,{'themes'},{{36,
2,{'default'}},{39,2,{'rose'}},{35,2,{'cobalt'}},{38,2,{'frost'}},{34,2,{
'amethyst'}},{37,2,{'ember'}}}},{2,2,{'apollo'}},{41,1,{'utility'},{{54,2,{
'image'}},{65,2,{'pageHeading'}},{44,2,{'colors'}},{66,2,{'path'}},{78,2,{
'windowSizing'}},{48,2,{'filesystem'}},{63,2,{'odometer'}},{70,2,{
'persistenceSettings'}},{64,2,{'ordering'}},{56,2,{'layouts'}},{53,2,{
'heartbeat'}},{59,2,{'log'}},{67,2,{'persistence'}},{58,2,{'lockable'}},{43,2,{
'assetResolver'}},{75,2,{'tabMotion'}},{51,2,{'fontManager'}},{55,2,{
'imageCache'}},{61,2,{'moveable'}},{77,2,{'variables'}},{68,2,{
'persistenceConfig'}},{47,2,{'enums'}},{74,2,{'sia'}},{49,2,{'filesystemManager'
}},{57,2,{'locale'}},{76,2,{'textMetrics'}},{42,2,{'HapticEngine'}},{73,2,{
'services'}},{50,2,{'flagNames'}},{60,2,{'lucide'}},{72,2,{'runtime'}},{71,2,{
'persistenceWrite'}},{46,2,{'elementSurface'}},{69,2,{'persistencePaths'}},{52,2
,{'functions'}},{45,2,{'constants'}},{62,2,{'network'}}}}}}},'0.4.2','Rayfield',
string,task,setmetatable,error,next,table,unpack,coroutine,script,type,require,
pcall,tostring,tonumber,_VERSION local i,j,k,l,m,n,o=aj.insert,aj.remove,aj.
freeze or function(i)return i end,al.wrap,ae.sub,ae.match,ae.gmatch if g and m(g
,1,4)=='Lune'then local p,q=d(c,'@lune/task')if p and q then af=q end end local
p=af and af.defer local q,r,s,t,u,v,w,x,y=p or function(q,...)l(q)(...)end,{[1]=
'Folder',[2]='ModuleScript',[3]='Script',[4]='LocalScript',[5]='StringValue'},{}
,{},{},{},{},{},{}local z,A={GetFullName={{},function(z)local A,B=z.Name,z.
Parent while B do A=B.Name..'.'..A B=B.Parent end return A end},GetChildren={{},
function(z)local A={}for B in ai,y[z]do i(A,B)end return A end},GetDescendants={
{},function(z)local A={}for B in ai,y[z]do i(A,B)for C,D in ai,B:GetDescendants(
)do i(A,D)end end return A end},FindFirstChild={{'string','boolean?'},function(z
,A,B)local C=y[z]for D in ai,C do if D.Name==A then return D end end if B then
for D in ai,C do return D:FindFirstChild(A,true)end end end},FindFirstAncestor={
{'string'},function(z,A)local B=z.Parent while B do if B.Name==A then return B
end B=B.Parent end end},WaitForChild={{'string','number?'},function(z,A)return z
:FindFirstChild(A)end}},{}for B,C in ai,z do local D,E,F=C[1],C[2],{}for G,H in
ai,D do local I,J=n(H,'^([^%?]+)(%??)')F[G]={I,J}end A[B]=function(G,...)if not
y[G]then ah("Expected ':' not '.' calling member function "..B,2)end local H={
...}for I,J in ai,F do local K=H[I]local L,M,N=b(K),J[1],J[2]if K==nil and not N
then ah('Argument '..K..' missing or nil',3)end if M~='any'and L~=M and not(L==
'nil'and N)then ah('Argument '..I..' expects type "'..M..'", got "'..L..'"',2)
end end return E(G,...)end end local function B(C,D,E)local F,G=(ag({},{__mode=
'k'}))local function H(I)ah(I..' is not a valid (virtual) member of '..C..' "'..
D..'"',3)end local function I(J)ah('Unable to assign (virtual) property '..J..
'. Property is read only',3)end local J,K={},{}K.__metatable=false K.__index=
function(L,M)if M=='ClassName'then return C elseif M=='Name'then return D elseif
M=='Parent'then return E elseif C=='StringValue'and M=='Value'then return G else
local N=A[M]if N then return N end end for N in ai,F do if N.Name==M then return
N end end H(M)end K.__newindex=function(L,M,N)if M=='ClassName'then I(M)elseif M
=='Name'then D=N elseif M=='Parent'then if N==J then return end if E~=nil then y
[E][J]=nil end E=N if N~=nil then y[N][J]=true end elseif C=='StringValue'and M
=='Value'then G=N else H(M)end end K.__tostring=function()return D end ag(J,K)y[
J]=F if E~=nil then y[E][J]=true end return J end local function C(D,E)local F,G
,H,I=D[1],D[2],D[3],D[4]local J=r[G]local K=H and j(H,1)or J local L=B(J,K,E)s[F
]=L if H then for M,N in ai,H do L[M]=N end end if I then for M,N in ai,I do C(N
,L)end end return L end local D=B('Folder','['..ad..']')for E,F in ai,ab do C(F,
D)end for E,F in ai,aa do local G=s[E]t[G]=F u[G]=E local H=G.ClassName if H==
'LocalScript'or H=='Script'then i(w,G)end end local function E(F)local G,H=F.
ClassName,v[F]if H and G=='ModuleScript'then return ak(H)end local I=t[F]
local function J(K)K=e(K)local L,M,N=F:GetFullName(),n(K,'[^:]+:(%d+): (.+)')if
not M or not h then return L..':*: '..(N or K)end M=f(M)local O=u[F]local P=h[O]
local Q=M-P+1 if Q<0 then Q='?'end return L..':'..Q..': '..N end if G==
'LocalScript'or G=='Script'then local K,L=d(I)if not K then ah(J(L),0)end else
local K={d(I)}local L=j(K,1)if not L then local M=j(K,1)ah(J(M),0)end v[F]=K
return ak(K)end end function a(F)local G=s[F]local function H(I,...)local J={d(I
,...)}local K=j(J,1)if not K then ah(J[1],3)end return ak(J)end local I=k(ag({},
{__index=x,__newindex=function(I,J,K)x[J]=K end,__len=function()return#x end,
__iter=function()return ai,x end}))local J,K=k{version=ac,envname=ad,shared=I,
script=am,require=c},G local function L(M,...)local N,O,P=b(M),
'Attempted to call require with a non-ModuleScript',
'Attempted to call require with self'if N=='table'and y[M]then if M.ClassName~=
'ModuleScript'then ah(O,2)elseif M==G then ah(P,2)end return E(M)elseif N==
'string'and m(M,1,1)~='@'then if#M==0 then ah(
'Attempted to call require with empty string',2)end local Q=G if m(M,1,1)=='/'
then Q=D elseif m(M,1,2)=='./'then M=m(M,3)end local R for S in o(M,'([^/]*)/?')
do local T=S if S=='..'then T='Parent'end if T~=''then local U=Q:FindFirstChild(
T)if not U then local V=Q.Parent if V then U=V:FindFirstChild(T)end end if U
then Q=U elseif S~=R and S~='init'and S~='init.server'and S~='init.client'then
ah('Virtual script path "'..M..'" not found',2)end end R=S end if Q.ClassName~=
'ModuleScript'then ah(O,2)elseif Q==G then ah(P,2)end return E(Q)end return H(c,
M,...)end return J,K,L end for F,G in ai,w do q(E,G)end return E(D:GetChildren()
[1])
