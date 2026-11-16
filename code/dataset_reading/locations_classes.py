from dataclasses import dataclass
from typing import Dict, Optional, Tuple, Union


@dataclass(frozen=True)
class LocationId:
    """Identificador único composto por Stage e Room (armazenados como inteiros)."""
    stage: int
    room: int

    def __str__(self) -> str:
        return f"{self.stage}-{self.room:02X}"


class LocationRegistry:
    """Mapeia tuplas (stage, room) para os respectivos nomes das localizações."""

    _LOCATIONS: Dict[LocationId, str] = {
        # Stage 0
        LocationId(0, 0x00): "Scenario 1 Start",
        LocationId(0, 0x01): "Gun Shop",
        LocationId(0, 0x02): "Alley",
        LocationId(0, 0x03): "Outside the R.P.D.",
        LocationId(0, 0x04): "Scenario 2 Start",
        LocationId(0, 0x05): "Outside the R.P.D. - Scenario 2",
        LocationId(0, 0x06): "Cabin",
        LocationId(0, 0x07): "Behind the R.P.D.",
        LocationId(0, 0x08): "Roof",
        LocationId(0, 0x09): "2F Rear Entrance",
        LocationId(0, 0x0A): "Helicopter Hallway",
        LocationId(0, 0x0B): "Art Storage Room",
        LocationId(0, 0x0C): "2F Stairs",
        LocationId(0, 0x0D): "Chief's Hallway",
        LocationId(0, 0x0E): "Museum Room",
        LocationId(0, 0x0F): "2F Save Room",
        LocationId(0, 0x10): "Hall 2F",
        LocationId(0, 0x11): "Clock Room",
        LocationId(0, 0x12): "Library",
        LocationId(0, 0x13): "Blue Coke Hallway",
        LocationId(0, 0x14): "S.T.A.R.S. Hallway",
        LocationId(0, 0x15): "S.T.A.R.S. Room",
        LocationId(0, 0x16): "Right Stairs",
        LocationId(0, 0x17): "Hall 3F",
        LocationId(0, 0x18): "Raccoon City 1",
        LocationId(0, 0x19): "Raccoon City 2",
        LocationId(0, 0x1A): "Inside Bus",
        LocationId(0, 0x1B): "Raccoon City 3",
        LocationId(0, 0x1C): "Nothing/Crash Bug",
        LocationId(0, 0x1D): "Alley (RE2 Preview Disc Version-No Map)",

        # Stage 1
        LocationId(1, 0x00): "Hall 1F",
        LocationId(1, 0x01): "Waiting Room",
        LocationId(1, 0x02): "West Office",
        LocationId(1, 0x03): "Filing Room",
        LocationId(1, 0x04): "Licker Hallway",
        LocationId(1, 0x05): "Boarded-Up Hallway",
        LocationId(1, 0x06): "Meeting Room",
        LocationId(1, 0x07): "1F Stairs Hallway",
        LocationId(1, 0x08): "Darkroom",
        LocationId(1, 0x09): "Locker Room",
        LocationId(1, 0x0A): "Recess Hallway",
        LocationId(1, 0x0B): "East Office",
        LocationId(1, 0x0C): "East Hallway",
        LocationId(1, 0x0D): "Press Conference Room",
        LocationId(1, 0x0E): "Interrogation Room",
        LocationId(1, 0x0F): "Right Stairs Hallway",
        LocationId(1, 0x10): "Night Duty Room",
        LocationId(1, 0x11): "Basement",
        LocationId(1, 0x12): "Basement Trench",
        LocationId(1, 0x13): "Generator Room",
        LocationId(1, 0x14): "Weapons Cache",
        LocationId(1, 0x15): "Autopsy Room",
        LocationId(1, 0x16): "Basement Parking Lot",
        LocationId(1, 0x17): "Nothing/Crash Bug",
        LocationId(1, 0x18): "Nothing/Crash Bug",
        LocationId(1, 0x19): "Cellblock Hallway",
        LocationId(1, 0x1A): "Kennel",
        LocationId(1, 0x1B): "Chief's Office",

        # Stage 2
        LocationId(2, 0x00): "Chief's Secret Room",
        LocationId(2, 0x01): "Cellblock",
        LocationId(2, 0x02): "Sewage Disposal Hallway 1",
        LocationId(2, 0x03): "Leon's Boss Room (Chess Plug Room)",
        LocationId(2, 0x04): "Leon's Sewer Entrance",
        LocationId(2, 0x05): "Sewage Disposal",
        LocationId(2, 0x06): "Sewage Disposal Tank Room",
        LocationId(2, 0x07): "Construction Hallway",
        LocationId(2, 0x08): "Hidden Corridor",
        LocationId(2, 0x09): "Claire's Boss Room",
        LocationId(2, 0x0A): "Claire's Sewer Entrance",
        LocationId(2, 0x0B): "Sewage Disposal Hallway 2",
        LocationId(2, 0x0C): "Sewer Save Room West",
        LocationId(2, 0x0D): "Sewer Save Room East",

        # Stage 3
        LocationId(3, 0x00): "Branching-Off Corridor",
        LocationId(3, 0x01): "Management Room South",
        LocationId(3, 0x02): "Sewer Hallway 1",
        LocationId(3, 0x03): "Management Room North",
        LocationId(3, 0x04): "Sewer Hallway 2",
        LocationId(3, 0x05): "Sewer Hallway 3",
        LocationId(3, 0x06): "Nothing/Crash Bug",
        LocationId(3, 0x07): "Sewer Hallway 4",
        LocationId(3, 0x08): "Bridge Chamber 1F",
        LocationId(3, 0x09): "Bridge Chamber 2F",
        LocationId(3, 0x0A): "Crocodile Corridor",
        LocationId(3, 0x0B): "Fan Corridor",
        LocationId(3, 0x0C): "Dust Chute",
        LocationId(3, 0x0D): "Cave",
        LocationId(3, 0x0E): "Sky Tram Platform - Sewer",
        LocationId(3, 0x0F): "Air Vent",
        LocationId(3, 0x10): "Garbage Room",

        # Stage 4
        LocationId(4, 0x00): "Inside Sky Tram",
        LocationId(4, 0x01): "Sky Tram Platform - Factory",
        LocationId(4, 0x02): "Basement Corridor 1",
        LocationId(4, 0x03): "Panel Room",
        LocationId(4, 0x04): "Turntable Platform (Turntable Up)",
        LocationId(4, 0x05): "Inside Turntable",
        LocationId(4, 0x06): "Turntable Platform (Turntable Down)",
        LocationId(4, 0x07): "Turntable Control Room",
        LocationId(4, 0x08): "Basement Coridoor 2",
        LocationId(4, 0x09): "Turntable Going Down",

        # Stage 5
        LocationId(5, 0x00): "Turntable (Laboratory 1)",
        LocationId(5, 0x01): "Elevator",
        LocationId(5, 0x02): "Laboratory Corridor",
        LocationId(5, 0x03): "Pump Room",
        LocationId(5, 0x04): "Power Room - Top",
        LocationId(5, 0x05): "Power Room - Bottom",
        LocationId(5, 0x06): "Turntable (Laboratory 2)",
        LocationId(5, 0x07): "Guardroom",
        LocationId(5, 0x08): "Main Shaft A",
        LocationId(5, 0x09): "Private Quarters 1",
        LocationId(5, 0x0A): "Private Quarters 2",
        LocationId(5, 0x0B): "Left Hallway",
        LocationId(5, 0x0C): "Right Hallway",
        LocationId(5, 0x0D): "Frozen Room",
        LocationId(5, 0x0E): "Plant Ladder Room",
        LocationId(5, 0x0F): "G-Capsule Room",
        LocationId(5, 0x10): "VAM Room",
        LocationId(5, 0x11): "Main Shaft B",
        LocationId(5, 0x12): "Laboratory Control Room",
        LocationId(5, 0x13): "Computer Room",
        LocationId(5, 0x14): "Laboratory Hallway",
        LocationId(5, 0x15): "William Birkin's Lab",
        LocationId(5, 0x16): "MO Disk Verification Hallway",
        LocationId(5, 0x17): "Scenario 1 Last Boss Room",

        # Stage 6
        LocationId(6, 0x00): "Train Platform Entrance",
        LocationId(6, 0x01): "Train Platform",
        LocationId(6, 0x02): "Scenario 2 Last Boss Room",
        LocationId(6, 0x03): "Inside Train",
        LocationId(6, 0x04): "Train Storage Area",
    }

    @classmethod
    def get_name(cls, location: Tuple[Union[int, str], Union[int, str]]) -> Optional[str]:
        """
        Recebe uma tupla (stage, room) e retorna o nome da localização.
        - Se 'room' for int (ex: 0x10 ou 16), usa o valor numérico direto.
        - Se 'room' for str vinda de CSV (ex: '10', '0x10', '0A'), converte explicitamente em base 16.
        """
        raw_stage, raw_room = location

        stage = int(raw_stage) if isinstance(raw_stage, str) else raw_stage
        room = int(raw_room.strip(), 16) if isinstance(raw_room, str) else raw_room

        return cls._LOCATIONS.get(LocationId(stage, room))