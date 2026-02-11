.PHONY: run test fmt

run:
	docker compose up --build

fmt:
	gofmt -w .

test:
	go test ./...
