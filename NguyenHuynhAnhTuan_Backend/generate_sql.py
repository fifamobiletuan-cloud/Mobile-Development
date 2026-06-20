import sys
import os
import uuid
from datetime import datetime

sys.path.append(r"a:\moblie")
from generate_detailed_entities import schema

sql_lines = []
sql_lines.append("SET session_replication_role = 'replica';\n")

# To maintain referential integrity (somewhat), we'll pre-generate 3 UUIDs for each table
table_uuids = {table: [str(uuid.uuid4()) for _ in range(3)] for table in schema.keys()}

# Hardcode some ints for country
table_uuids['countries'] = ["1", "2", "3"]

def get_random_ref(ref_table):
    if ref_table == "Country":
        return random.choice(["1", "2", "3"])
    
    # Map Java class name back to table name
    for t_name, fields in schema.items():
        # simple heuristic
        if t_name.startswith(ref_table.lower()) or t_name.replace("_", "").startswith(ref_table.lower()):
            return table_uuids[t_name][0]
            
    # fallback
    return str(uuid.uuid4())

import random

for table_name, fields in schema.items():
    sql_lines.append(f"-- {table_name}")
    columns = []
    for f in fields:
        col_name = f[0]
        if col_name == "id": continue
        columns.append(col_name)
    columns.append("created_at")
    columns.append("updated_at")
    
    col_str = ", ".join(columns)
    
    for i in range(3):
        val_list = []
        for f in fields:
            c_name = f[0]
            c_type = f[1]
            if c_name == "id": continue
            
            if len(f) > 2: # Foreign key
                ref = f[2]
                val_list.append(f"'{get_random_ref(ref)}'")
            else:
                if c_type == "String":
                    val_list.append(f"'Sample {c_name} {i}'")
                elif c_type == "Integer":
                    val_list.append(f"{random.randint(1, 100)}")
                elif c_type == "BigDecimal":
                    val_list.append(f"{random.uniform(10.0, 100.0):.2f}")
                elif c_type == "boolean":
                    val_list.append("true")
                elif c_type == "Date":
                    val_list.append(f"'{datetime.now().strftime('%Y-%m-%d %H:%M:%S')}'")
                elif c_type == "UUID":
                    val_list.append(f"'{str(uuid.uuid4())}'")
                else:
                    val_list.append(f"'Sample'")
                    
        val_list.append(f"'{datetime.now().strftime('%Y-%m-%d %H:%M:%S')}'")
        val_list.append(f"'{datetime.now().strftime('%Y-%m-%d %H:%M:%S')}'")
        
        row_id = table_uuids[table_name][i]
        id_quote = "'" if not row_id.isdigit() else ""
        
        sql_lines.append(f"INSERT INTO {table_name} (id, {col_str}) VALUES ({id_quote}{row_id}{id_quote}, {', '.join(val_list)});")
    sql_lines.append("\n")

sql_lines.append("SET session_replication_role = 'origin';")

with open(r"a:\moblie\NguyenHuynhAnhTuan_Backend\seed.sql", "w", encoding="utf-8") as f:
    f.write("\n".join(sql_lines))

print("seed.sql generated successfully!")
