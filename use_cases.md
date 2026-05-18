Basic usage of K8sGPT involves installing the CLI, configuring it to connect to your Kubernetes cluster, and then running scans to get insights and diagnostics. Here are the steps to get started:

#1. Broken pod example
To demonstrate how K8sGPT can help diagnose and triage issues in a Kubernetes cluster, we will create a broken pod by using an invalid image tag. This will allow us to see how K8sGPT analyzes the issue and provides recommendations for fixing it.
```bash
kubectl run brokenpod --image=nginx:unknown_version
```


```bash
k8sgpt analyze --explain -i pod/my-broken-pod
```
output:
```
W0516 11:49:36.476308   80656 warnings.go:70] v1 Endpoints is deprecated in v1.33+; use discovery.k8s.io/v1 EndpointSlice
 100% |████████████████████████████████████████████████████████████████| (1/1, 634 it/s)        
AI Provider: openai

0: Pod default/brokenpod()
- Error: Back-off pulling image "nginx:unknown_version": ErrImagePull: rpc error: code = NotFound desc = failed to pull and unpack image "docker.io/library/nginx:unknown_version": failed to resolve reference "docker.io/library/nginx:unknown_version": docker.io/library/nginx:unknown_version: not found
Error: Failed to pull image "nginx:unknown_version" because it was not found.
Solution: Step 1: Verify the correct image name and tag. Step 2: Pull the image manually using `docker pull nginx:<correct_tag>` before deploying. Step 3: Check Dockerhub for available tags of nginx.

Interactive mode enabled [type exit to close.]
Input text: Give me kubectl command to fix the broken pod 

To fix the broken pod, you need to follow the steps outlined in the solution:

1. **Verify the correct image name and tag**: Ensure that the image name and tag are correctly specified.

2. **Pull the image manually using `docker pull nginx:<correct_tag>` before deploying**:
   - Identify the correct tag for the `nginx` image from Docker Hub or wherever your images are stored.
   - Run the command to pull the correct image version, e.g., `docker pull nginx:latest`.

3. **Check Dockerhub for available tags of nginx**: Verify which tags are available for the `nginx` image.

Once you have identified the correct tag and pulled the image, you can use the following `kubectl` commands to fix the pod:

1. **Delete the broken pod**:
   ```sh
   kubectl delete pod/brokenpod -n default
   ```

2. **Deploy the pod again with the correct image tag** (assuming your deployment or pod definition uses a specific name and namespace):
   ```sh
   kubectl apply -f <your-deployment-or-pod-definition-file.yaml>
   ```

Here is an example of how you might do this in practice:

1. Identify the correct tag for `nginx`:
   ```sh
   docker pull nginx:latest  # or any other appropriate tag
   ```

2. Delete the broken pod:
   ```sh
   kubectl delete pod/brokenpod -n default
   ```

3. Apply the updated deployment or pod definition file (assuming you have a YAML file with the correct image tag):
   ```sh
   kubectl apply -f <path-to-your-deployment-or-pod-definition-file.yaml>
   ```

If your deployment is defined in a YAML file, ensure that it uses the correct image tag. For example:
```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: brokenpod
spec:
  replicas: 1
  selector:
    matchLabels:
      app: nginx
  template:
    metadata:
      labels:
        app: nginx
    spec:
      containers:
      - name: nginx
        image: nginx:latest  # Ensure this is the correct tag
```

After making sure your deployment file uses the correct image tag, 
apply it using `kubectl apply -f <your-deployment-file.yaml>` to redeploy the pod with the correct image.

#2. Fixing the service example
To demonstrate how K8sGPT can help diagnose and triage issues with a Kubernetes service, we will create a service that is not properly configured to target the correct pods. This will allow us to see how K8sGPT analyzes the issue and provides recommendations for fixing it.
```bash
kubectl create service clusterip --tcp=80:80 to-nowhere
```
```bash
k8sgpt analyze --explain -i service/to-nowhere
```
output:
```bash
 k8sgpt analyze --explain -i service/to-nowhere
W0516 13:06:49.939512    3484 warnings.go:70] v1 Endpoints is deprecated in v1.33+; use discovery.k8s.io/v1 EndpointSlice
 100% |████████████████████████████████████████████████████████| (1/1, 1870 it/s)        
AI Provider: openai

0: Service default/to-nowhere()
- Error: Service has no endpoints, expected label app=to-nowhere
Error: The service cannot reach any pods with the label app=to-nowhere.
Solution: Step 1: Verify pod labels match. Step 2: Ensure service and pods are in the same namespace. Step 3: Check deployment or pod configuration for correct labels.

Interactive mode enabled [type exit to close.]
Input text: Give me the solution 

Based on the error message, it seems that the Kubernetes service `default/to-nowhere` is unable to reach any pods with the label `app=to-nowhere`. Here are the steps you can follow to resolve this issue:

### Step 1: Verify Pod Labels Match
Ensure that the pods in your cluster have the correct labels. You can use the following command to check if there are any pods with the label `app=to-nowhere`:
```sh
kubectl get pods -l app=to-nowhere
```
If no pods are listed, it means there are no pods with this label.

### Step 2: Ensure Service and Pods Are in the Same Namespace
Verify that both the service and the pods are in the same namespace. You can check the namespace of the service using:
```sh
kubectl get svc to-nowhere -o jsonpath='{.metadata.namespace}'
```
If they are not in the same namespace, you will need to update either the service or the pods (or both) to be in the correct namespace.

### Step 3: Check Deployment or Pod Configuration for Correct Labels
Review the deployment or pod configuration files to ensure that the `app` label is correctly set. For example, if you are using a deployment, your YAML file should look something like this:
```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: my-app-deployment
spec:
  selector:
    matchLabels:
      app: to-nowhere
  template:
    metadata:
      labels:
        app: to-nowhere
    spec:
      containers:
      - name: my-container
        image: my-image
```
Make sure that the `matchLabels` in the deployment's `spec.selector` matches the label you are trying to use for your service.

### Additional Steps
- **Check Service Configuration**: Ensure that the service is correctly configured to select pods with the label `app=to-nowhere`. The service should have a selector like this:
  ```yaml
  apiVersion: v1
  kind: Service
  metadata:
    name: to-nowhere
  spec:
    selector:
      app: to-nowhere
    ports:
    - protocol: TCP
      port: 80
      targetPort: 9376
  ```
- **Check Pod Status**: Ensure that the pods are running and healthy. You can use `kubectl get pods` to check the status of your pods.

By following these steps, you should be able to resolve the issue where the service cannot reach any pods with the label `app=to-nowhere`.
Input text: exit 
```