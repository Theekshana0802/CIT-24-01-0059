# Lab 6 – Checkpoint Answers

## Checkpoint Q1
The control plane is basically the "manager" of the cluster — it decides stuff but doesn't run my containers itself. It's things like the API Server (takes my kubectl commands), etcd (stores the cluster's state), the Scheduler (picks which node a pod goes on), and the Controller Manager (keeps checking that things match what I asked for). The worker node is where my actual containers run — kubelet, kube-proxy, and Docker doing the real work. On Minikube both are on the same machine, but they're still separate jobs happening.

## Checkpoint Q2
Yeah, the IP changed. When I deleted the pod it wasn't like a restart — it was just gone, and re-applying the YAML made a totally new pod with a new IP. That's what "ephemeral" means here: pods don't have a fixed identity, so I can't count on the IP staying the same.

## Checkpoint Q3
When I deleted one of the frontend pods, the Deployment noticed it only had 2 out of the 3 it was supposed to have. It picked that gap up almost instantly and spun up a replacement — took about [your observed time] to go from Pending to Running. So basically: I broke the desired state, the controller caught it, and fixed it without me doing anything else.

## Checkpoint Q4
Because scaling frontend only edits the frontend Deployment — it has nothing in it pointing to the database. Once postgres is its own separate thing, I can bump frontend replicas up or down and it literally can't affect the DB tier.

## Checkpoint Q5
Port-forward was basically a direct line to one specific pod — if that pod died, my connection died with it. The Service doesn't care which pod is behind it; it's got a fixed address and just routes to whatever's currently matching app: frontend. Since pods keep changing IPs, the Service is what actually makes it reliable to use.

## Checkpoint Q6
With Compose, updating the image basically means stopping the old container and starting a new one — no real history of versions, and no built-in "undo" button. With Kubernetes I could just run rollout undo and it went straight back to the working version.

## Checkpoint Q7
Frontend and API don't care which specific pod handles a request — they're interchangeable, so a Deployment is fine. Postgres is different — it needs to keep the same identity (postgres-0) and its own storage that follows it around, which is exactly what a StatefulSet with a PVC gives it. A Deployment can't guarantee either of those.

## Checkpoint Q8
No, it wouldn't have survived. Without the PVC, the data was just sitting inside the container itself, so deleting the pod would've wiped it. The PVC is the only reason my test row was still there after I deleted postgres-0 and it came back.

## Checkpoint Q9
The status I got was [your observed status — most likely ImagePullBackOff]. It's not one of the four statuses from the lecture table exactly, but it's related — it basically means Kubernetes scheduled the pod fine, but couldn't pull the image (since the tag was fake), so it just kept retrying instead of crashing.
