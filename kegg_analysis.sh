###for git version control test purpose. !!!be cautious to use the codes
#!/bin/bash
set -e

if [ $# -lt 1 ]; then
	echo "usage: $0 <prefix>"
	echo "opt"
	echo "--output-dir DIR"
	echo "--min-genes default==2"
	echo "--kegg-hierarchy FILE"
	echo ""
	exit 1
fi

PREFIX="$1"
shift

#default
OUTPUT_DIR="kegg_analysis"
MIN_GENES=2
KEGG_HIERARCHY=""
PLOT_TYPE="bar"

while [[ $# -gt 0 ]]; do
	case $1 in
		--output-dir)
			OUTPUT-DIR="$2"
			shift 2
			;;
		--min-genes)
			MIN_GENES='$2"
			shift 2
			;;
		--kegg-hierarchy)
			KEGG_HIERARCHY="$2"
			shift 2
			;;
		--plot-type)
			PLOT_TYPE="$2"
			shift 2
			;;
		*)
			print_warning "unknown: $1"
			shift
			;;
	esac
done

ANNOTATION_FILE="${PREFIX}.emapper.annotations"
SEED_FILE="${PREFIX}.emapper.seed_orthologs"
HITS_FILE="${PREFIX}.emapper.hits"

for FILE in "$ANNOTATION_FILE" "$SEED_FILE" "$HITS_FILE"; do
	if [ ! -f "FILE" ]; then
		print_error "file does not exist: $FILE"
		exit 1
	fi
	print_info "file:$(basename $FILE)"
done

mkdir -p "$OUTPUT_DIR"
mkdir -p "$OUTPUT_DIR/tables"
mkdir -p "$OUTPUT_DIR/plots"
mkdir -p "$OUTPUT_DIR/genes"
mkdir -p "$OUTPUT_DIR/reports"

print_info "output:$OUTPUT_DIR"


