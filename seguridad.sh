#!/usr/bin/env bash

mkdir -p reportes

ejecutar_analisis() {
    echo ""
    echo "======================================"
    echo "Ejecutando: $1"
    echo "======================================"
    shift

    if "$@"; then
        echo "Finalizado correctamente."
    else
        echo "El análisis terminó con un error. Revisa su informe."
    fi
}

monitorear() {
    API_PORT=$(awk -F= '$1 == "API_PORT" {print $2; exit}' .env)

    if ! [[ "$API_PORT" =~ ^[0-9]+$ ]]; then
        echo "No se pudo obtener un puerto válido desde .env"
        return 1
    fi

    {
        echo ""
        echo "======================================"
        echo "MONITOREO: $(date)"
        echo "======================================"

        echo ""
        echo "Estado de la API:"
        if curl -fsS --max-time 5 "http://localhost:${API_PORT}/health"; then
            echo ""
            echo "La API respondió correctamente."
        else
            echo "La API no respondió correctamente."
        fi

        echo ""
        echo "Estado de los contenedores:"
        docker inspect --format '{{.Name}} - Estado: {{.State.Status}} - Salud: {{if .State.Health}}{{.State.Health.Status}}{{else}}No disponible{{end}}' est12_api est12_db 2>&1

        echo ""
        echo "Últimos registros de la API:"
        docker logs --tail 10 est12_api 2>&1

        echo ""
        echo "Últimos registros de PostgreSQL:"
        docker logs --tail 10 est12_db 2>&1

        echo ""
        echo "Fin del monitoreo."
    } | tee -a monitoreo.log
}

if [[ "${1:-}" == "monitorear" ]]; then
    monitorear
    exit $?
fi

echo "INICIANDO ANALISIS DE SEGURIDAD"

ejecutar_analisis "Gitleaks" \
    gitleaks detect --source . --redact=100 \
    --report-format json \
    --report-path reportes/gitleaks.json \
    --exit-code 0

ejecutar_analisis "Semgrep" \
    semgrep scan --config=p/owasp-top-ten \
    --json --output=reportes/semgrep.json app/

ejecutar_analisis "Syft - Inventario SBOM" \
    syft estudiante12-api:latest \
    -o cyclonedx-json=reportes/sbom.cyclonedx.json

ejecutar_analisis "Trivy" \
    trivy image --severity HIGH,CRITICAL \
    --format json \
    --output reportes/trivy.json \
    estudiante12-api:latest

echo ""
echo "Ejecutando: Hadolint"
if hadolint --format json Dockerfile > reportes/hadolint.json; then
    echo "Hadolint finalizado correctamente."
else
    echo "Hadolint encontró problemas o terminó con un error. Revisa el informe."
fi

echo ""
echo "======================================"
echo "ANALISIS FINALIZADOS"
echo "Los informes están en la carpeta reportes/"
echo "======================================"
