pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
-- yam's pico-8
-- x : lancer
-- o : nouveau tour
-- gauche/droite : choisir un dれた
-- haut : bloquer/dれたbloquer

dice={}
held={}
final_dice={}
stop_timer={}

rolls_left=3
animating=false
anim_timer=0
shake=0

cursor=1

function _init()
 for i=1,5 do
  dice[i]=1
  final_dice[i]=1
  held[i]=false
  stop_timer[i]=0
 end
end

function roll_dice()

 if animating or rolls_left<=0 then
  return
 end

 animating=true
 anim_timer=30
 shake=30

 for i=1,5 do

  if held[i] then
   final_dice[i]=dice[i]
   stop_timer[i]=0
  else
   final_dice[i]=flr(rnd(6))+1
   stop_timer[i]=30+(i-1)*5
  end

 end

 rolls_left-=1

end

function pip(x,y)
 circfill(x,y,1,0)
end

function draw_face(x,y,v)

 if v==1 then

  pip(x+7,y+7)

 elseif v==2 then

  pip(x+4,y+4)
  pip(x+10,y+10)

 elseif v==3 then

  pip(x+4,y+4)
  pip(x+7,y+7)
  pip(x+10,y+10)

 elseif v==4 then

  pip(x+4,y+4)
  pip(x+10,y+4)
  pip(x+4,y+10)
  pip(x+10,y+10)

 elseif v==5 then

  pip(x+4,y+4)
  pip(x+10,y+4)
  pip(x+7,y+7)
  pip(x+4,y+10)
  pip(x+10,y+10)

 elseif v==6 then

  pip(x+4,y+3)
  pip(x+10,y+3)
  pip(x+4,y+7)
  pip(x+10,y+7)
  pip(x+4,y+11)
  pip(x+10,y+11)

 end

end

function draw_die(x,y,v,sel,i)

 local jump=0

 if animating and stop_timer[i]>0 then
  jump=sin(time()*12+i)*2
 end

 -- ombre
 rectfill(
  x+1,
  y+16,
  x+15,
  y+18,
  5
 )

 -- dれた
 rectfill(
  x,
  y+jump,
  x+14,
  y+14+jump,
  7
 )

 rect(
  x,
  y+jump,
  x+14,
  y+14+jump,
  0
 )

 draw_face(
  x,
  y+jump,
  v
 )

 if sel then
  rect(
   x-2,
   y-2+jump,
   x+16,
   y+16+jump,
   10
  )
 end

 if held[i] then
  print(
   "h",
   x+5,
   y+18,
   8
  )
 end

end

function _update()

 -- animation
 if animating then

  anim_timer-=1

  for i=1,5 do

   if stop_timer[i]>0 then

    stop_timer[i]-=1

    dice[i]=flr(rnd(6))+1

    if stop_timer[i]==0 then
     dice[i]=final_dice[i]
    end

   end

  end

  if anim_timer<=0 then
   animating=false
  end

 end

 if shake>0 then
  shake-=1
 end

 if not animating then

  -- lancer
  if btnp(4) then
   roll_dice()
  end

  -- nouveau tour
  if btnp(5) then

   rolls_left=3

   for i=1,5 do
    held[i]=false
   end

  end

  -- dれたplacer curseur
  if btnp(0) then
   cursor=max(1,cursor-1)
  end

  if btnp(1) then
   cursor=min(5,cursor+1)
  end

  -- bloquer un dれた
  if btnp(2) then
   held[cursor]=not held[cursor]
  end

 end

end

function _draw()

 cls(3)

 if shake>0 then
  camera(
   rnd(3)-1,
   rnd(3)-1
  )
 else
  camera()
 end

 print(
  "yam's",
  50,
  8,
  7
 )

 print(
  "lancers:"..rolls_left,
  40,
  20,
  7
 )

 for i=1,5 do

  draw_die(
   10+(i-1)*22,
   55,
   dice[i],
   cursor==i,
   i
  )

 end

 print(
  "x lancer",
  20,
  105,
  7
 )

 print(
  "o nouveau tour",
  20,
  113,
  7
 )

 print(
  "g/d choisir",
  20,
  121,
  7
 )

 print(
  "haut bloquer",
  75,
  121,
  7
 )

end
__gfx__
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00700700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00077000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00077000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00700700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
