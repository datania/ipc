# INE omits the FNMT intermediate (https://www.cert.fnmt.es/certs/ACCOMP.crt).
# curl --capath looks up the PEM by its OpenSSL subject hash (9d682116.0).
run:
	@ mkdir -p dataset
	@ curl -fsS --capath certs --remove-on-error \
		https://www.ine.es/jaxiT3/files/t/csv_bdsc/50904.csv -o "dataset/ipc.csv.tmp"
	@ mv dataset/ipc.csv.tmp dataset/ipc.csv

publish:
	@ uv run --with "huggingface_hub[cli]" hf \
		upload --repo-type dataset datania/ipc dataset \
		--token $(HUGGINGFACE_TOKEN)
