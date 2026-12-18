.PHONY: apply status test

apply:
	kubectl apply -k overlays/local

status:
	kubectl get deployment,svc,httproute -n echo

test:
	curl -fsS -H "Host: echo.localhost" http://127.0.0.1:8080
