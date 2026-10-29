from flask import Flask

def create_app():
    app = Flask(__name__)
    app.config['SECRET_KEY'] = 'dev-key'
    
    @app.route('/')
    def index():
        return "Cari-Stok B2B Sistemi Aktif"
        
    return app