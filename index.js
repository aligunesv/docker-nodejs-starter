const express = require('express');
const app = express();
const PORT = 3000;

app.get('/', (req, res) => {
  res.send('Hello! This Node.js project is runs in a Docker container!');
});

app.listen(PORT, () => {
  console.log(`Server is running on ${PORT} port...`);
});
