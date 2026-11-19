from dataclasses import dataclass
from typing import Dict, Optional, Tuple, Union


@dataclass(frozen=True)
class LocationId:
    """Identificador único composto por Stage e Room (armazenados como inteiros)."""
    stage: int
    room: int

    def as_tuple(self) -> Tuple[int, int]:
        return (self.stage, self.room)

    def __str__(self) -> str:
        return f"{self.stage}-{self.room:02X}"


@dataclass(frozen=True)
class LocationInfo:
    """Representa uma localização completa com ID exclusivo, tupla (stage, room) e nome."""
    id: int
    location: Tuple[int, int]
    name: str


class LocationRegistry:
    """Mapeia bidirecionalmente tuplas (stage, room), IDs exclusivos e nomes de localização."""

    _RAW_ENTRIES: Tuple[Tuple[int, int, str], ...] = (
        # Stage 0
        (0, 0x00, "Scenario 1 Start"),
        (0, 0x01, "Gun Shop"),
        (0, 0x02, "Alley"),
        (0, 0x03, "Outside the R.P.D."),
        (0, 0x04, "Scenario 2 Start"),
        (0, 0x05, "Outside the R.P.D. - Scenario 2"),
        (0, 0x06, "Cabin"),
        (0, 0x07, "Behind the R.P.D."),
        (0, 0x08, "Roof"),
        (0, 0x09, "2F Rear Entrance"),
        (0, 0x0A, "Helicopter Hallway"),
        (0, 0x0B, "Art Storage Room"),
        (0, 0x0C, "2F Stairs"),
        (0, 0x0D, "Chief's Hallway"),
        (0, 0x0E, "Museum Room"),
        (0, 0x0F, "2F Save Room"),
        (0, 0x10, "Hall 2F"),
        (0, 0x11, "Clock Room"),
        (0, 0x12, "Library"),
        (0, 0x13, "Blue Coke Hallway"),
        (0, 0x14, "S.T.A.R.S. Hallway"),
        (0, 0x15, "S.T.A.R.S. Room"),
        (0, 0x16, "Right Stairs"),
        (0, 0x17, "Hall 3F"),
        (0, 0x18, "Raccoon City 1"),
        (0, 0x19, "Raccoon City 2"),
        (0, 0x1A, "Inside Bus"),
        (0, 0x1B, "Raccoon City 3"),
        (0, 0x1C, "Nothing/Crash Bug"),
        (0, 0x1D, "Alley (RE2 Preview Disc Version-No Map)"),

        # Stage 1
        (1, 0x00, "Hall 1F"),
        (1, 0x01, "Waiting Room"),
        (1, 0x02, "West Office"),
        (1, 0x03, "Filing Room"),
        (1, 0x04, "Licker Hallway"),
        (1, 0x05, "Boarded-Up Hallway"),
        (1, 0x06, "Meeting Room"),
        (1, 0x07, "1F Stairs Hallway"),
        (1, 0x08, "Darkroom"),
        (1, 0x09, "Locker Room"),
        (1, 0x0A, "Recess Hallway"),
        (1, 0x0B, "East Office"),
        (1, 0x0C, "East Hallway"),
        (1, 0x0D, "Press Conference Room"),
        (1, 0x0E, "Interrogation Room"),
        (1, 0x0F, "Right Stairs Hallway"),
        (1, 0x10, "Night Duty Room"),
        (1, 0x11, "Basement"),
        (1, 0x12, "Basement Trench"),
        (1, 0x13, "Generator Room"),
        (1, 0x14, "Weapons Cache"),
        (1, 0x15, "Autopsy Room"),
        (1, 0x16, "Basement Parking Lot"),
        (1, 0x17, "Nothing/Crash Bug"),
        (1, 0x18, "Nothing/Crash Bug"),
        (1, 0x19, "Cellblock Hallway"),
        (1, 0x1A, "Kennel"),
        (1, 0x1B, "Chief's Office"),

        # Stage 2
        (2, 0x00, "Chief's Secret Room"),
        (2, 0x01, "Cellblock"),
        (2, 0x02, "Sewage Disposal Hallway 1"),
        (2, 0x03, "Leon's Boss Room (Chess Plug Room)"),
        (2, 0x04, "Leon's Sewer Entrance"),
        (2, 0x05, "Sewage Disposal"),
        (2, 0x06, "Sewage Disposal Tank Room"),
        (2, 0x07, "Construction Hallway"),
        (2, 0x08, "Hidden Corridor"),
        (2, 0x09, "Claire's Boss Room"),
        (2, 0x0A, "Claire's Sewer Entrance"),
        (2, 0x0B, "Sewage Disposal Hallway 2"),
        (2, 0x0C, "Sewer Save Room West"),
        (2, 0x0D, "Sewer Save Room East"),

        # Stage 3
        (3, 0x00, "Branching-Off Corridor"),
        (3, 0x01, "Management Room South"),
        (3, 0x02, "Sewer Hallway 1"),
        (3, 0x03, "Management Room North"),
        (3, 0x04, "Sewer Hallway 2"),
        (3, 0x05, "Sewer Hallway 3"),
        (3, 0x06, "Nothing/Crash Bug"),
        (3, 0x07, "Sewer Hallway 4"),
        (3, 0x08, "Bridge Chamber 1F"),
        (3, 0x09, "Bridge Chamber 2F"),
        (3, 0x0A, "Crocodile Corridor"),
        (3, 0x0B, "Fan Corridor"),
        (3, 0x0C, "Dust Chute"),
        (3, 0x0D, "Cave"),
        (3, 0x0E, "Sky Tram Platform - Sewer"),
        (3, 0x0F, "Air Vent"),
        (3, 0x10, "Garbage Room"),

        # Stage 4
        (4, 0x00, "Inside Sky Tram"),
        (4, 0x01, "Sky Tram Platform - Factory"),
        (4, 0x02, "Basement Corridor 1"),
        (4, 0x03, "Panel Room"),
        (4, 0x04, "Turntable Platform (Turntable Up)"),
        (4, 0x05, "Inside Turntable"),
        (4, 0x06, "Turntable Platform (Turntable Down)"),
        (4, 0x07, "Turntable Control Room"),
        (4, 0x08, "Basement Coridoor 2"),
        (4, 0x09, "Turntable Going Down"),

        # Stage 5
        (5, 0x00, "Turntable (Laboratory 1)"),
        (5, 0x01, "Elevator"),
        (5, 0x02, "Laboratory Corridor"),
        (5, 0x03, "Pump Room"),
        (5, 0x04, "Power Room - Top"),
        (5, 0x05, "Power Room - Bottom"),
        (5, 0x06, "Turntable (Laboratory 2)"),
        (5, 0x07, "Guardroom"),
        (5, 0x08, "Main Shaft A"),
        (5, 0x09, "Private Quarters 1"),
        (5, 0x0A, "Private Quarters 2"),
        (5, 0x0B, "Left Hallway"),
        (5, 0x0C, "Right Hallway"),
        (5, 0x0D, "Frozen Room"),
        (5, 0x0E, "Plant Ladder Room"),
        (5, 0x0F, "G-Capsule Room"),
        (5, 0x10, "VAM Room"),
        (5, 0x11, "Main Shaft B"),
        (5, 0x12, "Laboratory Control Room"),
        (5, 0x13, "Computer Room"),
        (5, 0x14, "Laboratory Hallway"),
        (5, 0x15, "William Birkin's Lab"),
        (5, 0x16, "MO Disk Verification Hallway"),
        (5, 0x17, "Scenario 1 Last Boss Room"),

        # Stage 6
        (6, 0x00, "Train Platform Entrance"),
        (6, 0x01, "Train Platform"),
        (6, 0x02, "Scenario 2 Last Boss Room"),
        (6, 0x03, "Inside Train"),
        (6, 0x04, "Train Storage Area"),
    )

    _BY_KEY: Dict[LocationId, LocationInfo] = {
        LocationId(stage, room): LocationInfo(
            id=idx,
            location=(stage, room),
            name=name,
        )
        for idx, (stage, room, name) in enumerate(_RAW_ENTRIES)
    }

    _BY_ID: Dict[int, LocationInfo] = {
        info.id: info for info in _BY_KEY.values()
    }

    @staticmethod
    def _normalize_key(location: Tuple[Union[int, str], Union[int, str]]) -> LocationId:
        raw_stage, raw_room = location
        stage = int(raw_stage.strip()) if isinstance(raw_stage, str) else raw_stage
        room = int(raw_room.strip(), 16) if isinstance(raw_room, str) else raw_room
        return LocationId(stage, room)

    @classmethod
    def get_id(cls, location: Tuple[Union[int, str], Union[int, str]]) -> Optional[int]:
        """1. Recebe (stage, room) e retorna o ID numérico exclusivo correspondente."""
        info = cls._BY_KEY.get(cls._normalize_key(location))
        return info.id if info is not None else None

    @classmethod
    def get_name(cls, location: Tuple[Union[int, str], Union[int, str]]) -> Optional[str]:
        """2. Recebe (stage, room) e retorna diretamente o nome da localização."""
        info = cls._BY_KEY.get(cls._normalize_key(location))
        return info.name if info is not None else None

    @classmethod
    def get_by_id(cls, location_id: int) -> Optional[LocationInfo]:
        """3. Recebe o ID exclusivo e retorna o LocationInfo com a tupla original e o nome."""
        return cls._BY_ID.get(location_id)

    @classmethod
    def get_tuple_and_name(cls, location_id: int) -> Optional[Tuple[Tuple[int, int], str]]:
        """3 (alternativo). Recebe o ID exclusivo e retorna ((stage, room), name)."""
        info = cls._BY_ID.get(location_id)
        return (info.location, info.name) if info is not None else None
