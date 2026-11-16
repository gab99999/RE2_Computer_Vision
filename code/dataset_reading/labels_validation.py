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
            raise ValueError('Tipo de tela não identificado')