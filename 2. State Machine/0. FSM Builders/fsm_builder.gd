class_name FSMBuilder
extends RefCounted

static func build_fsm(owner: Node) -> StateMachine:
	var fsm: StateMachine
	fsm = StateMachine.new(owner)
	
	var movement = MovementRoot.new(owner)
	var posture = PostureRoot.new(owner)
	var combat = CombatRoot.new(owner)
	
	var grounded = GroundedState.new(owner)
	var airborne = AirborneState.new(owner)
	
	var stance = StanceState.new(owner)
	
	var gun = CombatGunState.new(owner)
	
	
	
	fsm.add_root(movement)
	fsm.add_root(posture)
	fsm.add_root(combat)
	
	movement.add_child(grounded)
	movement.add_child(airborne)
	
	posture.add_child(stance)
	
	combat.add_child(gun)
	
	
	
	grounded.add_child(IdleState.new(owner))
	grounded.add_child(WalkState.new(owner))
	grounded.add_child(SprintState.new(owner))
	
	airborne.add_child(JumpState.new(owner))
	airborne.add_child(RiseState.new(owner))
	airborne.add_child(FallState.new(owner))
	airborne.add_child(FastFallState.new(owner))
	
	stance.add_child(StandState.new(owner))
	stance.add_child(CrouchState.new(owner))
	stance.add_child(SlideState.new(owner))
	
	gun.add_child(CombatIdleState.new(owner))
	gun.add_child(CombatReloadState.new(owner))
	gun.add_child(CombatShootState.new(owner))
	
	
	
	movement.change_child("Grounded")
	grounded.change_child("Idle")
	
	posture.change_child("Stance")
	stance.change_child("Stand")
	
	combat.change_child("Gun")
	gun.change_child("CombatIdle")
	
	
	
	return fsm
