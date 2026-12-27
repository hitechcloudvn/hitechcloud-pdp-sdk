// Example: credentials come from HITECHCLOUD_PDP_KEY.
package main

import (
	"context"
	"fmt"
	"log"

	pdp "github.com/hitechcloudvn/hitechcloud-pdp-sdk/go"
)

func main() {
	client, err := pdp.NewClient(pdp.Options{})
	if err != nil {
		log.Fatal(err)
	}
	_ = context.Background()
	fmt.Println("client ready:", client.Transport.BaseURL)
}
