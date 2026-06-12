local controllers = require('libs/controllers')
--require(".\\Main\\MainHandler")
--require(".\\Subsystems\\MeleePower")
require(".\\Subsystems\\GlobalData")
require(".\\Subsystems\\HelperFunctions")
require(".\\Subsystems\\GlobalDataCustom")



local CamAngle=RightRotator
local AttackDelta=0
local HandVector= Vector3f.new(0.0,0.0,0.0)
local HmdVector = Vector3f.new(0.0,0.0,0.0)
local VecAlpha  = Vector3f.new(0,0,0)
local Alpha  	= nil
local AlphaDiff =0
local LastState= isBow
local ConditionChagned=false
local isMenuEnter=false
local YawLast=0

local LeftRightScaleFactor		=0
local ForwardBackwardScaleFactor=0
	
local DecoupledYawCurrentRot = 0
local RXState=0
local SnapAngle=0





local function MeshRotator(pawn)

	if pawn~=nil then
		if pawn.CharacterMovement~=nil then
			local VecKeyboard= StructObject.new(Vector_C)
				VecKeyboard.X= -ThumbLX
				VecKeyboard.Y= ThumbLY
			local InputRot= kismet_math_library:Conv_VectorToRotator(VecKeyboard)
			
			
			local rotMesh =pawn.Mesh:K2_GetComponentRotation()
			local rotLookAt= pawn.Controller.ControlRotation
			local rotWanted= StructObject.new(Rotator_c)
			rotWanted.Yaw= rotLookAt.Yaw+InputRot.Yaw
			local rotDiff= StructObject.new(Rotator_c)
			rotDiff.Pitch=0
			rotDiff.Roll=0
			rotDiff.Yaw =  rotWanted.Yaw-rotMesh.Yaw
			--print(rotLookAt.Yaw)
			--print(rotWanted.yaw)
			--print(rotMesh.Yaw)
			--print(rotDiff.yaw)
			
			
			if (math.abs(ThumbLX)> 5000 or math.abs(ThumbLY) >5000) and not isLadder and not isAttacking then
				pawn.CharacterMovement:Rotate(rotDiff)
			end
		end
	end
end










--vr.get_joystick_axis(vr.get_right_joystick_source(), StickR)









