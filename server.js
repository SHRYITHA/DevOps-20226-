const express = require("express");
require("dotenv").config();

const app = express();

const PORT = process.env.PORT || 3000;

app.get("/", (req,res)=>{
    res.send("Personal Finance Tracker API Running");
});

app.listen(PORT, ()=>{
    console.log(`Server running on ${PORT}`);
});