# =============================================================================
# CARGA COMPLETA DW-IA — Oracle Staging → Supabase PostgreSQL
# Grupo Vila Vitória
# =============================================================================
# Descrição:
#   Executa todas as cargas do DW de IA em sequência.
#   Roda um script por vez e exibe o progresso de cada um.
#
#   Estratégia de carga por tabela:
#     - f_vendas          → Incremental (janela de 7 dias por DTMOV)
#     - demais tabelas    → Full (TRUNCATE + INSERT)
#
# Como rodar:
#   pyenv exec python carga_completa.py
# =============================================================================

import subprocess
import sys
import time

# Lista de scripts na ordem de execução
scripts = [
    "carga_f_vendas.py",
    "carga_estoque.py",
    "carga_f_prazo_medio_compra.py",
    "carga_notas_compras.py",
    "carga_d_produtos.py",
    "carga_estoque_transito.py",
    "carga_d_fornecedor.py",
    "carga_dcomprador.py",
    "carga_d_local.py",
    "carga_itens_requisicao.py",
    "carga_d_cliente.py",
    "carga_pedidos_compras.py",
    "carga_PRECIFICACAO_DIN_IA.py",
    "carga_tgfcus_ia.py",
    "carga_fretes.py",
]

print("=" * 60)
print("  CARGA COMPLETA DW-IA — Grupo Vila Vitória")
print("=" * 60)

inicio_total = time.time()
erros = []

for script in scripts:
    print(f"\n▶ Executando {script}...")
    inicio = time.time()

    resultado = subprocess.run(
        [sys.executable, script],
        capture_output=True,
        text=True
    )

    duracao = round(time.time() - inicio, 1)

    if resultado.returncode == 0:
        # Pega a última linha do output (mensagem de finalização)
        ultima_linha = resultado.stdout.strip().split("\n")[-1]
        print(f"  ✔ {ultima_linha} ({duracao}s)")
    else:
        print(f"  ✘ ERRO em {script} ({duracao}s)")
        print(f"  {resultado.stderr.strip().split(chr(10))[-1]}")
        erros.append(script)

duracao_total = round(time.time() - inicio_total, 1)

print("\n" + "=" * 60)
if erros:
    print(f"  CONCLUÍDO COM ERROS em {duracao_total}s")
    print(f"  Scripts com erro: {', '.join(erros)}")
else:
    print(f"  CARGA COMPLETA FINALIZADA em {duracao_total}s")
print("=" * 60)