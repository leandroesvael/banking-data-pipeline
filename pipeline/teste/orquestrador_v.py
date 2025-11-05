import subprocess
import datetime as dt
import tkinter as tk
from tkinter import messagebox, scrolledtext
import threading

# -------------------------------
# Lógica de execução dos scripts
# -------------------------------
class ScriptExecutor:
    def __init__(self, scripts, log_callback, status_callback):
        self.scripts = scripts
        self.log_callback = log_callback
        self.status_callback = status_callback
        self.stop_execution = False

    def execute(self, selected_indices):
        start_time = dt.datetime.now()
        self.status_callback(f"Início: {start_time.strftime('%H:%M:%S')}")
        self.log_callback("Iniciando execução...\n")

        for index in selected_indices:
            if self.stop_execution:
                self.log_callback("\nExecução interrompida pelo usuário.\n")
                break

            script = self.scripts[index]
            self.log_callback(f"\n--- Executando {script} ---\n")

            try:
                process = subprocess.Popen(
                    ['python', script],
                    stdout=subprocess.PIPE,
                    stderr=subprocess.STDOUT,
                    text=True
                )

                for line in process.stdout:
                    if self.stop_execution:
                        process.terminate()
                        self.log_callback("\nScript interrompido.\n")
                        break
                    self.log_callback(line)

                process.wait()
                self.log_callback(f"--- {script} finalizado ---\n")
            except Exception as e:
                self.log_callback(f"Erro ao executar {script}: {e}\n")

        end_time = dt.datetime.now()
        duration = end_time - start_time
        self.status_callback(f"Fim: {end_time.strftime('%H:%M:%S')} | Duração: {duration}")

    def cancel(self):
        self.stop_execution = True

# -------------------------------
# Interface gráfica
# -------------------------------
class ScriptOrchestratorApp:
    def __init__(self, root):
        self.root = root
        self.root.title("Script Orchestrator")

        self.scripts = [
            "datas.py",
            "clientes.py",
            "dados_demograficos.py",
            "audiencias_cadastrais.py",
            "creditos.py",
            "perfis.py",
            "user_btw.py",
            "produtos_servicos.py",
            "clientes_ativos.py"
        ]

        self.executor = ScriptExecutor(
            scripts=self.scripts,
            log_callback=self.append_log,
            status_callback=self.update_status
        )

        self.create_widgets()

    def create_widgets(self):
        self.script_listbox = tk.Listbox(self.root, width=80, height=10, selectmode=tk.MULTIPLE)
        self.script_listbox.pack(pady=10)

        for script in self.scripts:
            self.script_listbox.insert(tk.END, script)

        self.execute_button = tk.Button(self.root, text="Executar Scripts Selecionados", command=self.start_execution)
        self.execute_button.pack(pady=5)

        self.cancel_button = tk.Button(self.root, text="Cancelar Execução", command=self.cancel_execution, state=tk.DISABLED)
        self.cancel_button.pack(pady=5)

        self.output_text = scrolledtext.ScrolledText(self.root, width=100, height=20, wrap=tk.WORD)
        self.output_text.pack(pady=10)

        self.status_label = tk.Label(self.root, text="", fg="blue")
        self.status_label.pack(pady=5)

    def start_execution(self):
        selected_indices = self.script_listbox.curselection()
        if not selected_indices:
            messagebox.showwarning("Aviso", "Nenhum script selecionado.")
            return

        self.output_text.delete(1.0, tk.END)
        self.execute_button.config(state=tk.DISABLED)
        self.cancel_button.config(state=tk.NORMAL)

        self.executor.stop_execution = False
        thread = threading.Thread(target=self.executor.execute, args=(selected_indices,))
        thread.start()

    def cancel_execution(self):
        self.executor.cancel()
        self.cancel_button.config(state=tk.DISABLED)

    def append_log(self, message):
        self.output_text.insert(tk.END, message)
        self.output_text.see(tk.END)
        self.root.update_idletasks()

    def update_status(self, message):
        self.status_label.config(text=message)
        self.execute_button.config(state=tk.NORMAL)
        self.cancel_button.config(state=tk.DISABLED)

# -------------------------------
# Execução da aplicação
# -------------------------------
if __name__ == "__main__":
    root = tk.Tk()
    app = ScriptOrchestratorApp(root)
    root.mainloop()
    