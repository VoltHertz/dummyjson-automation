#!/usr/bin/env python3
"""
Script de validação de integridade de dados entre massa local e API DummyJSON
"""

import json
import urllib.request
import os

BASE_URL = "https://dummyjson.com"
LOCAL_DATA_DIR = "/home/Volt/workspace_voltage/dummyjson-automation/data"

def load_local_json(filename):
    """Carrega arquivo JSON local"""
    with open(os.path.join(LOCAL_DATA_DIR, filename), 'r', encoding='utf-8') as f:
        return json.load(f)

def fetch_from_api(endpoint):
    """Busca dados da API"""
    url = f"{BASE_URL}{endpoint}"
    try:
        with urllib.request.urlopen(url) as response:
            return json.load(response)
    except Exception as e:
        print(f"Erro ao buscar {endpoint}: {e}")
        return None

def validate_products():
    """Valida integridade de produtos"""
    print("\n=== Validando Produtos ===")
    local_data = load_local_json("products.json")

    # Busca alguns produtos da API
    api_response = fetch_from_api("/products?limit=5")

    if not api_response or 'products' not in api_response:
        print("❌ Erro ao buscar produtos da API")
        return False

    api_products = api_response['products']

    print(f"Total de produtos locais: {len(local_data)}")
    print(f"Total de produtos da API: {len(api_products)}")

    # Verifica se o ID 1 existe em ambos
    local_product_1 = next((p for p in local_data if p['id'] == 1), None)
    api_product_1 = next((p for p in api_products if p['id'] == 1), None)

    if not local_product_1:
        print("❌ Produto ID 1 não encontrado na massa local")
        return False

    if not api_product_1:
        print("❌ Produto ID 1 não encontrado na API")
        return False

    # Valida campos essenciais
    essential_fields = ['id', 'title', 'price', 'category', 'stock']

    print("\nValidando campos essenciais para produto ID 1:")
    for field in essential_fields:
        local_value = local_product_1.get(field)
        api_value = api_product_1.get(field)

        if local_value == api_value:
            print(f"  ✅ {field}: {local_value}")
        else:
            print(f"  ❌ {field}: Local={local_value}, API={api_value}")
            return False

    print("\n✅ Produtos validados com sucesso!")
    return True

def validate_users():
    """Valida integridade de usuários"""
    print("\n=== Validando Usuários ===")
    local_data = load_local_json("users.json")

    # Busca alguns usuários da API
    api_response = fetch_from_api("/users?limit=3")

    if not api_response or 'users' not in api_response:
        print("❌ Erro ao buscar usuários da API")
        return False

    api_users = api_response['users']

    print(f"Total de usuários locais: {len(local_data)}")
    print(f"Total de usuários da API: {len(api_users)}")

    # Valida campos essenciais
    essential_fields = ['id', 'firstName', 'lastName', 'email', 'username']

    print("\nValidando campos essenciais para usuário ID 1:")
    local_user_1 = next((u for u in local_data if u['id'] == 1), None)
    api_user_1 = next((u for u in api_users if u['id'] == 1), None)

    if not local_user_1 or not api_user_1:
        print("❌ Usuário ID 1 não encontrado")
        return False

    for field in essential_fields:
        local_value = local_user_1.get(field)
        api_value = api_user_1.get(field)

        if local_value == api_value:
            print(f"  ✅ {field}: {local_value}")
        else:
            print(f"  ❌ {field}: Local={local_value}, API={api_value}")
            return False

    print("\n✅ Usuários validados com sucesso!")
    return True

if __name__ == "__main__":
    print("Iniciando validação de integridade de dados...")

    results = {
        'products': validate_products(),
        'users': validate_users()
    }

    print("\n" + "="*50)
    print("Resumo da Validação:")
    print(f"  Produtos: {'✅ OK' if results['products'] else '❌ Erro'}")
    print(f"  Usuários: {'✅ OK' if results['users'] else '❌ Erro'}")
    print("="*50)

    if all(results.values()):
        print("\n✅ Todos os dados estão consistentes!")
        exit(0)
    else:
        print("\n❌ Existem discrepâncias nos dados!")
        exit(1)
