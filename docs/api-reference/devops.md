# DevOps

`client.DevOps`

| Method | What it does |
|--------|--------------|
| `GetRepositoriesAsync(activeOnly?)` | Gets all connected repositories. |
| `GetRepositoryAsync(id)` | Gets a repository by ID. |
| `CreateRepositoryAsync(request)` | Connects a new repository. |
| `UpdateRepositoryAsync(request)` | Updates repository settings. |
| `DeleteRepositoryAsync(id)` | Disconnects/deletes a repository. |
| `GetPullRequestsAsync(state?, limit?, repositoryId?, page?)` | Pull requests across the workspace's repositories, from Forge and GitHub. |
| `GetPullRequestsByRepositoryAsync(repositoryId, state?, limit?, page?)` | A workspace repository's pull requests, from Forge and the GitHub repository linked to it. |
| `GetPullRequestForBranchAsync(remoteUrl, branch)` | A pushed branch's open pull request, from its git remote's URL (null source: neither GitHub nor Forge). |
| `GetPullRequestsByTaskAsync(taskId)` | Pull requests linked to a task. |
| `GetPullRequestsBySessionAsync(sessionId)` | Pull requests an agent session created. |
| `GetPullRequestPipelineRunsAsync(pullRequestId)` | Gets the CI runs recorded for a linked pull request. |
| `GetLatestPipelineRunAsync(pullRequestId)` | Gets the latest CI run recorded for a linked pull request. |
| `GetPipelineRunsAsync(owner?, repo?, branch?, status?, limit?, page?)` | Workflow runs on the tenant's Forge: one repository's, or the newest across all of them. |
| `GetPipelineRunAsync(owner, repo, runId)` | A workflow run with its jobs and steps. |
| `GetPipelineRunJobsAsync(owner, repo, runId)` | A run's jobs with their steps. |
| `GetPipelineStepLogsAsync(owner, repo, runId, jobId, stepId, fromLine?)` | One step's log lines, from a line on. |
| `CancelPipelineRunAsync(owner, repo, runId)` | Cancels a queued or running workflow run. |
| `RerunPipelineRunAsync(owner, repo, runId, failedJobsOnly?)` | Runs a workflow run again: the whole run as a new run, or only its failed jobs in place. |
| `GetPipelineRunsByRepositoryAsync(repositoryId, limit?)` | Gets pipeline runs for a repository. |
| `GetRunnersAsync()` | The tenant's runners with their status (online \| offline \| busy), labels and last heartbeat. |
| `GetRunnerAsync(runnerId)` | One of the tenant's runners. |
| `DeleteRunnerAsync(runnerId)` | Removes a runner from Forge; the runner process must be stopped on its host. |
| `GetMirrorsAsync()` | The tenant's pull-mirrors with their sync status. |
| `GetMirrorAsync(owner, repo)` | A repository's mirror (404 when it is not a mirror). |
| `CreateMirroredRepoAsync(request)` | Creates a repository as a mirror of an http(s) upstream and starts the first sync. |
| `SetMirrorAsync(owner, repo, request)` | Creates or updates a repository's mirror. |
| `DeleteMirrorAsync(owner, repo)` | Stops mirroring; the repository stays. |
| `SyncMirrorAsync(owner, repo)` | Starts a mirror sync now (it runs in the background on Forge). |
| `GetClustersAsync(activeOnly?)` | Gets all connected Kubernetes clusters. |
| `GetClusterAsync(id)` | Gets a Kubernetes cluster by ID. |
| `GetPodsAsync(clusterId, namespaceName?)` | Gets pods in a cluster. |
| `GetDeploymentsAsync(clusterId, namespaceName?)` | Gets deployments in a cluster. |
| `GetPodLogsAsync(clusterId, namespaceName, podName, tailLines?)` | Gets pod logs. |
| `RestartDeploymentAsync(clusterId, namespaceName, deploymentName)` | Restarts a deployment. |

## Example

```csharp
foreach (var repository in await client.DevOps.GetRepositoriesAsync())
{
    var runs = await client.DevOps.GetPipelineRunsByRepositoryAsync(repository.Id, limit: 5);
    Console.WriteLine($"{repository.Id}: {runs.Count} runs");
}
```
