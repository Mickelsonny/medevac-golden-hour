package Medevac {
    private import ScalarValues::*;

    // Structure
    part def Helicopter {
        attribute cruiseKnots : Real = 152.0;
    }
    part def Hospital;
    part def DispatchCenter;

    part def MedevacSystem {
        attribute percentUrgentOnTime : Real;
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
        doc /* At least 75% of urgent patients are handed off within 60 minutes of the request. */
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

    // To do: add SYS-2, SYS-3 and a verification case for each test.
}
