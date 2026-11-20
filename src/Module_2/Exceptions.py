class InvalidSaleryError(Exception):
    pass

class InvalidAgeError(Exception):
    pass


def calculate(salery):
    if salery<=0:
        raise InvalidSaleryError("Salery must be greater than zero")
    print("Employee salery", salery)

def calculate1(age):
    if age<0:
        raise InvalidAgeError("Age must be greater than zero")

try:
    calculate (500)

except InvalidSaleryError as error:
    print("Error:", error)

try:
    calculate1(-10)
except InvalidAgeError as error:
    print("Error:", error)