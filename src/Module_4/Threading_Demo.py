#without Threading:
'''
import time

def Task1():
    for i in range(5):
        print("Task 1 - Iteration", i + 1)
        time.sleep(1)
def Task2():
    for i in range(5):
        print("Task 2 - Iteration", i + 1)
        time.sleep(1)

Task1()
Task2() '''

#with Threading: tasks will be executed simultaneously by sharing meemory and resources of the main thread.
import threading
import time

def Task1():
    for i in range(5):
        print("Task 1 - Iteration", i + 1)
        time.sleep(1)
def Task2():
    for i in range(5):
        print("Task 2 - Iteration", i + 1)
        time.sleep(1)
t1=threading.Thread(target=Task1)
t2=threading.Thread(target=Task2)
t1.start()
t2.start()
t1.join()
t2.join()