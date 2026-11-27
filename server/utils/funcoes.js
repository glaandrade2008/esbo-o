// FUNÇÕES AUXILIARES USADAS NOS CONTROLLERS E NAS PÁGINAS

// LÊ UM CAMPO DE TEXTO SEM ESPAÇOS NAS PONTAS
const texto = (valor) => typeof valor === "string" ? valor.trim() : ""

const somenteNumeros = (valor) => texto(valor).replace(/\D/g, "")

// LGPD: NAS LISTAGENS O CPF APARECE PARCIALMENTE OCULTO
const mascararCpf = (cpf) =>
    cpf && cpf.length === 11 ? `***.${cpf.slice(3, 6)}.${cpf.slice(6, 9)}-**` : "-"

const formatarTelefone = (t) =>
    t && t.length >= 10 ? `(${t.slice(0, 2)}) ${t.slice(2, -4)}-${t.slice(-4)}` : t

// AAAA-MM-DD -> DD/MM/AAAA
const formatarData = (data) => data.split("-").reverse().join("/")

// DATA DE HOJE NO FORMATO AAAA-MM-DD (HORÁRIO DO COMPUTADOR)
const hoje = () => {
    const d = new Date()
    const mes = String(d.getMonth() + 1).padStart(2, "0")
    const dia = String(d.getDate()).padStart(2, "0")
    return `${d.getFullYear()}-${mes}-${dia}`
}

// RETORNA A MENSAGEM DE ERRO, OU NULL SE A DATA FOR VÁLIDA
const erroData = (data) => {
    const d = new Date(`${data}T00:00:00Z`)

    if (!/^\d{4}-\d{2}-\d{2}$/.test(data) || isNaN(d) || d.toISOString().slice(0, 10) !== data) {
        return "Informe uma data válida."
    }
    if (data < hoje()) {
        return "A data não pode ser anterior a hoje."
    }
    return null
}

module.exports = {
    texto, somenteNumeros, mascararCpf, formatarTelefone, formatarData, hoje, erroData
}
