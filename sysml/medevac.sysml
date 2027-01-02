package Medevac {
    private import ScalarValues::*;
    private import RequirementDerivation::*;
    private import SequenceFunctions::*;
    private import RealFunctions::abs;

    // Structure
    part def Helicopter {
        attribute cruiseKnots : Real = 152.0;
    }
    part def Hospital;
    part def DispatchCenter;

    part def MedevacSystem {
        attribute percentUrgentOnTime : Real;
        attribute urgentFirst : Boolean;
        part dispatch : DispatchCenter;
        part helicopters : Helicopter[1..*];
        part mainHospital : Hospital;
        part forwardTeam : Hospital[0..1];
    }

    // One mission, in minutes
    part def Mission {
        attribute prepareMin : Real;
        attribute outboundMin : Real;
        attribute loadMin : Real;
        attribute inboundMin : Real;
        attribute handoffMin : Real;

        // 3 urgent, 2 priority, 1 routine
        attribute urgency : Integer;

        // Clock readings and the response time the model reports
        attribute requestedAt : Real;
        attribute startedAt : Real;
        attribute handedOffAt : Real;
        attribute returnedAt : Real;
        attribute responseMin : Real;

        // The system flying the mission and the hospital it delivers to
        ref part system : MedevacSystem;
        ref part destination : Hospital;
    }

    // Behavior
    state def HelicopterStates {
        entry; then idle;
        state idle;
        state preparing;
        state flyingToPickup;
        state loading;
        state flyingToHospital;
        state handingOff;
        state returning;

        transition first idle then preparing;
        transition first preparing then flyingToPickup;
        transition first flyingToPickup then loading;
        transition first loading then flyingToHospital;
        transition first flyingToHospital then handingOff;
        transition first handingOff then returning;
        transition first returning then idle;
    }

    // Mission requirement
    requirement def <'SYS-1'> GoldenHour {
        doc /* At least 75% of urgent patients shall be handed off at a hospital within 60 minutes of the request. */
        subject system : MedevacSystem;
        require constraint { system.percentUrgentOnTime >= 75.0 }
    }

    // Time budget derived from SYS-1
    requirement def <'SYS-1.1'> PrepareBudget {
        subject mission : Mission;
        require constraint { mission.prepareMin <= 20.0 }
    }
    requirement def <'SYS-1.2'> OutboundBudget {
        subject mission : Mission;
        require constraint { mission.outboundMin <= 15.0 }
    }
    requirement def <'SYS-1.3'> LoadBudget {
        subject mission : Mission;
        require constraint { mission.loadMin <= 10.0 }
    }
    requirement def <'SYS-1.4'> InboundBudget {
        subject mission : Mission;
        require constraint { mission.inboundMin <= 10.0 }
    }
    requirement def <'SYS-1.5'> HandoffBudget {
        subject mission : Mission;
        require constraint { mission.handoffMin <= 5.0 }
    }
    
    #derivation connection def GoldenHour_Derivation {
        end #original goldenHour : GoldenHour;
        end #derive prepare : PrepareBudget;
        end #derive outbound : OutboundBudget;
        end #derive load : LoadBudget;
        end #derive inbound : InboundBudget;
        end #derive handoff : HandoffBudget;
    }

    // Resilience requirements
    requirement def <'SYS-2'> ForwardTeamLoss {
        doc /* With the forward surgical team unavailable, at least 50% of urgent patients shall be handed off within 60 minutes. */
        subject system : MedevacSystem;
        assume constraint { isEmpty(system.forwardTeam) }
        require constraint { system.percentUrgentOnTime >= 50.0 }
    }
    requirement def <'SYS-3'> HelicopterLoss {
        doc /* With exactly one helicopter fewer than the starting fleet, the SYS-1 percentage shall fall by no more than 15 percentage points. */
        subject system : MedevacSystem;
        attribute startingFleet : Integer;
        attribute startingPercent : Real;
        assume constraint { size(system.helicopters) == startingFleet - 1 }
        require constraint { startingPercent - system.percentUrgentOnTime <= 15.0 }
    }

    // Model requirements
    requirement def <'MOD-1'> ResponseClock {
        doc /* The clock shall start at the request and stop at handoff. */
        subject mission : Mission;
        require constraint { mission.responseMin == mission.handedOffAt - mission.requestedAt }
    }
    requirement def <'MOD-2'> ForwardTeamClosure {
        doc /* Closing the forward team shall send patients to the main hospital. */
        subject mission : Mission;
        assume constraint { isEmpty(mission.system.forwardTeam) }
        require constraint { mission.destination == mission.system.mainHospital }
    }
    requirement def <'MOD-3'> HelicopterOccupancy {
        doc /* A helicopter shall serve one request at a time and be unavailable until it returns to base. */
        subject mission : Mission;
        // Last mission flown by the same helicopter
        ref part previous : Mission;
        require constraint { mission.startedAt >= previous.returnedAt }
    }
    requirement def <'MOD-4'> UrgentPriority {
        doc /* With urgent-first dispatch, a waiting urgent request shall go before waiting routine requests. */
        subject mission : Mission;
        // A routine request that is still waiting when the urgent one comes in
        ref part routine : Mission;
        assume constraint { mission.system.urgentFirst }
        assume constraint { mission.urgency == 3 and routine.urgency == 1 }
        assume constraint { routine.startedAt > mission.requestedAt }
        require constraint { mission.startedAt <= routine.startedAt }
    }
    requirement def <'MOD-5'> FixedSeedReproducibility {
        doc /* A fixed seed with the same inputs shall reproduce the same outputs. */
        subject system : MedevacSystem;
        // The same system run a second time
        attribute seed : Integer;
        attribute rerunSeed : Integer;
        attribute rerunPercent : Real;
        assume constraint { rerunSeed == seed }
        require constraint { rerunPercent == system.percentUrgentOnTime }
    }
    requirement def <'MOD-6'> IndependentAgreement {
        doc /* Results shall agree with the independent model within the tolerance in verification.md. */
        subject system : MedevacSystem;
        // Result from verification/reference_model.py for the same setup
        attribute independentPercent : Real;
        require constraint { abs(system.percentUrgentOnTime - independentPercent) <= 5.0 }
    }

    // Verification cases
    verification def <'T1'> SingleMissionOpen {
        doc /* 1 call, 1 helicopter, forward team open. Expected response time(s): 57.5 min. */
        subject mission: Mission;
        assert constraint teamOpen { notEmpty(mission.system.forwardTeam) }
        objective {
            // SYS-1.1, SYS-1.2, SYS-1.3, SYS-1.4, SYS-1.5
            verify requirement prepare : PrepareBudget;
            verify requirement outbound : OutboundBudget;
            verify requirement load : LoadBudget;
            verify requirement inbound : InboundBudget;
            verify requirement handoff : HandoffBudget;

            // MOD-1
            verify requirement clock : ResponseClock;
        }
    }
    verification def <'T2'> SingleMissionClosed {
        doc /* Same, forward team closed. Expected response time(s): 65.0 min. */
        subject mission : Mission;
        assert constraint teamClosed { isEmpty(mission.system.forwardTeam) }
        objective {
            // MOD-2
            verify requirement closure : ForwardTeamClosure;
        }
    }
    verification def <'T3'> TwoMissionsFirstCome {
        doc /* 2 calls, 1 helicopter, open, first come. Expected response time(s): 57.5, then 121.5 min. */
        subject mission : Mission;
        assert constraint oneHelicopter { size(mission.system.helicopters) == 1 }
        assert constraint teamOpen { notEmpty(mission.system.forwardTeam) }
        objective {
            // MOD-3
            verify requirement occupancy : HelicopterOccupancy;
        }
    }
    verification def <'T4'> ThreeMissionsUrgentFirst {
        doc /* 3 calls, 1 helicopter, open, urgent first. Expected response time(s): routine 57.5, urgent 120.5, routine 186.5 min. */
        subject mission : Mission;
        assert constraint oneHelicopter { size(mission.system.helicopters) == 1 }
        assert constraint teamOpen { notEmpty(mission.system.forwardTeam) }
        assert constraint urgentFirstOn { mission.system.urgentFirst }
        objective {
            // MOD-4
            verify requirement priority : UrgentPriority;
        }
    }
    verification def <'T5'> FixedSeedRepeat {
        doc /* Defaults, same fixed seed, run twice. Expected: identical outputs. */
        subject system : MedevacSystem;
        assert constraint twoHelicopters { size(system.helicopters) == 2 }
        assert constraint teamOpen { notEmpty(system.forwardTeam) }
        assert constraint firstCome { not system.urgentFirst }
        objective {
            // MOD-5
            verify requirement reproducibility : FixedSeedReproducibility;
        }
    }
    verification def <'T6'> ReferenceComparison {
        doc /* Defaults, 72 h, 100+ replications, for 1 to 4 helicopters with the forward team open and closed. Expected: mean percent on time within 5 points of the reference table. */
        subject system : MedevacSystem;
        assert constraint firstCome { not system.urgentFirst }
        objective {
            // MOD-6
            verify requirement agreement : IndependentAgreement;
        }
    }
}
