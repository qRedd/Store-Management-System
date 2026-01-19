from flask import Flask, render_template, request, redirect, url_for, flash
from flask_sqlalchemy import SQLAlchemy
from urllib.parse import quote_plus
from datetime import datetime
from sqlalchemy.exc import IntegrityError
from sqlalchemy import or_

app = Flask(__name__)
app.secret_key = 'techshop_secret_key'

# --- CONFIGURARE BAZA DE DATE ---
parola_encoded = quote_plus('parola')
app.config['SQLALCHEMY_DATABASE_URI'] = f'mysql+pymysql://root:{parola_encoded}@127.0.0.1/proiect_magazin'
app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False

db = SQLAlchemy(app)

# --- MODELE ---

class Produs(db.Model):
    __tablename__ = 'produse'
    id_produs = db.Column(db.Integer, primary_key=True)
    denumire = db.Column(db.String(100), nullable=False)
    pret = db.Column(db.Numeric(19, 4), nullable=False)
    categorie = db.Column(db.String(50))
    descriere = db.Column(db.Text)
    stoc = db.Column(db.Integer, nullable=False, default=0)
    
    comenzi = db.relationship('Comanda', backref='produs_comandat', lazy=True)

class Client(db.Model):
    __tablename__ = 'clienti'
    id_client = db.Column(db.Integer, primary_key=True)
    nume = db.Column(db.String(50), nullable=False)
    prenume = db.Column(db.String(50), nullable=False)
    email = db.Column(db.String(100), nullable=False, unique=True)
    telefon = db.Column(db.String(15), nullable=False)
    adresa = db.Column(db.String(100))
    
    comenzi = db.relationship('Comanda', backref='client_comanda', lazy=True)

class Comanda(db.Model):
    __tablename__ = 'comenzi'
    id_comanda = db.Column(db.Integer, primary_key=True)
    id_client = db.Column(db.Integer, db.ForeignKey('clienti.id_client'), nullable=False)
    id_produs = db.Column(db.Integer, db.ForeignKey('produse.id_produs'), nullable=False)
    cantitate = db.Column(db.Integer, default=1, nullable=False)
    data_plasarii = db.Column(db.DateTime, default=datetime.utcnow)
    status_comanda = db.Column(db.Enum('In procesare', 'Expediata', 'Livrata', 'Anulata'), default='In procesare')
    metoda_plata = db.Column(db.Enum('Card', 'Ramburs', 'OP'), default='Ramburs')

# --- HELPER FUNCTION ---

def executa_actiune_bd(actiune, mesaj_succes, redirect_catre, **kwargs):
    """
    Gestionează tranzacțiile SQL (commit/rollback).
    Asigură integritatea datelor: ori se salvează totul, ori nimic.
    """
    try:
        actiune()
        db.session.commit()
        flash(mesaj_succes, 'success')
    except Exception as e:
        db.session.rollback()
        flash(f'Eroare la procesarea datelor: {str(e)}', 'error')
    return redirect(url_for(redirect_catre, **kwargs))

# --- RUTE ---

@app.route('/')
def index():
    return render_template('index.html')

# === PRODUSE ===

@app.route('/produse', methods=['GET', 'POST'])
def produse():
    if request.method == 'POST':
        try:
            pret = float(request.form['pret'])
            stoc = int(request.form['stoc'])
            if pret < 0 or stoc < 0: raise ValueError
            
            nou_produs = Produs(
                denumire=request.form['denumire'],
                pret=pret,
                categorie=request.form['categorie'],
                descriere=request.form['descriere'],
                stoc=stoc
            )
            return executa_actiune_bd(lambda: db.session.add(nou_produs), 'Produs adăugat!', 'produse')
        except ValueError:
            flash('Prețul și stocul trebuie să fie valori pozitive!', 'error')
            return redirect(url_for('produse'))

    return render_template('produse.html', produse=Produs.query.all())

