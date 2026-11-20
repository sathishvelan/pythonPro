def my_decorator(func):

    def wrapper():
        print("Before function execution")
        func()
        print("After function exceution")

    return wrapper
@my_decorator
def welcome():
    print ("welcome cyient")

welcome()

@my_decorator
def Addit():
    print("Addition to cyient")

Addit()