require(".\\Subsystems\\MeleePower")
local controllers = require('libs/controllers')
--require(".\\Config\\CONFIG")
require(".\\Subsystems\\GlobalData")
require(".\\Subsystems\\GlobalDataCustom")
require(".\\Subsystems\\HelperFunctions")
require(".\\Main\\PhysicsMassEmu")
require(".\\Main\\MeleeCombat")
require(".\\Main\\CameraManager")




local last_level=nil

local function CreatePhysicsHandler()
	local pawn= api:get_local_pawn(0)
	local RActor = right_hand_component:get_outer()
	if right_hand_component~=nil and right_hand_handler ==nil then
		local Comps2 = {}
			Comps2 = RActor:K2_GetComponentsByClass(PhysicsComp_C)
		if Comps2~=nil and  #Comps2 > 0 then
			right_hand_handler = Comps2[#Comps2]
			print(Comps2[1]:get_full_name())
		end
		if right_hand_handler==nil then
			right_hand_handler = api:add_component_by_class(RActor,PhysicsComp_C)
		end
		
	end
	--local LActor = left_hand_component:get_outer()
	--if left_hand_component ~=nil and left_hand_handler ==nil then
	--	local Comps2 = {}
	--		Comps2 = LActor:K2_GetComponentsByClass(PhysicsComp_C)
	--	if Comps2~=nil and  #Comps2 > 0 then
	--		left_hand_handler = Comps2[#Comps2]
	--		print(Comps2[1]:get_full_name())
	--	end
	--	if left_hand_handler==nil then	
	--		left_hand_handler = api:add_component_by_class(LActor,PhysicsComp_C)
	--	end
	--end
end



local function OnLevelChange(engine)
        
        if not engine then
            return
        end
    
        local viewport = engine.GameViewport
    
        if viewport then
             world = viewport.World
    
            if world then
                local level = world.PersistentLevel
    
                if last_level ~= level then                    
                    
					TrueMesh= nil
					right_hand_component= nil
					left_hand_component=nil 
					right_hand_handler = nil
					left_hand_handler= nil
					hmd_component=nil
					controllers.onLevelChange()
					
                    if not controllers.controllerExists(0) then
						left_hand_component =	controllers.createController(0)
						--left_hand_component=controllers.getController(0)
					else left_hand_component=controllers.getController(0)
					end
					--left_hand_component= controllers.createControllerComponent(createActor(0), "Left", 0)	
					if not controllers.controllerExists(1) then
						right_hand_component =	controllers.createController(1)
						right_hand_component= controllers.getController(1)
					else right_hand_component= controllers.getController(1)
					end
					hmd_component=controllers.createHMDController()	
					
					PhysicsComp=nil
					AffectedMesh=nil
					AnchorMesh=nil
					right_hand_Constraint =nil

					
					
					
                   -- CreatePhysicsHandler()  


					  
                end
    
                last_level = level
            end
        end
end




function HandleAttacks(dpawn,state) 

	--unpressButton(state, XINPUT_GAMEPAD_RIGHT_SHOULDER)




	if SendBlock then 
		
		--print("Blocking")
		if not isBlocking then				
				isBlocking=true
			--	pressButton(state, XINPUT_GAMEPAD_LEFT_SHOULDER)
		end
		SendBlock=false
	end

	if SendAttack then
			dpawn:SetRootMotionEnabled(false)
		print("Attacking")
					
			ACount = 0
			if not isAttacking then
				print("isAttacking")
				isAttacking = true
				pressButton(state, XINPUT_GAMEPAD_RIGHT_SHOULDER)
			end
			
			SendAttack=false
			--dpawn.Mesh.GlobalAnimRateScale = 1
	
	end
	if not SendAttack and not SendBlock and not isAttacking then
			dpawn.Mesh.GlobalAnimRateScale = 1
			--dpawn:SetRootMotionEnabled(true)
	end
	
	if isBlocking then
		pressButton(state, XINPUT_GAMEPAD_LEFT_SHOULDER)
	end
	--print(isBlocking)
	
end	


local function MenuStatus(Player)
	if Player.bShowMouseCursor then
		isMenu=true
		--	UEVR_UObjectHook.set_disabled(true)
		--	uevr.params.vr.set_mod_value("UI_FollowView","false")
			uevr.params.vr.set_mod_value("VR_DecoupledPitch","false")
			--uevr.params.vr.set_mod_value("VR_AimMethod","0")
		--	Player.bShowMouseCursor=true
			
			--uevr.params.vr.set_mod_value("FrameworkConfig_AlwaysShowCursor","true")
			uevr.params.vr.set_mod_value("VR_DecoupledPitch","true")
			if not wasRecentered then
				vr.recenter_view()
				wasRecentered=true
			end
	else
		isMenu=false
		wasRecentered=false
		--uevr.params.vr.set_mod_value("VR_AimMethod","1")
		--uevr.params.vr.set_mod_value("FrameworkConfig_AlwaysShowCursor","false")
		--uevr.params.vr.set_mod_value("UI_FollowView","true")
		uevr.params.vr.set_mod_value("VR_DecoupledPitch","true")
		--Player.bShowMouseCursor=false
			
	end
end
 


local function AltMovement(cpawn)
		
local CurrentYaw = cpawn.Controller.ControlRotation.Yaw
VecY ={}
VecY.Y = math.sin(CurrentYaw/180*math.pi)  * ThumbLY/32767
VecY.X = math.cos(CurrentYaw/180*math.pi)  * ThumbLY/32767
VecX ={}
VecX.Y = math.cos((CurrentYaw)/180*math.pi) * (ThumbLX/32767)
VecX.X = math.sin((CurrentYaw+180)/180*math.pi) * (ThumbLX/32767)
VecNew ={}
VecNew.X = VecY.X+VecX.X
VecNew.Y = VecY.Y+VecX.Y
local Factor = 1


--pawn:AddMovementInput(VecNew,Factor,true)
cpawn.ControlInputVector.X = VecNew.X
cpawn.ControlInputVector.Y = VecNew.Y

end



local function SprintRoll(state,cpawn)
	if isThumbMotion and math.abs(StickR.y) < 0.2 then
		isThumbMotion=false
		SendKeyUp("0x20")
			SendKeyUp("C")
	end
		
	
	--print(StickR.x)
	--print(StickR.y)
	if not isMenu and not TactiNavVisible then 
		if StickR.y>0.8 and not isThumbMotion then
			cpawn:Jump()
			
			isThumbMotion=true
		elseif StickR.y<-0.8 and not isThumbMotion then
			isThumbMotion=true
			cpawn:InpActEvt_Prone_K2Node_InputActionEvent_6(TempKey)
			WpnLocationUpdate=true
			WpnUpdateDelta=0
		--	pressButton(state, XINPUT_GAMEPAD_B)
		--	pawn:InpActEvt_Crouch_K2Node_InputActionEvent_13(Key)
		
		end
		
		
		
		
	end
	if cpawn~=nil  then
		
		
		if Abutton and cpawn.CharacterMovement~=nil and not isSprinting and canPressA then
			canPressA=false
			isSprinting=true
			--cpawn.CharacterMovement.MaxWalkSpeed = 580 
			--cpawn.CharacterMovement.MaxWalkSpeedCrouched = 240
		elseif ((Abutton and canPressA) or math.abs(ThumbLY)<20000) and isSprinting and cpawn.CharacterMovement~=nil then
			isSprinting=false
			canPressA=false
			--cpawn.CharacterMovement.MaxWalkSpeed = 280
			--cpawn.CharacterMovement.MaxWalkSpeedCrouched = 140
		end
	end
	if not Abutton then
			canPressA=true
	end
	
	
	
end



local LTriggerLast=false
local rShoulderLast=false


function UpdateInput(state,cpawn)

--Read Gamepad stick input 
	ThumbLX = state.Gamepad.sThumbLX
	ThumbLY = state.Gamepad.sThumbLY
	ThumbRX = state.Gamepad.sThumbRX
	ThumbRY = state.Gamepad.sThumbRY
	LTrigger= state.Gamepad.bLeftTrigger
	RTrigger= state.Gamepad.bRightTrigger
	rShoulder= isButtonPressed(state, XINPUT_GAMEPAD_RIGHT_SHOULDER)
	lShoulder= isButtonPressed(state, XINPUT_GAMEPAD_LEFT_SHOULDER)
	lThumb   = isButtonPressed(state, XINPUT_GAMEPAD_LEFT_THUMB)
	rThumb   = isButtonPressed(state, XINPUT_GAMEPAD_RIGHT_THUMB)
	Abutton  = isButtonPressed(state, XINPUT_GAMEPAD_A)
	Bbutton  = isButtonPressed(state, XINPUT_GAMEPAD_B)
	Xbutton  = isButtonPressed(state, XINPUT_GAMEPAD_X)
	Ybutton  = isButtonPressed(state, XINPUT_GAMEPAD_Y)
	DPAD_Up   =isButtonPressed(state, XINPUT_GAMEPAD_DPAD_UP)
	DPAD_Right=isButtonPressed(state, XINPUT_GAMEPAD_DPAD_RIGHT)
    DPAD_Left =isButtonPressed(state, XINPUT_GAMEPAD_DPAD_LEFT)
	DPAD_Down =isButtonPressed(state, XINPUT_GAMEPAD_DPAD_DOWN)
	vr.get_joystick_axis(vr.get_right_joystick_source(), StickR)
	if not isCinematic and not isMenu then
		unpressButton(state,XINPUT_GAMEPAD_RIGHT_SHOULDER)
		--unpressButton(state,XINPUT_GAMEPAD_LEFT_SHOULDER)
		--unpressButton(state,XINPUT_GAMEPAD_X)
		--state.Gamepad.bLeftTrigger=0
	end
	
	if WasReloadedPressed and LTrigger<255 then
		WasReloadedPressed=false
	end
	if DPAD_Up   
	   or DPAD_Right
	   or DPAD_Left 
	   or DPAD_Down
		then
		WpnSwitch=true
		ChangeReq=true
	end
	
	
	if lShoulder and not canChange then
		--state.Gamepad.bLeftTrigger=255
	end

	if Ybutton then
		--cpawn:InpActEvt_NextWeapon_K2Node_InputActionEvent_3(TempKey)
	end
	
	--SprintRoll(state,cpawn)	

	
	if LTrigger~=LTriggerLast or rShoulder~=rShoulderLast then
	WpnLocationUpdate=true 	
	WpnUpdateDelta=0
	end 
	LTriggerLast=LTrigger
	rShoulderLast=rShoulder
	
	HandleAttacks(cpawn,state)
end


uevr.sdk.callbacks.on_pre_engine_tick(
	function(engine, delta)
	local player = api:get_player_controller(0)
	local pawn = player.Character
		OnLevelChange(engine)
		
		
		if pawn~=nil then
			--CurrWpnM = GetCurrentWeaponMesh(pawn)
			--if CurrWpnM == nil then
			--	ResetPhysics()
			--end
			--UpdatePhysicsHandleLogic(pawn,delta)	
			UpdatePhysicsConstraintLogic(pawn)
			CounterMoveAffected(pawn)
		--	GenerateCollisionLogic(pawn)
		--	RotateMesh(pawn)
		end
		
		--AttackLogic(pawn,delta)
		--pawn.Mesh.AnimScriptInstance:SetRootMotionMode(0)
	--print(CurrWpnM:get_full_name())
end)


uevr.sdk.callbacks.on_post_engine_tick(
function(engine, delta)
	local player = api:get_player_controller(0)
	local pawn = player.Character
	if pawn~=nil then
	--UpdatePhysicsHandleLogic(pawn,delta)
	--UpdatePhysicsConstraintLogic(pawn)
	end

end)



uevr.sdk.callbacks.on_xinput_get_state(
function(retval, user_index, state)
	
	local fpawn =api:get_local_pawn(0)

	UpdateInput(state,fpawn)
		
end)


