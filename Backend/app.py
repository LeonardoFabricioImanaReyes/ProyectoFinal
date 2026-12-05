
from flask import Flask, render_template
import psycopg
import os

app = Flask(__name__)


# CONEXIÓN CON POSTGRESQL
def conectar():
    database_url = os.getenv("DATABASE_URL")

    if database_url:
        return psycopg.connect(database_url)

    return psycopg.connect(
        host="localhost",
        port="5432",
        dbname="Taller Automotriz Drive",
        user=os.getenv("DB_USER", "postgres"),
        password=os.getenv("DB_PASSWORD")
    )


# PÁGINA PRINCIPAL
@app.route("/")
def inicio():
    return render_template("index.html")


# PROBAR CONEXIÓN
@app.route("/probar-conexion")
def probar_conexion():
    try:
        with conectar() as conn:
            with conn.cursor() as cur:
                cur.execute("SELECT version();")
                resultado = cur.fetchone()

        return f"¡Conexión exitosa con PostgreSQL!<br>{resultado[0]}"

    except Exception as error:
        return f"Error de conexión: {error}", 500


# CONSULTAR CLIENTES
@app.route("/clientes")
def clientes():
    try:
        with conectar() as conn:
            with conn.cursor() as cur:
                cur.execute("""
                    SELECT id_cliente, nombre, apellido, telefono
                    FROM cliente
                    ORDER BY id_cliente;
                """)
                datos = cur.fetchall()

        return render_template("clientes.html", clientes=datos)

    except Exception as error:
        return f"Error al consultar clientes: {error}", 500


# CONSULTAR VEHÍCULOS
@app.route("/vehiculos")
def vehiculos():
    try:
        with conectar() as conn:
            with conn.cursor() as cur:
                cur.execute("""
                    SELECT a.placa, m.marca, m.nombre,
                           a.color, a.anio,
                           c.nombre, c.apellido
                    FROM auto AS a
                    INNER JOIN modelo AS m
                        ON a.id_modelo = m.id_modelo
                    INNER JOIN cliente AS c
                        ON a.id_dueno = c.id_cliente
                    ORDER BY a.placa;
                """)
                datos = cur.fetchall()

        return render_template("vehiculos.html", vehiculos=datos)

    except Exception as error:
        return f"Error al consultar vehículos: {error}", 500


# CONSULTAR SERVICIOS Y REPUESTOS
@app.route("/servicios")
def servicios():
    try:
        with conectar() as conn:
            with conn.cursor() as cur:
                cur.execute("""
                    SELECT s.id_servicio,
                           s.nombre,
                           c.nombre,
                           s.precio,
                           s.stock
                    FROM servicio AS s
                    INNER JOIN categoria AS c
                        ON s.id_categoria = c.id_categoria
                    ORDER BY s.id_servicio;
                """)
                datos = cur.fetchall()

        return render_template("servicios.html", servicios=datos)

    except Exception as error:
        return f"Error al consultar servicios: {error}", 500


# CONSULTAR VENTAS
@app.route("/ventas")
def ventas():
    try:
        with conectar() as conn:
            with conn.cursor() as cur:
                cur.execute("""
                    SELECT v.id_venta,
                           v.fecha,
                           v.estado,
                           e.nombre,
                           a.placa,
                           m.marca,
                           m.nombre,
                           v.adelanto,
                           f.total
                    FROM venta AS v
                    INNER JOIN empleado AS e
                        ON v.id_empleado = e.id_empleado
                    INNER JOIN auto AS a
                        ON v.placa = a.placa
                    INNER JOIN modelo AS m
                        ON a.id_modelo = m.id_modelo
                    LEFT JOIN factura AS f
                        ON v.id_venta = f.id_venta
                    ORDER BY v.fecha DESC, v.id_venta DESC;
                """)
                datos = cur.fetchall()

        return render_template("ventas.html", ventas=datos)

    except Exception as error:
        return f"Error al consultar ventas: {error}", 500


if __name__ == "__main__":
    app.run(debug=True)
