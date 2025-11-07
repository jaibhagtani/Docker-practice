const express = require("express");
const { default: connectDB } = require("./db");

const app = express();


connectDB();
app.get("/", (req, res) => {
    res.send("Hello ji");
});

app.listen(3000);
