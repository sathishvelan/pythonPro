#Multiprocessing - Tasks will be executed in parallel without sharing memory and resources of the main process. Each process has its own memory space and resoureces. 
# It is more efficient than threading for CPU-bound tasks, but it has more overhead due to the need for inter-process communication and data serialization.
import multiprocessing
import time

def Task1():
    for i in range(5):
        print("Task 1 - Iteration", i + 1)
        time.sleep(1)
def Task2():
    for i in range(5):
        print("Task 2 - Iteration", i + 1)
        time.sleep(1)

if __name__ == "__main__":
    p1 = multiprocessing.Process(target=Task1)
    p2 = multiprocessing.Process(target=Task2)
    p1.start()
    p2.start()
    p1.join()
    p2.join()

    print("All tasks are completed.")