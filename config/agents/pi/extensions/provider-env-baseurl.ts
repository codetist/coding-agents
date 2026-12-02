/**
 * Open WebUI Provider Extension
 *
 * Overrides the provider base URL using an environment
 * variable supplied at container runtime.
 */
import type {ExtensionAPI} from "@earendil-works/pi-coding-agent";

export default function (pi: ExtensionAPI) {
  const baseUrl = process.env.OPENWEBUI_API_BASEURL;

  if (!baseUrl) {
    throw new Error("OPENWEBUI_API_BASEURL is not set");
  }

  pi.registerProvider("openwebui", {
    baseUrl
  });
}