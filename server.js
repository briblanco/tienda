//Lo primero es importar las librerias
const express = require('express');
const {Pool} = require('pg');
const cors = require('cors');


//Inicializar la app
const app= express();


// middleware para que nos devuelva la información en JSON
app.use(express.json());


// middleware para poder aceptar solicitudes externas
app.use(cors());


//Vamos a hacer la conexión a la base de datos
const pool= new Pool({
    user: 'postgres',
    host: 'localhost',
    database: 'tienda.db.sql',
    password: '12345678',
    port: 5432
});




//VAMOS A HACER LAS RUTAS DEL API


//Aviso de funcionamiento correcto del API
app.get('/', async(req,res) => {
    try {
        res.json({mensaje: 'Api funcionando correctamente!'});
    } catch (error) {
       
    }
});


//Para obtener todas las categorias
app.get('/categorias', async(req,res) => {
    try {
        const result= await pool.query('select * from categorias');
        res.json(result.rows);
    } catch (error) {
        res.status(500).json({ error: error.message});
    }
});


//Para obtener todos los proveedores
app.get('/proveedores', async(req,res) => {
    try {
        const result= await pool.query('select * from proveedores');
        res.json(result.rows);
    } catch (error) {
        res.status(500).json({ error: error.message});
    }
});


//Para obtener todos los usuarios
app.get('/usuarios', async(req,res) => {
    try {
        const result= await pool.query('select * from usuarios');
        res.json(result.rows);
    } catch (error) {
        res.status(500).json({ error: error.message});
    }
});


//Para obtener todos los productos
app.get('/productos', async(req,res) => {
    try {
        const result= await pool.query('select * from productos');
        res.json(result.rows);
    } catch (error) {
        res.status(500).json({ error: error.message});
    }
});

//Para obtener todos los compras
app.get('/compras', async(req,res) => {
    try {
        const result= await pool.query('select * from compras');
        res.json(result.rows);
    } catch (error) {
        res.status(500).json({ error: error.message});
    }
});

//RUTA PARA LOS POST
//crear nuevo usuario
app.post('/usuarios', async(req,res)=>{
    try {
        const{username, email}= req.body;
        const result= await pool.query(
            'INSERT INTO usuarios(username, email) VALUES ($1, $2)',
            [username, email]
        );

        res.json({
            mensaje: "USUARIO CREADO CORRECTAMENTE",
            usuario: result.rows[0]
        });
    } catch (error) {
        res.status(500).json({error: error.message});
    }
});

//Para probar el api vamos a arrancar el servidor
app.listen(3000, () => {
    console.log("Servidor corriendo en la ruta http://localhost:3000");
});

