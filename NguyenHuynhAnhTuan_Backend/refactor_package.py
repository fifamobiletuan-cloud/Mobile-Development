import os

base_dir = r"a:\moblie\NguyenHuynhAnhTuan_Backend"
old_package = "com.nguyenanhtu"
new_package = "com.danganhtuong"

# 1. Replace text in files
count = 0
for root, dirs, files in os.walk(base_dir):
    for file in files:
        if file.endswith(".java") or file == "pom.xml":
            filepath = os.path.join(root, file)
            with open(filepath, 'r', encoding='utf-8') as f:
                content = f.read()
            if old_package in content:
                new_content = content.replace(old_package, new_package)
                with open(filepath, 'w', encoding='utf-8') as f:
                    f.write(new_content)
                count += 1
print(f"Replaced text in {count} files.")

# 2. Rename directory
old_dir = os.path.join(base_dir, "src", "main", "java", "com", "nguyenanhtu")
new_dir = os.path.join(base_dir, "src", "main", "java", "com", "danganhtuong")

if os.path.exists(old_dir):
    os.rename(old_dir, new_dir)
    print(f"Renamed directory from {old_dir} to {new_dir}")
else:
    print(f"Directory {old_dir} not found.")
