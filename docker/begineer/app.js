const express = require("express");

const app = express();

app.get("/", (req, res) => {
    res.send("Hello! Docker practice started successfully.");
});

app.get("/health", (req, res) => {
    res.json({
        status: "UP",
        application: "Docker Practice"
    });
});

app.listen(3000, "0.0.0.0", () => {
    console.log("Application running on port 3000");
});