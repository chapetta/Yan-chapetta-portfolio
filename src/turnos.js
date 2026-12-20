// Variações da manhã frente ao outro período. Os valores vêm de comparar_turnos.sql.
const modes = {
  pareados: {
    v: [-9.8, 6.5, -4.0],
    n: "23 dias · 46 turnos · 422 corridas",
    t: "Nos mesmos dias, o valor maior por corrida não compensou a redução nas corridas por hora."
  },
  geral: {
    v: [-7.3, -1.7, -8.8],
    n: "41 dias · 64 turnos · 564 corridas",
    t: "Incluindo dias com apenas um turno, a diferença na receita por hora passa de 4,0% para 8,8%. O valor médio por corrida também muda de direção."
  }
}

function show(key) {
  const sample = modes[key]
  document.querySelectorAll(".tabs button").forEach(button => {
    button.setAttribute("aria-pressed", String(button.id === key))
  })
  document.querySelectorAll(".mark span").forEach((bar, i) => {
    const value = sample.v[i]
    bar.style.width = Math.abs(value) * 3.125 + "%"
    bar.classList.toggle("pos", value > 0)
    const number = Math.abs(value).toFixed(1).replace(".", ",")
    bar.firstElementChild.textContent = (value > 0 ? "+" : "−") + number + "%"
  })
  document.getElementById("counts").textContent = sample.n
  document.getElementById("why").textContent = sample.t
}

Object.keys(modes).forEach(key => {
  document.getElementById(key).onclick = () => show(key)
})
show("pareados")
