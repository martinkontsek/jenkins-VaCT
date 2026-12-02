from flask import Flask, request, render_template

app = Flask(__name__)

@app.route("/")
def index():
    #return "You are opening the page from {}. \n".format(request.remote_addr)
    return render_template("index.html", request=request)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)