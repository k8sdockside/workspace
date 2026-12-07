# k8sdockside workspace

Gets every repo in the [k8sdockside](https://github.com/k8sdockside) org into one folder.

```sh
git clone git@github.com:k8sdockside/workspace.git k8sdockside
cd k8sdockside
./sync.sh
```

Run `./sync.sh` again any time. It clones repos you don't have yet and pulls (fast-forward only) the ones you do. The script finds the repos with the `gh` CLI if it's installed, and with the public GitHub API if not.