@app.route('/editeaza-produs/<int:id_p>', methods=['GET', 'POST'])
def editeaza_produs(id_p):
    produs = Produs.query.get_or_404(id_p)
    if request.method == 'POST':
        try:
            pret = float(request.form['pret'])
            stoc = int(request.form['stoc'])
            if pret < 0 or stoc < 0: raise ValueError
            
            def update():
                produs.denumire = request.form['denumire']
                produs.categorie = request.form['categorie']
                produs.pret = pret
                produs.stoc = stoc
                produs.descriere = request.form['descriere']
            return executa_actiune_bd(update, 'Produs actualizat!', 'produse')
        except ValueError:
            flash('Date numerice invalide!', 'error')
    return render_template('editeaza_produs.html', produs=produs)

@app.route('/sterge-produse-multiple', methods=['POST'])
def sterge_produse_multiple():
    ids = request.form.getlist('selected_ids')
    def actiune():
        for p_id in ids:
            p = Produs.query.get(p_id)
            # Integritate referențială: Nu ștergem produse care apar pe comenzi
            if p and not p.comenzi: db.session.delete(p)
    return executa_actiune_bd(actiune, 'Produsele selectate au fost șterse!', 'produse')

# === CLIENȚI ===

@app.route('/clienti', methods=['GET', 'POST'])
def clienti():
    if request.method == 'POST':
        nou_client = Client(
            nume=request.form['nume'],
            prenume=request.form['prenume'],
            email=request.form['email'],
            telefon=request.form['telefon'],
            adresa=request.form['adresa']
        )
        try:
            return executa_actiune_bd(lambda: db.session.add(nou_client), 'Client adăugat!', 'clienti')
        except IntegrityError:
            db.session.rollback()
            flash('Acest email este deja utilizat!', 'error')
            return redirect(url_for('clienti'))

    return render_template('clienti.html', clienti=Client.query.all())

@app.route('/editeaza-client/<int:id_c>', methods=['GET', 'POST'])
def editeaza_client(id_c):
    client = Client.query.get_or_404(id_c)
    if request.method == 'POST':
        def update():
            client.nume = request.form['nume']
            client.prenume = request.form['prenume']
            client.email = request.form['email']
            client.telefon = request.form['telefon']
            client.adresa = request.form['adresa']
        return executa_actiune_bd(update, 'Datele clientului au fost salvate!', 'clienti')
    return render_template('editeaza_client.html', client=client)

@app.route('/sterge-clienti-multipli', methods=['POST'])
def sterge_clienti_multipli():
    ids = request.form.getlist('selected_ids')
    def actiune():
        for c_id in ids:
            c = Client.query.get(c_id)
            if c and not c.comenzi: db.session.delete(c)
    return executa_actiune_bd(actiune, 'Clienții fără comenzi active au fost șterși!', 'clienti')

# === COMENZI ===

@app.route('/comenzi', methods=['GET', 'POST'])
def comenzi():
    if request.method == 'POST':
        try:
            produs = Produs.query.get(request.form.get('id_produs'))
            cantitate = int(request.form.get('cantitate', 0))
            
            if not produs or cantitate <= 0: raise ValueError
            
            # Verificare stoc disponibil înainte de creare
            if produs.stoc < cantitate:
                flash(f'Stoc insuficient pentru {produs.denumire}! (Disponibil: {produs.stoc})', 'error')
                return redirect(url_for('comenzi'))

            metoda = request.form.get('metoda_plata')
            if metoda == 'Ordin de Plată': metoda = 'OP'

            def plasare():
                produs.stoc -= cantitate
                db.session.add(Comanda(
                    id_client=request.form.get('id_client'),
                    id_produs=produs.id_produs,
                    cantitate=cantitate,
                    metoda_plata=metoda
                ))
            return executa_actiune_bd(plasare, 'Comandă înregistrată!', 'comenzi')
        except ValueError:
            flash('Date comandă invalide!', 'error')
            return redirect(url_for('comenzi'))

    # -- Logica de Filtrare și Sortare (GET) --
    query = Comanda.query.join(Client).join(Produs)
    
    # 1. Căutare după nume client
    search = request.args.get('search')
    if search:
        f = f"%{search}%"
        query = query.filter(or_(Client.nume.ilike(f), Client.prenume.ilike(f)))
    
    # 2. Filtrare după status
    status = request.args.get('status')
    if status and status != 'all':
        query = query.filter(Comanda.status_comanda == status)
    
    # 3. Sortare
    sort = request.args.get('sort', 'newest')
    if sort == 'newest': 
        query = query.order_by(Comanda.data_plasarii.desc())
    elif sort == 'oldest': 
        query = query.order_by(Comanda.data_plasarii.asc())
    elif sort == 'amount_desc': 
        query = query.order_by((Comanda.cantitate * Produs.pret).desc())
    elif sort == 'client_az': 
        query = query.order_by(Client.nume.asc())
    elif sort == 'client_za': # <--- AICI ESTE FIX-UL
        query = query.order_by(Client.nume.desc())

    return render_template('comenzi.html', 
                           comenzi=query.all(), 
                           clienti=Client.query.all(), 
                           produse=Produs.query.all())

