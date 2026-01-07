import express from "express"
import "dotenv/config"
import UsuarioRoutes from "./src/routes/UsuarioRoutes.js"

const app = express();
const port = process.env.port

app.use(express.json())
app.use("/usuarios", UsuarioRoutes)

app.listen(port, ()=>{
    console.log(`Aplicacão rodando em http://localhost:${port}`)
})