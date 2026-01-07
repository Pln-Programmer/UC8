import UsuarioModel from "../models/UsearioModel.js"

export default class UsuarioController{
    
    static async listar(req,res){
        try {
            const result = await UsuarioModel.listarTodos();
            if(!result.rows || result.rows.length == 0){
                res.status(404).json({msg: "Nenhum usuário no banco!"})
            }
            res.status(200).json({msg: "Usuários encontrados!, result.rows"});
        } catch (error) {
            res.status(500).json({msg: "Erro no listar!", erro:error.message});
        }
    }

   static async criar(req,res){
        try {
            const { nome, email} = req.body;
            if(!nome || !email){
                res.status(400).json({msg: "Os dados devem ser preechidos."})
            }
            const result = await UsuarioModel.criar(nome, email);
            if(result){
                res.status(200).json({msg: "Usuários Cadastrado"});
            }
            
        } catch (error) {
            res.status(500).json({msg: "Erro no criar!", erro:error.message});
        }
    }
}