@app.route('/editeaza-comanda/<int:id_cmd>', methods=['GET', 'POST'])
def editeaza_comanda(id_cmd):
    comanda = Comanda.query.get_or_404(id_cmd)
    
    if request.method == 'POST':
        try:
            cantitate_noua = int(request.form['cantitate'])
            if cantitate_noua <= 0: raise ValueError
            
            p_nou = Produs.query.get(int(request.form['id_produs']))
            status_nou = request.form['status_comanda']
            metoda = request.form['metoda_plata']
            if metoda == 'Ordin de Plată': metoda = 'OP'
            
            p_vechi = Produs.query.get(comanda.id_produs)
            status_vechi = comanda.status_comanda
            cantitate_veche = comanda.cantitate

            # --- LOGICA AVANSATĂ DE GESTIUNE STOC ---
            
            def update_cu_verificare():
                # 1. Restituim stocul vechi (dacă comanda anterioară era activă/neanulată)
                if status_vechi != 'Anulata':
                    p_vechi.stoc += cantitate_veche

                # 2. Scădem stocul nou (doar dacă noul status este activ/neanulat)
                if status_nou != 'Anulata':
                    # Verificăm disponibilitatea (incluzând ce am restituit la pasul 1)
                    if p_nou.stoc < cantitate_noua:
                        # Dacă nu e stoc, dăm rollback manual la pasul 1
                        if status_vechi != 'Anulata':
                            p_vechi.stoc -= cantitate_veche
                        raise Exception(f"Stoc insuficient! Disponibil: {p_nou.stoc}")
                    
                    p_nou.stoc -= cantitate_noua

                # 3. Actualizăm datele comenzii
                comanda.id_client = request.form['id_client']
                comanda.id_produs = p_nou.id_produs
                comanda.cantitate = cantitate_noua
                comanda.status_comanda = status_nou
                comanda.metoda_plata = metoda

            return executa_actiune_bd(update_cu_verificare, 'Comanda a fost actualizată!', 'comenzi')

        except ValueError:
            flash('Cantitatea trebuie să fie pozitivă!', 'error')
        except Exception as e:
            flash(str(e), 'error')
            return redirect(url_for('editeaza_comanda', id_cmd=id_cmd))

    return render_template('editeaza_comanda.html', comanda=comanda, 
                           clienti=Client.query.all(), produse=Produs.query.all())

@app.route('/sterge-comenzi-multiple', methods=['POST'])
def sterge_comenzi_multiple():
    ids = request.form.getlist('selected_ids')
    
    def actiune():
        for c_id in ids:
            c = Comanda.query.get(c_id)
            if c:
                # Ștergerea din istoric nu modifică stocul (doar curățenie date)
                # Returul de marfă se face prin setarea statusului "Anulată"
                db.session.delete(c)
                
    return executa_actiune_bd(actiune, 'Comenzile șterse din istoric (stocul a rămas neschimbat)!', 'comenzi')

if __name__ == '__main__':
    app.run(debug=True)