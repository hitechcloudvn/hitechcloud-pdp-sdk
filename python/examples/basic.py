"""Example: credentials come from HITECHCLOUD_PDP_KEY."""

from hitechcloud_pdp import ApiError, Pdp


def main() -> None:
    client = Pdp()
    try:
        print("Client ready:", client.transport.base_url)
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()
