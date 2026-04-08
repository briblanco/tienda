//hacer pruebas
//usar funcion fetch
fetch("http://localhost:3000/tienda", {
    method: "POST",
    headers: {
        "Content-Type": 'application/json'
    },
    body: JSON.stringify({
        username: "muffins",
        email: "muffins@gmail.com"
    })
}).then(res => res.json()).then(data => console.log(data));
