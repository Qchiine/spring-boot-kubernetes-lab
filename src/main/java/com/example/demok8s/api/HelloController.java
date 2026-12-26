package com.example.demok8s.api;

import java.util.LinkedHashMap;
import java.util.Map;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * Endpoint de l'enonce (/api/hello) enrichi avec des informations de pod.
 *
 * Les champs "pod" et "namespace" viennent des variables d'environnement
 * injectees par le Downward API de Kubernetes : cela prouve que la reponse
 * provient bien d'un pod du cluster, et pas du poste de developpement.
 */
@RestController
public class HelloController {

    @Value("${APP_MESSAGE:Hello from Spring Boot on Kubernetes}")
    private String appMessage;

    @Value("${POD_NAME:local}")
    private String podName;

    @Value("${POD_NAMESPACE:local}")
    private String podNamespace;

    @GetMapping("/api/hello")
    public Map<String, String> hello() {
        Map<String, String> reponse = new LinkedHashMap<>();
        reponse.put("message", appMessage);
        reponse.put("status", "OK");
        reponse.put("pod", podName);
        reponse.put("namespace", podNamespace);
        return reponse;
    }
}