uevr.sdk.callbacks.on_pre_engine_tick(
function(engine, delta)
	local pawn = api:get_local_pawn(0)
	local player =api:get_player_controller(0)
	if pawn ~=nil and hmd_component~=nil then
	--local RotatorXYZ= right_hand_component:K2_GetComponentRotation()
			local RotatorHMD= 			hmd_component:K2_GetComponentRotation()
			HmdVector=hmd_component:GetForwardVector()
			HandVector= right_hand_component:GetForwardVector()
			
			local HmdXY= hmd_component:K2_GetComponentRotation()
		
		
			player:ClientSetRotation(RotatorHMD,false)
			--MeshRotator(pawn)
		--	pawn.Instigator:RotateToAlignXY({HmdXY.x,HmdXY.y})
			
		--if isMenu then
		--	uevr.params.vr.set_mod_value("VR_DecoupledPitch", "false")
		--	--uevr.params.vr.set_mod_value("UI_Size", "10")
		--else uevr.params.vr.set_mod_value("VR_DecoupledPitch", "true")
		----uevr.params.vr.set_mod_value("UI_Size", "6")
		-- end
		
		--print(isRiding
		
		
				
				
				--print(isBow)
				
				-- Diff_Rotator_LR
			
			----pcall(function()
			
			
			--end)
			
				
				
				
				
				
				
			--	VecAlpha = (HandVector.x - HmdVector.x, HandVector.y - HmdVector.y, HandVector.z - HmdVector.z)
				
				
				
				
		--	elseif HeadBasedMovement then uevr.params.vr.set_mod_value("VR_MovementOrientation", "1")
		--	elseif HeadBasedMovement==false then uevr.params.vr.set_mod_value("VR_MovementOrientation", "2")
		--	end
			
			
					
			--if not isSprinting then
			--	LeftRightScaleFactor= ThumbLX/32767		
			--	ForwardBackwardScaleFactor = ThumbLY/32767
			--	if HeadBasedMovement then
			--		--HandVector= right_hand_component:GetForwardVector()
			--		hmd_component:GetForwardVector()
			--						
			--		pawn:AddMovementInput(hmd_component:GetForwardVector(),ForwardBackwardScaleFactor,true)
			--		pawn:AddMovementInput(hmd_component:GetRightVector(),LeftRightScaleFactor,true)
			--		uevr.params.vr.set_mod_value("VR_MovementOrientation", "0")
			--	elseif not HeadBasedMovement then
			--		--HandVector= right_hand_component:GetForwardVector()
			--		right_hand_component:GetForwardVector()
			--							
			--		pawn:AddMovementInput(right_hand_component:GetForwardVector(),ForwardBackwardScaleFactor,true)
			--		pawn:AddMovementInput(right_hand_component:GetRightVector(),LeftRightScaleFactor,true)
			--		uevr.params.vr.set_mod_value("VR_MovementOrientation", "0")
			--	end
			--end
			
		
		--print(ThumbRX)
			SnapAngle = PositiveIntegerMask(uevr.params.vr:get_mod_value("VR_SnapturnTurnAngle"))
			if SnapTurn  then
				if StickR.x >0.2 and RXState ==0  then
					DecoupledYawCurrentRot =DecoupledYawCurrentRot + SnapAngle
					RXState=1
				elseif StickR.x <-0.2 and RXState ==0   then
					DecoupledYawCurrentRot =DecoupledYawCurrentRot - SnapAngle
					RXState=1
				elseif StickR.x <= 0.200 and StickR.x >=-0.200  then
					RXState=0
				end
		
			
			else
				
				SmoothTurnRate = PositiveIntegerMask(uevr.params.vr:get_mod_value("VR_SnapturnTurnAngle"))/90
			
			
				local rate = StickR.x
							rate =  rate*rate*rate
				if StickR.x >0.1 and not isMenu and not TactiNavVisible then
					DecoupledYawCurrentRot =DecoupledYawCurrentRot + SmoothTurnRate * rate
					
				elseif StickR.x <-0.1 and not isMenu and not TactiNavVisible  then
					DecoupledYawCurrentRot =DecoupledYawCurrentRot + SmoothTurnRate * rate
				
				end
			end
		end
--print(DecoupledYawCurrentRot)

end)


 






local PreRot
local DiffRot
local DecoupledYawCurrentRotLast=0
uevr.sdk.callbacks.on_early_calculate_stereo_view_offset(function(device, view_index, world_to_meters, position, rotation, is_double)
PreRot=rotation.y
--DiffRot= HmdRotator.y - RightRotator.y

local pawn = api:get_local_pawn(0)	
local player =api:get_player_controller(0)

--if (not isCinematic or player.PlayerCameraManager.ActiveCameraMode.ModeName:to_string()=="ForceAttack") and not isVader then
	rotation.y = DecoupledYawCurrentRot


	--vr.recenter_view()


--print(isCinematic)
--if not isCinematic and not isMenu or player.PlayerCameraManager.ActiveCameraMode.ModeName:to_string()=="ForceAttack"  then
	--if   player.PlayerCameraManager.ActiveCameraMode.ModeName:to_string()=="NavFollow"  then
	if pawn~=nil then
			position.z = pawn:K2_GetActorLocation().z+70
		--local BaseFactor= pawn.Mesh:GetSocketTransform("headSocket").Translation - pawn.Mesh:GetSocketTransform("rootSocket").Translation
		--
		--local DIst= math.sqrt(BaseFactor.x^2+BaseFactor.y^2)
		
		
		
			
		--if BaseFactor~=0 then
			position.x = pawn:K2_GetActorLocation().x +pawn:GetActorForwardVector().x*(0)--*DIst	+pawn:GetActorForwardVector().x*10
			position.y = pawn:K2_GetActorLocation().y +pawn:GetActorForwardVector().y*(0)--*DIst   +pawn:GetActorForwardVector().y*10
		--else
		--	position.x = pawn:K2_GetActorLocation().x
		--	position.y = pawn:K2_GetActorLocation().y
		--end
	--elseif not player.PlayerCameraManager.ActiveCameraMode.ModeName:to_string()=="NavFollow" then
	--	position.z = pawn.Mesh:GetSocketTransform("headSocket").Translation.z				--pawn:K2_GetActorLocation().z+80
	--	position.x = pawn.Mesh:GetSocketTransform("headSocket").Translation.y				--pawn:K2_GetActorLocation().x
	--	position.y = pawn.Mesh:GetSocketTransform("headSocket").Translation.x			--pawn:K2_GetActorLocation().y
	--end

	end

end)

uevr.sdk.callbacks.on_post_calculate_stereo_view_offset(function(device, view_index, world_to_meters, position, rotation, is_double)
	
local pawn=api:get_local_pawn(0)
local player =api:get_player_controller(0)

	DecoupledYawCurrentRotLast=rotation.y	
-- if ConditionChagned then
	--print("ok2")
	-- ConditionChagned=false
	---- vr.recenter_view()
	-- rotation.y=DecoupledYawCurrentRotLast	
	--end

end)