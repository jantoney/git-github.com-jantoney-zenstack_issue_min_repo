clear
pnpm exec zenstack generate --no-compile --output ./src/generated/zenstack
echo "----------------------------------------------"

sed -n '1,160p' src/generated/zenstack/zod/objects/RegistrationFrameworkUncheckedUpdateInput.schema.ts || true

echo "----------------------------------------------"
# Extract import paths from grep, remove quotes and './', append .ts, and check if file exists
grep "^import { Re" src/generated/zenstack/zod/objects/RegistrationFrameworkUncheckedUpdateInput.schema.ts | \
awk -F"from '" '{print $2}' | sed "s/'//;s|^\./||;s/;$//" | while read relpath; do
    filepath="src/generated/zenstack/zod/objects/${relpath}.ts"
    if [ -f "$filepath" ]; then
        echo "✅ Exists: $filepath"
    else
        echo "❌ Missing: $filepath"
    fi
done

echo "-------------------- END --------------------------"
