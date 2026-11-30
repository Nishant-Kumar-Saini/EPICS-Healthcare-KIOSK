from flask import Flask, request, jsonify, send_from_directory
from flask_cors import CORS
from db import get_db

app = Flask(__name__)
CORS(app)

@app.route("/login", methods=["POST"])
def login():

    data = request.json
    reg = data["registration_number"]
    password = data["password"]

    db = get_db()
    cur = db.cursor(dictionary=True)

    cur.execute("""
        SELECT * FROM login_credentials
        WHERE registration_number=%s AND password=%s
    """, (reg, password))

    user = cur.fetchone()

    cur.close()
    db.close()

    if user:
        return jsonify({"status": "success"})
    else:
        return jsonify({"status": "failed"}), 401


@app.route("/student/<reg_no>", methods=["GET"])
def get_student(reg_no):

    db = get_db()
    cur = db.cursor(dictionary=True)

    cur.execute("SELECT * FROM students WHERE registration_number=%s", (reg_no,))
    student = cur.fetchone()

    cur.close()
    db.close()

    return jsonify(student)


@app.route("/vitals", methods=["POST"])
def upload_vitals():

    data = request.json

    reg = data["registration_number"]
    heart = data["heart_rate"]
    spo2 = data["spo2"]
    temp = data["temperature"]

    db = get_db()
    cur = db.cursor()

    cur.execute("""
        INSERT INTO health_sessions (registration_number)
        VALUES (%s)
    """, (reg,))

    session_id = cur.lastrowid

    cur.execute("""
        INSERT INTO vitals (session_id, heart_rate, spo2, temperature)
        VALUES (%s,%s,%s,%s)
    """, (session_id, heart, spo2, temp))

    db.commit()
    cur.close()
    db.close()

    return jsonify({"status": "vitals_saved"})


@app.route("/latest/<reg_no>", methods=["GET"])
def latest_vitals(reg_no):

    db = get_db()
    cur = db.cursor(dictionary=True)

    cur.execute("""
        SELECT v.*
        FROM vitals v
        JOIN health_sessions h ON v.session_id = h.session_id
        WHERE h.registration_number=%s
        ORDER BY v.vital_id DESC
        LIMIT 1
    """, (reg_no,))

    data = cur.fetchone()

    cur.close()
    db.close()

    return jsonify(data if data else {})


# ---------------- SESSION HISTORY ----------------
@app.route("/history/<reg_no>", methods=["GET"])
def history(reg_no):

    db = get_db()
    cur = db.cursor(dictionary=True)

    cur.execute("""
        SELECT * FROM health_sessions
        WHERE registration_number=%s
        ORDER BY session_id DESC
    """, (reg_no,))

    sessions = cur.fetchall()

    cur.close()
    db.close()

    return jsonify(sessions)


# ---------------- EMERGENCY TRIGGER ----------------
@app.route("/emergency", methods=["POST"])
def emergency():

    data = request.json
    reg = data["registration_number"]
    reason = data["reason"]

    db = get_db()
    cur = db.cursor()

    cur.execute("""
        INSERT INTO emergency_logs (registration_number, reason)
        VALUES (%s,%s)
    """, (reg, reason))

    db.commit()
    cur.close()
    db.close()

    return jsonify({"status": "emergency_logged"})


# ---------------- REPORT / RECOMMENDATIONS ----------------
@app.route("/recommendation/<reg_no>", methods=["GET"])
def recommendation(reg_no):

    db = get_db()
    cur = db.cursor(dictionary=True)

    cur.execute("""
        SELECT * FROM vitals v
        JOIN health_sessions h ON v.session_id = h.session_id
        WHERE h.registration_number=%s
        ORDER BY v.vital_id DESC LIMIT 1
    """, (reg_no,))

    vitals = cur.fetchone()

    cur.close()
    db.close()

    if not vitals:
        return jsonify({"vitals":{}, "recommendations":["No data available"]})

    suggestions = []

    if vitals["temperature"] > 37.5:
        suggestions.append("Possible fever. Stay hydrated.")

    if vitals["heart_rate"] > 110:
        suggestions.append("High heart rate detected.")

    if vitals["spo2"] < 94:
        suggestions.append("Low oxygen level. Seek medical help.")

    if not suggestions:
        suggestions.append("Vitals normal.")

    return jsonify({
        "vitals": vitals,
        "recommendations": suggestions
    })

@app.route("/")
def serve_index():
    return send_from_directory(".", "index.html")

@app.route("/<path:path>")
def serve_files(path):
    return send_from_directory(".", path)

if __name__ == "__main__":
    app.run(debug=True, host="0.0.0.0", port=5000)
