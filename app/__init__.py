import logging
import os

from flask import Flask

PROJECT_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), os.pardir))

def create_app():
    app = Flask(
        __name__,
        template_folder=os.path.join(PROJECT_ROOT, 'templates'),
        static_folder=os.path.join(PROJECT_ROOT, 'static'),
    )

    app.logger.setLevel(logging.INFO)

    from .routes.main import main_bp

    app.register_blueprint(main_bp)

    return app
