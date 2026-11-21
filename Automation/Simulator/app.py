from flask import Flask, jsonify, request
app=Flask(__name__)

equipment = {
    101:{
        "id":101,
        "name":"Flight Control Unit",
        "type":"FCU",
        "status":"Operational"
    },
    102:{"id":102, "name":"Navigation System","type":"NS", "status":"Operational"}

}


@app.get("/api/equipment")
def get_equipment():
    return jsonify(list(equipment.values())), 200

if __name__=="__main__":
    app.run(port=2000, debug=False)