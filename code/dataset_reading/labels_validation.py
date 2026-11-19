def validate_screen(type):
    match type:
        case 'gameplay':
            return 0
        case 'menu':
            return 1
        case 'transition':
            return 2
        case 'other':
            return 3
        case _:
            raise ValueError('Screen type wasnt identified.')

def validate_location_id(id, stage_valid, room_valid):
    if id is None:
        raise ValueError('ID cant be none.')
    