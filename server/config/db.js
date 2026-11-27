// IMPORTANDO O MÓDULO DO MYSQL PARA CONECTAR AO BANCO
const mysql = require("mysql2/promise")

// CRIA UMA POOL DE CONEXÕES
const pool = mysql.createPool({
    host: process.env.DB_HOST,
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    database: process.env.DB_NAME,
    waitForConnections: true,
    connectionLimit: 10,
    queueLimit: 0,
    // DEVOLVE AS DATAS COMO TEXTO (AAAA-MM-DD)
    dateStrings: true
})

module.exports = pool
