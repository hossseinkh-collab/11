"""Launch the Live Dubbing desktop UI."""
import argparse
import os
import pathlib
import sys
import tempfile

from PySide6.QtWidgets import QApplication
from src.ui.main_window import MainWindow
from src.ui.smoke import check_main_window


def main(argv=None):
    parser = argparse.ArgumentParser(description="Live Dubbing desktop application")
    parser.add_argument("--smoke-test", action="store_true", help="construct, validate, and close the GUI for QA")
    args = parser.parse_args(argv)
    app_dir = pathlib.Path(sys.executable).parent if getattr(sys, "frozen", False) else pathlib.Path(__file__).parent
    bundled_ffmpeg = app_dir / "ffmpeg" / "bin"
    if bundled_ffmpeg.is_dir():
        os.environ["PATH"] = str(bundled_ffmpeg) + os.pathsep + os.environ.get("PATH", "")
    app = QApplication(sys.argv[:1])
    if args.smoke_test:
        with tempfile.TemporaryDirectory(prefix="live-dubbing-smoke-") as temp_dir:
            window = MainWindow(db_path=str(pathlib.Path(temp_dir) / "smoke.sqlite"))
            window.show()
            app.processEvents()
            check_main_window(window)
            if not window.close():
                raise RuntimeError("Smoke test: main window refused clean shutdown")
            app.processEvents()
        print("GUI smoke test passed: window constructed, widgets validated, clean shutdown")
        return 0
    window = MainWindow()
    window.show()
    return app.exec()


if __name__ == "__main__":
    sys.exit(main())
