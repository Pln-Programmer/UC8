import UsuarioController from "../controllers/UsuarioController.js";
import express from "express"
const router = express.Router();

router.get("/", UsuarioController.listar)
router.post("/criar", UsuarioController.criar,)

export default router