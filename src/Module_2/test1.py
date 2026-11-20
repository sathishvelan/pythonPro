from dataclasses import dataclass


@dataclass
class Employee:

    employee_id: int
    employee_name: str
    department: str


emp = Employee(7540, "john", "Transport")

print (emp)
